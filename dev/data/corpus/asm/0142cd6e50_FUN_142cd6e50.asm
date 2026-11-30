; 0x142cd6e50..0x142cd70b3 linear .pdata disassembly
0000000142cd6e50  4c8bdc               mov      r11, rsp
0000000142cd6e53  4883ec78             sub      rsp, 0x78
0000000142cd6e57  4c8b01               mov      r8, qword ptr [rcx]
0000000142cd6e5a  4c8bd1               mov      r10, rcx
0000000142cd6e5d  8b4130               mov      eax, dword ptr [rcx + 0x30]
0000000142cd6e60  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142cd6e65  440f292424           movaps   xmmword ptr [rsp], xmm12
0000000142cd6e6a  f2410f1038           movsd    xmm7, qword ptr [r8]
0000000142cd6e6f  f3410f104008         movss    xmm0, dword ptr [r8 + 8]
0000000142cd6e75  450f294bb8           movaps   xmmword ptr [r11 - 0x48], xmm9
0000000142cd6e7a  440f280d7edb2a00     movaps   xmm9, xmmword ptr [rip + 0x2adb7e]
0000000142cd6e82  450f295b98           movaps   xmmword ptr [r11 - 0x68], xmm11
0000000142cd6e87  450f28d9             movaps   xmm11, xmm9
0000000142cd6e8b  0f16f8               movlhps  xmm7, xmm0
0000000142cd6e8e  450f28e1             movaps   xmm12, xmm9
0000000142cd6e92  85c0                 test     eax, eax
0000000142cd6e94  0f8e69010000         jle      0x142cd7003
0000000142cd6e9a  4c8b4910             mov      r9, qword ptr [rcx + 0x10]
0000000142cd6e9e  49895b08             mov      qword ptr [r11 + 8], rbx
0000000142cd6ea2  49897bf8             mov      qword ptr [r11 - 8], rdi
0000000142cd6ea6  8bf8                 mov      edi, eax
0000000142cd6ea8  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142cd6ead  450f2943c8           movaps   xmmword ptr [r11 - 0x38], xmm8
0000000142cd6eb2  450f2953a8           movaps   xmmword ptr [r11 - 0x58], xmm10
0000000142cd6eb7  4c8b5918             mov      r11, qword ptr [rcx + 0x18]
0000000142cd6ebb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd6ec0  410fb61b             movzx    ebx, byte ptr [r11]
0000000142cd6ec4  410fb6449901         movzx    eax, byte ptr [r9 + rbx*4 + 1]
0000000142cd6eca  410fb6549903         movzx    edx, byte ptr [r9 + rbx*4 + 3]
0000000142cd6ed0  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd6ed4  f2410f103488         movsd    xmm6, qword ptr [r8 + rcx*4]
0000000142cd6eda  f3410f10448808       movss    xmm0, dword ptr [r8 + rcx*4 + 8]
0000000142cd6ee1  410fb6449101         movzx    eax, byte ptr [r9 + rdx*4 + 1]
0000000142cd6ee7  0f16f0               movlhps  xmm6, xmm0
0000000142cd6eea  0f5cf7               subps    xmm6, xmm7
0000000142cd6eed  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd6ef1  410fb6449103         movzx    eax, byte ptr [r9 + rdx*4 + 3]
0000000142cd6ef7  f2450f100488         movsd    xmm8, qword ptr [r8 + rcx*4]
0000000142cd6efd  f3410f10448808       movss    xmm0, dword ptr [r8 + rcx*4 + 8]
0000000142cd6f04  440f28d6             movaps   xmm10, xmm6
0000000142cd6f08  440f16c0             movlhps  xmm8, xmm0
0000000142cd6f0c  440f59d6             mulps    xmm10, xmm6
0000000142cd6f10  440f5cc7             subps    xmm8, xmm7
0000000142cd6f14  0f1f4000             nop      dword ptr [rax]
0000000142cd6f18  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd6f20  8bd0                 mov      edx, eax
0000000142cd6f22  410f28c8             movaps   xmm1, xmm8
0000000142cd6f26  410fb6448101         movzx    eax, byte ptr [r9 + rax*4 + 1]
0000000142cd6f2c  0f5cce               subps    xmm1, xmm6
0000000142cd6f2f  410f28d8             movaps   xmm3, xmm8
0000000142cd6f33  0f58de               addps    xmm3, xmm6
0000000142cd6f36  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd6f3a  410fb6449103         movzx    eax, byte ptr [r9 + rdx*4 + 3]
0000000142cd6f40  f2410f102c88         movsd    xmm5, qword ptr [r8 + rcx*4]
0000000142cd6f46  f3410f10448808       movss    xmm0, dword ptr [r8 + rcx*4 + 8]
0000000142cd6f4d  0f16e8               movlhps  xmm5, xmm0
0000000142cd6f50  0f5cef               subps    xmm5, xmm7
0000000142cd6f53  0f28c5               movaps   xmm0, xmm5
0000000142cd6f56  0f5cc6               subps    xmm0, xmm6
0000000142cd6f59  0f28e0               movaps   xmm4, xmm0
0000000142cd6f5c  0fc6e0c9             shufps   xmm4, xmm0, 0xc9
0000000142cd6f60  0f59e1               mulps    xmm4, xmm1
0000000142cd6f63  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd6f67  0f59c8               mulps    xmm1, xmm0
0000000142cd6f6a  0f5ce1               subps    xmm4, xmm1
0000000142cd6f6d  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd6f71  0f28d4               movaps   xmm2, xmm4
0000000142cd6f74  0f59d4               mulps    xmm2, xmm4
0000000142cd6f77  0f28ca               movaps   xmm1, xmm2
0000000142cd6f7a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd6f7e  f30f58d1             addss    xmm2, xmm1
0000000142cd6f82  0f28c1               movaps   xmm0, xmm1
0000000142cd6f85  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd6f89  0f28cc               movaps   xmm1, xmm4
0000000142cd6f8c  0fc6cc00             shufps   xmm1, xmm4, 0
0000000142cd6f90  f30f58d0             addss    xmm2, xmm0
0000000142cd6f94  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd6f98  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd6f9c  440f58ca             addps    xmm9, xmm2
0000000142cd6fa0  0f28d3               movaps   xmm2, xmm3
0000000142cd6fa3  410f59d8             mulps    xmm3, xmm8
0000000142cd6fa7  0f58d5               addps    xmm2, xmm5
0000000142cd6faa  440f28c5             movaps   xmm8, xmm5
0000000142cd6fae  410f58da             addps    xmm3, xmm10
0000000142cd6fb2  0f28c2               movaps   xmm0, xmm2
0000000142cd6fb5  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cd6fb9  0f59c8               mulps    xmm1, xmm0
0000000142cd6fbc  0f28c5               movaps   xmm0, xmm5
0000000142cd6fbf  0f59c2               mulps    xmm0, xmm2
0000000142cd6fc2  440f58d9             addps    xmm11, xmm1
0000000142cd6fc6  0f58d8               addps    xmm3, xmm0
0000000142cd6fc9  0f59dc               mulps    xmm3, xmm4
0000000142cd6fcc  440f58e3             addps    xmm12, xmm3
0000000142cd6fd0  3bc3                 cmp      eax, ebx
0000000142cd6fd2  0f8548ffffff         jne      0x142cd6f20
0000000142cd6fd8  49ffc3               inc      r11
0000000142cd6fdb  4883ef01             sub      rdi, 1
0000000142cd6fdf  0f85dbfeffff         jne      0x142cd6ec0
0000000142cd6fe5  440f28542420         movaps   xmm10, xmmword ptr [rsp + 0x20]
0000000142cd6feb  440f28442440         movaps   xmm8, xmmword ptr [rsp + 0x40]
0000000142cd6ff1  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cd6ff6  488b7c2470           mov      rdi, qword ptr [rsp + 0x70]
0000000142cd6ffb  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
0000000142cd7003  0f280df65f9100       movaps   xmm1, xmmword ptr [rip + 0x915ff6]
0000000142cd700a  660f6f1d8e5f9100     movdqa   xmm3, xmmword ptr [rip + 0x915f8e]
0000000142cd7012  0f28c1               movaps   xmm0, xmm1
0000000142cd7015  410f59c1             mulps    xmm0, xmm9
0000000142cd7019  0f28d3               movaps   xmm2, xmm3
0000000142cd701c  440f284c2430         movaps   xmm9, xmmword ptr [rsp + 0x30]
0000000142cd7022  410f59d3             mulps    xmm2, xmm11
0000000142cd7026  440f285c2410         movaps   xmm11, xmmword ptr [rsp + 0x10]
0000000142cd702c  f3410f11423c         movss    dword ptr [r10 + 0x3c], xmm0
0000000142cd7032  f3410f115238         movss    dword ptr [r10 + 0x38], xmm2
0000000142cd7038  0f2805c1d92a00       movaps   xmm0, xmmword ptr [rip + 0x2ad9c1]
0000000142cd703f  0fc2c201             cmpltps  xmm0, xmm2
0000000142cd7043  0f50c0               movmskps eax, xmm0
0000000142cd7046  83f80f               cmp      eax, 0xf
0000000142cd7049  753c                 jne      0x142cd7087
0000000142cd704b  0f59c9               mulps    xmm1, xmm1
0000000142cd704e  410f59cc             mulps    xmm1, xmm12
0000000142cd7052  0f59cb               mulps    xmm1, xmm3
0000000142cd7055  0f5eca               divps    xmm1, xmm2
0000000142cd7058  0f58cf               addps    xmm1, xmm7
0000000142cd705b  f3410f114a20         movss    dword ptr [r10 + 0x20], xmm1
0000000142cd7061  0f28c1               movaps   xmm0, xmm1
0000000142cd7064  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd7068  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd706c  f3410f114224         movss    dword ptr [r10 + 0x24], xmm0
0000000142cd7072  f3410f114a28         movss    dword ptr [r10 + 0x28], xmm1
0000000142cd7078  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000142cd707d  440f282424           movaps   xmm12, xmmword ptr [rsp]
0000000142cd7082  4883c478             add      rsp, 0x78
0000000142cd7086  c3                   ret      
0000000142cd7087  f3410f117a20         movss    dword ptr [r10 + 0x20], xmm7
0000000142cd708d  0f28c7               movaps   xmm0, xmm7
0000000142cd7090  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000142cd7094  f3410f114224         movss    dword ptr [r10 + 0x24], xmm0
0000000142cd709a  0fc6ffaa             shufps   xmm7, xmm7, 0xaa
0000000142cd709e  f3410f117a28         movss    dword ptr [r10 + 0x28], xmm7
0000000142cd70a4  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000142cd70a9  440f282424           movaps   xmm12, xmmword ptr [rsp]
0000000142cd70ae  4883c478             add      rsp, 0x78
0000000142cd70b2  c3                   ret      
