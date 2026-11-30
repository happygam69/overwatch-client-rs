; 0x142cd1bb0..0x142cd1edc linear .pdata disassembly
0000000142cd1bb0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cd1bb5  55                   push     rbp
0000000142cd1bb6  56                   push     rsi
0000000142cd1bb7  57                   push     rdi
0000000142cd1bb8  488d6c24c0           lea      rbp, [rsp - 0x40]
0000000142cd1bbd  4881ec40010000       sub      rsp, 0x140
0000000142cd1bc4  0f29b42430010000     movaps   xmmword ptr [rsp + 0x130], xmm6
0000000142cd1bcc  488b056d43df00       mov      rax, qword ptr [rip + 0xdf436d]
0000000142cd1bd3  4833c4               xor      rax, rsp
0000000142cd1bd6  48894520             mov      qword ptr [rbp + 0x20], rax
0000000142cd1bda  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142cd1bdf  33c0                 xor      eax, eax
0000000142cd1be1  410f1029             movups   xmm5, xmmword ptr [r9]
0000000142cd1be5  0f28e2               movaps   xmm4, xmm2
0000000142cd1be8  410f5c28             subps    xmm5, xmmword ptr [r8]
0000000142cd1bec  0fc6e2c9             shufps   xmm4, xmm2, 0xc9
0000000142cd1bf0  0f28da               movaps   xmm3, xmm2
0000000142cd1bf3  0fc6daff             shufps   xmm3, xmm2, 0xff
0000000142cd1bf7  0f28cc               movaps   xmm1, xmm4
0000000142cd1bfa  488bfa               mov      rdi, rdx
0000000142cd1bfd  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cd1c02  488bd9               mov      rbx, rcx
0000000142cd1c05  89442438             mov      dword ptr [rsp + 0x38], eax
0000000142cd1c09  0f59dd               mulps    xmm3, xmm5
0000000142cd1c0c  0f28c5               movaps   xmm0, xmm5
0000000142cd1c0f  488bd1               mov      rdx, rcx
0000000142cd1c12  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cd1c17  0fc6c5c9             shufps   xmm0, xmm5, 0xc9
0000000142cd1c1b  498bf0               mov      rsi, r8
0000000142cd1c1e  0f59c2               mulps    xmm0, xmm2
0000000142cd1c21  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cd1c26  0f59cd               mulps    xmm1, xmm5
0000000142cd1c29  89442458             mov      dword ptr [rsp + 0x58], eax
0000000142cd1c2d  c745b4ffffffff       mov      dword ptr [rbp - 0x4c], 0xffffffff
0000000142cd1c34  8845bc               mov      byte ptr [rbp - 0x44], al
0000000142cd1c37  0f5cc8               subps    xmm1, xmm0
0000000142cd1c3a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1c3e  0f58d9               addps    xmm3, xmm1
0000000142cd1c41  0f28c3               movaps   xmm0, xmm3
0000000142cd1c44  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cd1c48  0f59dc               mulps    xmm3, xmm4
0000000142cd1c4b  0f59c2               mulps    xmm0, xmm2
0000000142cd1c4e  0f5cd8               subps    xmm3, xmm0
0000000142cd1c51  0f2805a82d2b00       movaps   xmm0, xmmword ptr [rip + 0x2b2da8]
0000000142cd1c58  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cd1c5d  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cd1c62  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd1c66  0f58db               addps    xmm3, xmm3
0000000142cd1c69  0f58dd               addps    xmm3, xmm5
0000000142cd1c6c  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142cd1c71  e8ea3effff           call     0x142cc5b60
0000000142cd1c76  0f2805832d2b00       movaps   xmm0, xmmword ptr [rip + 0x2b2d83]
0000000142cd1c7d  488d442420           lea      rax, [rsp + 0x20]
0000000142cd1c82  0f280d178f7c00       movaps   xmm1, xmmword ptr [rip + 0x7c8f17]
0000000142cd1c89  488d542430           lea      rdx, [rsp + 0x30]
0000000142cd1c8e  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cd1c93  488d4dc0             lea      rcx, [rbp - 0x40]
0000000142cd1c97  0f2805128f7c00       movaps   xmm0, xmmword ptr [rip + 0x7c8f12]
0000000142cd1c9e  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cd1ca2  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cd1ca6  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cd1cab  c744245801000000     mov      dword ptr [rsp + 0x58], 1
0000000142cd1cb3  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cd1cb8  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
0000000142cd1cbc  e87f4affff           call     0x142cc6740
0000000142cd1cc1  0f284500             movaps   xmm0, xmmword ptr [rbp]
0000000142cd1cc5  0fc205f3c3440002     cmpleps  xmm0, xmmword ptr [rip + 0x44c3f3]
0000000142cd1ccd  0f50c0               movmskps eax, xmm0
0000000142cd1cd0  0f280549b29100       movaps   xmm0, xmmword ptr [rip + 0x91b249]
0000000142cd1cd7  0fc2450001           cmpltps  xmm0, xmmword ptr [rbp]
0000000142cd1cdc  83f80f               cmp      eax, 0xf
0000000142cd1cdf  0f94c0               sete     al
0000000142cd1ce2  884720               mov      byte ptr [rdi + 0x20], al
0000000142cd1ce5  0f50c0               movmskps eax, xmm0
0000000142cd1ce8  83f80f               cmp      eax, 0xf
0000000142cd1ceb  0f85af000000         jne      0x142cd1da0
0000000142cd1cf1  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
0000000142cd1cf6  0f5c5dc0             subps    xmm3, xmmword ptr [rbp - 0x40]
0000000142cd1cfa  f30f1035e28d2a00     movss    xmm6, dword ptr [rip + 0x2a8de2]
0000000142cd1d02  0f28d3               movaps   xmm2, xmm3
0000000142cd1d05  0f59d3               mulps    xmm2, xmm3
0000000142cd1d08  0f28ca               movaps   xmm1, xmm2
0000000142cd1d0b  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd1d0f  f30f58d1             addss    xmm2, xmm1
0000000142cd1d13  0f28c1               movaps   xmm0, xmm1
0000000142cd1d16  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd1d1a  f30f58d0             addss    xmm2, xmm0
0000000142cd1d1e  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd1d22  f30f5ef2             divss    xmm6, xmm2
0000000142cd1d26  0f105610             movups   xmm2, xmmword ptr [rsi + 0x10]
0000000142cd1d2a  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cd1d2e  0f59f3               mulps    xmm6, xmm3
0000000142cd1d31  0f28da               movaps   xmm3, xmm2
0000000142cd1d34  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd1d38  0f28c3               movaps   xmm0, xmm3
0000000142cd1d3b  0f28ee               movaps   xmm5, xmm6
0000000142cd1d3e  0f592d7bc34400       mulps    xmm5, xmmword ptr [rip + 0x44c37b]
0000000142cd1d45  0f586dc0             addps    xmm5, xmmword ptr [rbp - 0x40]
0000000142cd1d49  0f59c5               mulps    xmm0, xmm5
0000000142cd1d4c  0f28cd               movaps   xmm1, xmm5
0000000142cd1d4f  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cd1d53  0f59ca               mulps    xmm1, xmm2
0000000142cd1d56  0f5cc8               subps    xmm1, xmm0
0000000142cd1d59  0f28c2               movaps   xmm0, xmm2
0000000142cd1d5c  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd1d60  0f59c5               mulps    xmm0, xmm5
0000000142cd1d63  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1d67  0f58c1               addps    xmm0, xmm1
0000000142cd1d6a  0f28c8               movaps   xmm1, xmm0
0000000142cd1d6d  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd1d71  0f59ca               mulps    xmm1, xmm2
0000000142cd1d74  0f59c3               mulps    xmm0, xmm3
0000000142cd1d77  0f5cc8               subps    xmm1, xmm0
0000000142cd1d7a  0f28c6               movaps   xmm0, xmm6
0000000142cd1d7d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1d81  0f58c9               addps    xmm1, xmm1
0000000142cd1d84  0f58cd               addps    xmm1, xmm5
0000000142cd1d87  0f580e               addps    xmm1, xmmword ptr [rsi]
0000000142cd1d8a  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142cd1d8d  0f105610             movups   xmm2, xmmword ptr [rsi + 0x10]
0000000142cd1d91  0f28da               movaps   xmm3, xmm2
0000000142cd1d94  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd1d98  0f59c3               mulps    xmm0, xmm3
0000000142cd1d9b  e9d9000000           jmp      0x142cd1e79
0000000142cd1da0  8b4334               mov      eax, dword ptr [rbx + 0x34]
0000000142cd1da3  0f282566b19100       movaps   xmm4, xmmword ptr [rip + 0x91b166]
0000000142cd1daa  0f28354f2c2b00       movaps   xmm6, xmmword ptr [rip + 0x2b2c4f]
0000000142cd1db1  0f286c2420           movaps   xmm5, xmmword ptr [rsp + 0x20]
0000000142cd1db6  85c0                 test     eax, eax
0000000142cd1db8  7e52                 jle      0x142cd1e0c
0000000142cd1dba  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000142cd1dbe  8bd0                 mov      edx, eax
0000000142cd1dc0  0f1019               movups   xmm3, xmmword ptr [rcx]
0000000142cd1dc3  0f28d3               movaps   xmm2, xmm3
0000000142cd1dc6  0f59d5               mulps    xmm2, xmm5
0000000142cd1dc9  0f28ca               movaps   xmm1, xmm2
0000000142cd1dcc  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd1dd0  f30f58d1             addss    xmm2, xmm1
0000000142cd1dd4  0f28c1               movaps   xmm0, xmm1
0000000142cd1dd7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd1ddb  0f28cb               movaps   xmm1, xmm3
0000000142cd1dde  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cd1de2  f30f58d0             addss    xmm2, xmm0
0000000142cd1de6  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd1dea  0f5cca               subps    xmm1, xmm2
0000000142cd1ded  0f28c1               movaps   xmm0, xmm1
0000000142cd1df0  0fc2c401             cmpltps  xmm0, xmm4
0000000142cd1df4  0f50c0               movmskps eax, xmm0
0000000142cd1df7  83f80f               cmp      eax, 0xf
0000000142cd1dfa  7506                 jne      0x142cd1e02
0000000142cd1dfc  0f28f3               movaps   xmm6, xmm3
0000000142cd1dff  0f28e1               movaps   xmm4, xmm1
0000000142cd1e02  4883c110             add      rcx, 0x10
0000000142cd1e06  4883ea01             sub      rdx, 1
0000000142cd1e0a  75b4                 jne      0x142cd1dc0
0000000142cd1e0c  0f105610             movups   xmm2, xmmword ptr [rsi + 0x10]
0000000142cd1e10  0f5825a9c24400       addps    xmm4, xmmword ptr [rip + 0x44c2a9]
0000000142cd1e17  0f28da               movaps   xmm3, xmm2
0000000142cd1e1a  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd1e1e  0f28c3               movaps   xmm0, xmm3
0000000142cd1e21  0f59e6               mulps    xmm4, xmm6
0000000142cd1e24  0f58e5               addps    xmm4, xmm5
0000000142cd1e27  0f59c4               mulps    xmm0, xmm4
0000000142cd1e2a  0f28cc               movaps   xmm1, xmm4
0000000142cd1e2d  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cd1e31  0f59ca               mulps    xmm1, xmm2
0000000142cd1e34  0f5cc8               subps    xmm1, xmm0
0000000142cd1e37  0f28c2               movaps   xmm0, xmm2
0000000142cd1e3a  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd1e3e  0f59c4               mulps    xmm0, xmm4
0000000142cd1e41  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1e45  0f58c1               addps    xmm0, xmm1
0000000142cd1e48  0f28c8               movaps   xmm1, xmm0
0000000142cd1e4b  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd1e4f  0f59ca               mulps    xmm1, xmm2
0000000142cd1e52  0f59c3               mulps    xmm0, xmm3
0000000142cd1e55  0f5cc8               subps    xmm1, xmm0
0000000142cd1e58  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1e5c  0f58c9               addps    xmm1, xmm1
0000000142cd1e5f  0f58cc               addps    xmm1, xmm4
0000000142cd1e62  0f580e               addps    xmm1, xmmword ptr [rsi]
0000000142cd1e65  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142cd1e68  0f105610             movups   xmm2, xmmword ptr [rsi + 0x10]
0000000142cd1e6c  0f28da               movaps   xmm3, xmm2
0000000142cd1e6f  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd1e73  0f28c3               movaps   xmm0, xmm3
0000000142cd1e76  0f59c6               mulps    xmm0, xmm6
0000000142cd1e79  0f28ce               movaps   xmm1, xmm6
0000000142cd1e7c  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142cd1e80  0f59ca               mulps    xmm1, xmm2
0000000142cd1e83  0f5cc8               subps    xmm1, xmm0
0000000142cd1e86  0f28c2               movaps   xmm0, xmm2
0000000142cd1e89  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd1e8d  0f59c6               mulps    xmm0, xmm6
0000000142cd1e90  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1e94  0f58c1               addps    xmm0, xmm1
0000000142cd1e97  0f28c8               movaps   xmm1, xmm0
0000000142cd1e9a  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd1e9e  0f59ca               mulps    xmm1, xmm2
0000000142cd1ea1  0f59c3               mulps    xmm0, xmm3
0000000142cd1ea4  0f5cc8               subps    xmm1, xmm0
0000000142cd1ea7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1eab  0f58c9               addps    xmm1, xmm1
0000000142cd1eae  0f58ce               addps    xmm1, xmm6
0000000142cd1eb1  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142cd1eb5  488b4d20             mov      rcx, qword ptr [rbp + 0x20]
0000000142cd1eb9  4833cc               xor      rcx, rsp
0000000142cd1ebc  e87f1e9fff           call     0x1426c3d40
0000000142cd1ec1  488b9c2470010000     mov      rbx, qword ptr [rsp + 0x170]
0000000142cd1ec9  0f28b42430010000     movaps   xmm6, xmmword ptr [rsp + 0x130]
0000000142cd1ed1  4881c440010000       add      rsp, 0x140
0000000142cd1ed8  5f                   pop      rdi
0000000142cd1ed9  5e                   pop      rsi
0000000142cd1eda  5d                   pop      rbp
0000000142cd1edb  c3                   ret      
