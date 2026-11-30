; 0x140cad380..0x140cad5b5 linear .pdata disassembly
0000000140cad380  4053                 push     rbx
0000000140cad382  55                   push     rbp
0000000140cad383  56                   push     rsi
0000000140cad384  57                   push     rdi
0000000140cad385  4156                 push     r14
0000000140cad387  4883ec40             sub      rsp, 0x40
0000000140cad38b  498bf0               mov      rsi, r8
0000000140cad38e  488bea               mov      rbp, rdx
0000000140cad391  488bd9               mov      rbx, rcx
0000000140cad394  4584c9               test     r9b, r9b
0000000140cad397  7455                 je       0x140cad3ee
0000000140cad399  448b4918             mov      r9d, dword ptr [rcx + 0x18]
0000000140cad39d  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cad3a0  413bc1               cmp      eax, r9d
0000000140cad3a3  7335                 jae      0x140cad3da
0000000140cad3a5  4c8b4308             mov      r8, qword ptr [rbx + 8]
0000000140cad3a9  8d5001               lea      edx, [rax + 1]
0000000140cad3ac  8bc8                 mov      ecx, eax
0000000140cad3ae  89531c               mov      dword ptr [rbx + 0x1c], edx
0000000140cad3b1  c1ea06               shr      edx, 6
0000000140cad3b4  49d3e8               shr      r8, cl
0000000140cad3b7  c1e806               shr      eax, 6
0000000140cad3ba  3bc2                 cmp      eax, edx
0000000140cad3bc  7416                 je       0x140cad3d4
0000000140cad3be  418d413f             lea      eax, [r9 + 0x3f]
0000000140cad3c2  c1e806               shr      eax, 6
0000000140cad3c5  3bd0                 cmp      edx, eax
0000000140cad3c7  730b                 jae      0x140cad3d4
0000000140cad3c9  488b03               mov      rax, qword ptr [rbx]
0000000140cad3cc  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140cad3d0  48894b08             mov      qword ptr [rbx + 8], rcx
0000000140cad3d4  41f6c001             test     r8b, 1
0000000140cad3d8  7514                 jne      0x140cad3ee
0000000140cad3da  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000140cad3de  32c0                 xor      al, al
0000000140cad3e0  0f1106               movups   xmmword ptr [rsi], xmm0
0000000140cad3e3  4883c440             add      rsp, 0x40
0000000140cad3e7  415e                 pop      r14
0000000140cad3e9  5f                   pop      rdi
0000000140cad3ea  5e                   pop      rsi
0000000140cad3eb  5d                   pop      rbp
0000000140cad3ec  5b                   pop      rbx
0000000140cad3ed  c3                   ret      
0000000140cad3ee  f30f1006             movss    xmm0, dword ptr [rsi]
0000000140cad3f2  41b101               mov      r9b, 1
0000000140cad3f5  f30f104d00           movss    xmm1, dword ptr [rbp]
0000000140cad3fa  4c8bc6               mov      r8, rsi
0000000140cad3fd  4c89642470           mov      qword ptr [rsp + 0x70], r12
0000000140cad402  488bcb               mov      rcx, rbx
0000000140cad405  4c897c2478           mov      qword ptr [rsp + 0x78], r15
0000000140cad40a  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140cad40f  f30f1035e13b2d02     movss    xmm6, dword ptr [rip + 0x22d3be1]
0000000140cad417  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000140cad41c  f30f103dc0d62c02     movss    xmm7, dword ptr [rip + 0x22cd6c0]
0000000140cad424  f30f58c7             addss    xmm0, xmm7
0000000140cad428  f30f58cf             addss    xmm1, xmm7
0000000140cad42c  f30f59c6             mulss    xmm0, xmm6
0000000140cad430  f30f59ce             mulss    xmm1, xmm6
0000000140cad434  f30f1106             movss    dword ptr [rsi], xmm0
0000000140cad438  e8c3050000           call     0x140cada00
0000000140cad43d  f30f1006             movss    xmm0, dword ptr [rsi]
0000000140cad441  4c8d4604             lea      r8, [rsi + 4]
0000000140cad445  f30f58c0             addss    xmm0, xmm0
0000000140cad449  41b101               mov      r9b, 1
0000000140cad44c  488bcb               mov      rcx, rbx
0000000140cad44f  f30f5cc7             subss    xmm0, xmm7
0000000140cad453  f30f1106             movss    dword ptr [rsi], xmm0
0000000140cad457  f30f104604           movss    xmm0, dword ptr [rsi + 4]
0000000140cad45c  f30f104d04           movss    xmm1, dword ptr [rbp + 4]
0000000140cad461  f30f58c7             addss    xmm0, xmm7
0000000140cad465  f30f58cf             addss    xmm1, xmm7
0000000140cad469  f30f59c6             mulss    xmm0, xmm6
0000000140cad46d  f30f59ce             mulss    xmm1, xmm6
0000000140cad471  f30f114604           movss    dword ptr [rsi + 4], xmm0
0000000140cad476  e885050000           call     0x140cada00
0000000140cad47b  f30f104604           movss    xmm0, dword ptr [rsi + 4]
0000000140cad480  4c8d4608             lea      r8, [rsi + 8]
0000000140cad484  f30f58c0             addss    xmm0, xmm0
0000000140cad488  41b101               mov      r9b, 1
0000000140cad48b  488bcb               mov      rcx, rbx
0000000140cad48e  f30f5cc7             subss    xmm0, xmm7
0000000140cad492  f30f114604           movss    dword ptr [rsi + 4], xmm0
0000000140cad497  f30f104608           movss    xmm0, dword ptr [rsi + 8]
0000000140cad49c  f30f104d08           movss    xmm1, dword ptr [rbp + 8]
0000000140cad4a1  f30f58c7             addss    xmm0, xmm7
0000000140cad4a5  f30f58cf             addss    xmm1, xmm7
0000000140cad4a9  f30f59c6             mulss    xmm0, xmm6
0000000140cad4ad  f30f59ce             mulss    xmm1, xmm6
0000000140cad4b1  f30f114608           movss    dword ptr [rsi + 8], xmm0
0000000140cad4b6  e845050000           call     0x140cada00
0000000140cad4bb  f30f104608           movss    xmm0, dword ptr [rsi + 8]
0000000140cad4c0  0f28ef               movaps   xmm5, xmm7
0000000140cad4c3  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140cad4c8  f30f58c0             addss    xmm0, xmm0
0000000140cad4cc  f30f5cc7             subss    xmm0, xmm7
0000000140cad4d0  f30f114608           movss    dword ptr [rsi + 8], xmm0
0000000140cad4d5  448b4b18             mov      r9d, dword ptr [rbx + 0x18]
0000000140cad4d9  8b431c               mov      eax, dword ptr [rbx + 0x1c]
0000000140cad4dc  413bc1               cmp      eax, r9d
0000000140cad4df  733d                 jae      0x140cad51e
0000000140cad4e1  4c8b4308             mov      r8, qword ptr [rbx + 8]
0000000140cad4e5  8d5001               lea      edx, [rax + 1]
0000000140cad4e8  8bc8                 mov      ecx, eax
0000000140cad4ea  89531c               mov      dword ptr [rbx + 0x1c], edx
0000000140cad4ed  c1ea06               shr      edx, 6
0000000140cad4f0  49d3e8               shr      r8, cl
0000000140cad4f3  c1e806               shr      eax, 6
0000000140cad4f6  3bc2                 cmp      eax, edx
0000000140cad4f8  7416                 je       0x140cad510
0000000140cad4fa  418d413f             lea      eax, [r9 + 0x3f]
0000000140cad4fe  c1e806               shr      eax, 6
0000000140cad501  3bd0                 cmp      edx, eax
0000000140cad503  730b                 jae      0x140cad510
0000000140cad505  488b03               mov      rax, qword ptr [rbx]
0000000140cad508  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140cad50c  48894b08             mov      qword ptr [rbx + 8], rcx
0000000140cad510  41f6c001             test     r8b, 1
0000000140cad514  7408                 je       0x140cad51e
0000000140cad516  f30f102d1a7c2d02     movss    xmm5, dword ptr [rip + 0x22d7c1a]
0000000140cad51e  f30f1006             movss    xmm0, dword ptr [rsi]
0000000140cad522  0f57e4               xorps    xmm4, xmm4
0000000140cad525  f30f105608           movss    xmm2, dword ptr [rsi + 8]
0000000140cad52a  f30f104e04           movss    xmm1, dword ptr [rsi + 4]
0000000140cad52f  4c8b7c2478           mov      r15, qword ptr [rsp + 0x78]
0000000140cad534  4c8b642470           mov      r12, qword ptr [rsp + 0x70]
0000000140cad539  f30f59d2             mulss    xmm2, xmm2
0000000140cad53d  f30f59c0             mulss    xmm0, xmm0
0000000140cad541  f30f59c9             mulss    xmm1, xmm1
0000000140cad545  f30f5cf8             subss    xmm7, xmm0
0000000140cad549  0f57c0               xorps    xmm0, xmm0
0000000140cad54c  f30f5cf9             subss    xmm7, xmm1
0000000140cad550  f30f5cfa             subss    xmm7, xmm2
0000000140cad554  0f28d0               movaps   xmm2, xmm0
0000000140cad557  f30f5fd7             maxss    xmm2, xmm7
0000000140cad55b  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140cad560  0f2f1569d52c02       comiss   xmm2, dword ptr [rip + 0x22cd569]
0000000140cad567  7636                 jbe      0x140cad59f
0000000140cad569  0f28c2               movaps   xmm0, xmm2
0000000140cad56c  0f2815cd2d4602       movaps   xmm2, xmmword ptr [rip + 0x2462dcd]
0000000140cad573  0f28e0               movaps   xmm4, xmm0
0000000140cad576  0f28d8               movaps   xmm3, xmm0
0000000140cad579  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cad57d  0f28cc               movaps   xmm1, xmm4
0000000140cad580  0f28c3               movaps   xmm0, xmm3
0000000140cad583  f30f59c3             mulss    xmm0, xmm3
0000000140cad587  f30f591dc12d4602     mulss    xmm3, dword ptr [rip + 0x2462dc1]
0000000140cad58f  f30f59c8             mulss    xmm1, xmm0
0000000140cad593  f30f5cd1             subss    xmm2, xmm1
0000000140cad597  f30f59d3             mulss    xmm2, xmm3
0000000140cad59b  f30f59e2             mulss    xmm4, xmm2
0000000140cad59f  f30f59e5             mulss    xmm4, xmm5
0000000140cad5a3  b001                 mov      al, 1
0000000140cad5a5  f30f11660c           movss    dword ptr [rsi + 0xc], xmm4
0000000140cad5aa  4883c440             add      rsp, 0x40
0000000140cad5ae  415e                 pop      r14
0000000140cad5b0  5f                   pop      rdi
0000000140cad5b1  5e                   pop      rsi
0000000140cad5b2  5d                   pop      rbp
0000000140cad5b3  5b                   pop      rbx
0000000140cad5b4  c3                   ret      
