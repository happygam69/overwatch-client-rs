; 0x142cdf710..0x142cdf8c6 linear .pdata disassembly
0000000142cdf710  488bc4               mov      rax, rsp
0000000142cdf713  53                   push     rbx
0000000142cdf714  56                   push     rsi
0000000142cdf715  4883ec78             sub      rsp, 0x78
0000000142cdf719  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
0000000142cdf71d  498bf0               mov      rsi, r8
0000000142cdf720  48896808             mov      qword ptr [rax + 8], rbp
0000000142cdf724  0f28f9               movaps   xmm7, xmm1
0000000142cdf727  4c896018             mov      qword ptr [rax + 0x18], r12
0000000142cdf72b  4533e4               xor      r12d, r12d
0000000142cdf72e  4c897020             mov      qword ptr [rax + 0x20], r14
0000000142cdf732  418bec               mov      ebp, r12d
0000000142cdf735  4c8978e8             mov      qword ptr [rax - 0x18], r15
0000000142cdf739  4c8bf1               mov      r14, rcx
0000000142cdf73c  4c637924             movsxd   r15, dword ptr [rcx + 0x24]
0000000142cdf740  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000142cdf745  66440f6f0d02d99000   movdqa   xmm9, xmmword ptr [rip + 0x90d902]
0000000142cdf74e  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
0000000142cdf753  66440f6f1504d99000   movdqa   xmm10, xmmword ptr [rip + 0x90d904]
0000000142cdf75c  4d85ff               test     r15, r15
0000000142cdf75f  0f8efd000000         jle      0x142cdf862
0000000142cdf765  48897810             mov      qword ptr [rax + 0x10], rdi
0000000142cdf769  418bfc               mov      edi, r12d
0000000142cdf76c  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142cdf770  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000142cdf775  450f57c0             xorps    xmm8, xmm8
0000000142cdf779  0f1f8000000000       nop      dword ptr [rax]
0000000142cdf780  498b5e18             mov      rbx, qword ptr [r14 + 0x18]
0000000142cdf784  488b5c1f34           mov      rbx, qword ptr [rdi + rbx + 0x34]
0000000142cdf789  488bcb               mov      rcx, rbx
0000000142cdf78c  e8af49fdff           call     0x142cb4140
0000000142cdf791  488bcb               mov      rcx, rbx
0000000142cdf794  0f28f0               movaps   xmm6, xmm0
0000000142cdf797  e86445fdff           call     0x142cb3d00
0000000142cdf79c  0f28d8               movaps   xmm3, xmm0
0000000142cdf79f  410f28c2             movaps   xmm0, xmm10
0000000142cdf7a3  0f59db               mulps    xmm3, xmm3
0000000142cdf7a6  0f28d3               movaps   xmm2, xmm3
0000000142cdf7a9  0fc6d399             shufps   xmm2, xmm3, 0x99
0000000142cdf7ad  f30f58da             addss    xmm3, xmm2
0000000142cdf7b1  0f28ca               movaps   xmm1, xmm2
0000000142cdf7b4  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cdf7b8  f30f58d9             addss    xmm3, xmm1
0000000142cdf7bc  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cdf7c0  0fc2c301             cmpltps  xmm0, xmm3
0000000142cdf7c4  0f50c0               movmskps eax, xmm0
0000000142cdf7c7  83f80f               cmp      eax, 0xf
0000000142cdf7ca  7462                 je       0x142cdf82e
0000000142cdf7cc  0f59f6               mulps    xmm6, xmm6
0000000142cdf7cf  0f28ce               movaps   xmm1, xmm6
0000000142cdf7d2  0fc6ce99             shufps   xmm1, xmm6, 0x99
0000000142cdf7d6  f30f58f1             addss    xmm6, xmm1
0000000142cdf7da  0f28c1               movaps   xmm0, xmm1
0000000142cdf7dd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdf7e1  f30f58f0             addss    xmm6, xmm0
0000000142cdf7e5  410f28c1             movaps   xmm0, xmm9
0000000142cdf7e9  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cdf7ed  0fc2c601             cmpltps  xmm0, xmm6
0000000142cdf7f1  0f50c0               movmskps eax, xmm0
0000000142cdf7f4  83f80f               cmp      eax, 0xf
0000000142cdf7f7  7435                 je       0x142cdf82e
0000000142cdf7f9  498b4e18             mov      rcx, qword ptr [r14 + 0x18]
0000000142cdf7fd  0f28cf               movaps   xmm1, xmm7
0000000142cdf800  4863c5               movsxd   rax, ebp
0000000142cdf803  48c1e006             shl      rax, 6
0000000142cdf807  f30f584c0f20         addss    xmm1, dword ptr [rdi + rcx + 0x20]
0000000142cdf80d  f30f114c0f20         movss    dword ptr [rdi + rcx + 0x20], xmm1
0000000142cdf813  4883c120             add      rcx, 0x20
0000000142cdf817  f30f1006             movss    xmm0, dword ptr [rsi]
0000000142cdf81b  4803c8               add      rcx, rax
0000000142cdf81e  0f2fc1               comiss   xmm0, xmm1
0000000142cdf821  488bc6               mov      rax, rsi
0000000142cdf824  480f47c1             cmova    rax, rcx
0000000142cdf828  f30f1010             movss    xmm2, dword ptr [rax]
0000000142cdf82c  eb0d                 jmp      0x142cdf83b
0000000142cdf82e  498b4618             mov      rax, qword ptr [r14 + 0x18]
0000000142cdf832  410f28d0             movaps   xmm2, xmm8
0000000142cdf836  4489640720           mov      dword ptr [rdi + rax + 0x20], r12d
0000000142cdf83b  ffc5                 inc      ebp
0000000142cdf83d  f30f1116             movss    dword ptr [rsi], xmm2
0000000142cdf841  4883c740             add      rdi, 0x40
0000000142cdf845  4983ef01             sub      r15, 1
0000000142cdf849  0f8531ffffff         jne      0x142cdf780
0000000142cdf84f  440f28442440         movaps   xmm8, xmmword ptr [rsp + 0x40]
0000000142cdf855  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cdf85a  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000142cdf862  498b9e40010000       mov      rbx, qword ptr [r14 + 0x140]
0000000142cdf869  440f28542420         movaps   xmm10, xmmword ptr [rsp + 0x20]
0000000142cdf86f  440f284c2430         movaps   xmm9, xmmword ptr [rsp + 0x30]
0000000142cdf875  4c8b7c2470           mov      r15, qword ptr [rsp + 0x70]
0000000142cdf87a  4c8bb424a8000000     mov      r14, qword ptr [rsp + 0xa8]
0000000142cdf882  4c8ba424a0000000     mov      r12, qword ptr [rsp + 0xa0]
0000000142cdf88a  488bac2490000000     mov      rbp, qword ptr [rsp + 0x90]
0000000142cdf892  4885db               test     rbx, rbx
0000000142cdf895  7423                 je       0x142cdf8ba
0000000142cdf897  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cdf8a0  4c8bc6               mov      r8, rsi
0000000142cdf8a3  0f28cf               movaps   xmm1, xmm7
0000000142cdf8a6  488bcb               mov      rcx, rbx
0000000142cdf8a9  e862feffff           call     0x142cdf710
0000000142cdf8ae  488b9b50010000       mov      rbx, qword ptr [rbx + 0x150]
0000000142cdf8b5  4885db               test     rbx, rbx
0000000142cdf8b8  75e6                 jne      0x142cdf8a0
0000000142cdf8ba  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000142cdf8bf  4883c478             add      rsp, 0x78
0000000142cdf8c3  5e                   pop      rsi
0000000142cdf8c4  5b                   pop      rbx
0000000142cdf8c5  c3                   ret      
