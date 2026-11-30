; 0x140b3d640..0x140b3d7eb linear .pdata disassembly
0000000140b3d640  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140b3d645  57                   push     rdi
0000000140b3d646  4883ec70             sub      rsp, 0x70
0000000140b3d64a  488bf9               mov      rdi, rcx
0000000140b3d64d  e81e066101           call     0x14214dc70
0000000140b3d652  488bc8               mov      rcx, rax
0000000140b3d655  488b10               mov      rdx, qword ptr [rax]
0000000140b3d658  ff9270020000         call     qword ptr [rdx + 0x270]
0000000140b3d65e  488bd8               mov      rbx, rax
0000000140b3d661  4885c0               test     rax, rax
0000000140b3d664  0f8473010000         je       0x140b3d7dd
0000000140b3d66a  488b10               mov      rdx, qword ptr [rax]
0000000140b3d66d  488bc8               mov      rcx, rax
0000000140b3d670  4c8b4208             mov      r8, qword ptr [rdx + 8]
0000000140b3d674  488d15f5d40303       lea      rdx, [rip + 0x303d4f5]
0000000140b3d67b  41ffd0               call     r8
0000000140b3d67e  84c0                 test     al, al
0000000140b3d680  0f8457010000         je       0x140b3d7dd
0000000140b3d686  488bcb               mov      rcx, rbx
0000000140b3d689  4889b42488000000     mov      qword ptr [rsp + 0x88], rsi
0000000140b3d691  e86ad4a2ff           call     0x14056ab00
0000000140b3d696  488bf0               mov      rsi, rax
0000000140b3d699  4885c0               test     rax, rax
0000000140b3d69c  0f8433010000         je       0x140b3d7d5
0000000140b3d6a2  488bc8               mov      rcx, rax
0000000140b3d6a5  e8b68cc4ff           call     0x140786360
0000000140b3d6aa  488bcf               mov      rcx, rdi
0000000140b3d6ad  488bd8               mov      rbx, rax
0000000140b3d6b0  e8db541d00           call     0x140d12b90
0000000140b3d6b5  488bcf               mov      rcx, rdi
0000000140b3d6b8  483bd8               cmp      rbx, rax
0000000140b3d6bb  7413                 je       0x140b3d6d0
0000000140b3d6bd  33d2                 xor      edx, edx
0000000140b3d6bf  c686e112000000       mov      byte ptr [rsi + 0x12e1], 0
0000000140b3d6c6  e8a51b6101           call     0x14214f270
0000000140b3d6cb  e905010000           jmp      0x140b3d7d5
0000000140b3d6d0  4889ac2480000000     mov      qword ptr [rsp + 0x80], rbp
0000000140b3d6d8  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140b3d6dd  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000140b3d6e2  440f29442440         movaps   xmmword ptr [rsp + 0x40], xmm8
0000000140b3d6e8  e8e3016101           call     0x14214d8d0
0000000140b3d6ed  f30f1035efd34302     movss    xmm6, dword ptr [rip + 0x243d3ef]
0000000140b3d6f5  0f57c0               xorps    xmm0, xmm0
0000000140b3d6f8  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140b3d6fd  4032ed               xor      bpl, bpl
0000000140b3d700  0f28fe               movaps   xmm7, xmm6
0000000140b3d703  440f28c6             movaps   xmm8, xmm6
0000000140b3d707  488b18               mov      rbx, qword ptr [rax]
0000000140b3d70a  4885db               test     rbx, rbx
0000000140b3d70d  0f8486000000         je       0x140b3d799
0000000140b3d713  488b8ba0010000       mov      rcx, qword ptr [rbx + 0x1a0]
0000000140b3d71a  488b01               mov      rax, qword ptr [rcx]
0000000140b3d71d  ff5030               call     qword ptr [rax + 0x30]
0000000140b3d720  4883b89002000000     cmp      qword ptr [rax + 0x290], 0
0000000140b3d728  745f                 je       0x140b3d789
0000000140b3d72a  488bcb               mov      rcx, rbx
0000000140b3d72d  e88e056101           call     0x14214dcc0
0000000140b3d732  488bf8               mov      rdi, rax
0000000140b3d735  4c8b80d0000000       mov      r8, qword ptr [rax + 0xd0]
0000000140b3d73c  4d85c0               test     r8, r8
0000000140b3d73f  7448                 je       0x140b3d789
0000000140b3d741  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000140b3d746  488bcb               mov      rcx, rbx
0000000140b3d749  488d542430           lea      rdx, [rsp + 0x30]
0000000140b3d74e  40b501               mov      bpl, 1
0000000140b3d751  e85a0b6101           call     0x14214e2b0
0000000140b3d756  0f28d6               movaps   xmm2, xmm6
0000000140b3d759  488bcb               mov      rcx, rbx
0000000140b3d75c  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140b3d75f  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140b3d764  488b97c0000000       mov      rdx, qword ptr [rdi + 0xc0]
0000000140b3d76b  e8c005e5ff           call     0x14098dd30
0000000140b3d770  488b97c8000000       mov      rdx, qword ptr [rdi + 0xc8]
0000000140b3d777  0f28d6               movaps   xmm2, xmm6
0000000140b3d77a  488bcb               mov      rcx, rbx
0000000140b3d77d  0f28f8               movaps   xmm7, xmm0
0000000140b3d780  e8ab05e5ff           call     0x14098dd30
0000000140b3d785  440f28c0             movaps   xmm8, xmm0
0000000140b3d789  488b9bc8010000       mov      rbx, qword ptr [rbx + 0x1c8]
0000000140b3d790  4885db               test     rbx, rbx
0000000140b3d793  0f857affffff         jne      0x140b3d713
0000000140b3d799  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000140b3d79e  f30f11bee4120000     movss    dword ptr [rsi + 0x12e4], xmm7
0000000140b3d7a6  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000140b3d7ab  f3440f1186e8120000   movss    dword ptr [rsi + 0x12e8], xmm8
0000000140b3d7b4  440f28442440         movaps   xmm8, xmmword ptr [rsp + 0x40]
0000000140b3d7ba  4088aee1120000       mov      byte ptr [rsi + 0x12e1], bpl
0000000140b3d7c1  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140b3d7c6  488bac2480000000     mov      rbp, qword ptr [rsp + 0x80]
0000000140b3d7ce  0f1186f0120000       movups   xmmword ptr [rsi + 0x12f0], xmm0
0000000140b3d7d5  488bb42488000000     mov      rsi, qword ptr [rsp + 0x88]
0000000140b3d7dd  488b9c2490000000     mov      rbx, qword ptr [rsp + 0x90]
0000000140b3d7e5  4883c470             add      rsp, 0x70
0000000140b3d7e9  5f                   pop      rdi
0000000140b3d7ea  c3                   ret      
