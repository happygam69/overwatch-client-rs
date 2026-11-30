; 0x142cc38a0..0x142cc3baa linear .pdata disassembly
0000000142cc38a0  4c8bdc               mov      r11, rsp
0000000142cc38a3  55                   push     rbp
0000000142cc38a4  498dab08fbffff       lea      rbp, [r11 - 0x4f8]
0000000142cc38ab  4881ecf0050000       sub      rsp, 0x5f0
0000000142cc38b2  488b058726e000       mov      rax, qword ptr [rip + 0xe02687]
0000000142cc38b9  4833c4               xor      rax, rsp
0000000142cc38bc  488985b0040000       mov      qword ptr [rbp + 0x4b0], rax
0000000142cc38c3  f3410f105814         movss    xmm3, dword ptr [r8 + 0x14]
0000000142cc38c9  418b4010             mov      eax, dword ptr [r8 + 0x10]
0000000142cc38cd  49895b20             mov      qword ptr [r11 + 0x20], rbx
0000000142cc38d1  498973f0             mov      qword ptr [r11 - 0x10], rsi
0000000142cc38d5  49897be8             mov      qword ptr [r11 - 0x18], rdi
0000000142cc38d9  498bf8               mov      rdi, r8
0000000142cc38dc  4d896bd8             mov      qword ptr [r11 - 0x28], r13
0000000142cc38e0  4c8bea               mov      r13, rdx
0000000142cc38e3  4d8973d0             mov      qword ptr [r11 - 0x30], r14
0000000142cc38e7  4c8bf1               mov      r14, rcx
0000000142cc38ea  498b4808             mov      rcx, qword ptr [r8 + 8]
0000000142cc38ee  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc38f2  0f295c2430           movaps   xmmword ptr [rsp + 0x30], xmm3
0000000142cc38f7  4d897bc8             mov      qword ptr [r11 - 0x38], r15
0000000142cc38fb  0f1009               movups   xmm1, xmmword ptr [rcx]
0000000142cc38fe  0f28d1               movaps   xmm2, xmm1
0000000142cc3901  83f801               cmp      eax, 1
0000000142cc3904  7e1a                 jle      0x142cc3920
0000000142cc3906  4883c110             add      rcx, 0x10
0000000142cc390a  8d50ff               lea      edx, [rax - 1]
0000000142cc390d  0f1f00               nop      dword ptr [rax]
0000000142cc3910  0f5d11               minps    xmm2, xmmword ptr [rcx]
0000000142cc3913  0f5f09               maxps    xmm1, xmmword ptr [rcx]
0000000142cc3916  488d4910             lea      rcx, [rcx + 0x10]
0000000142cc391a  4883ea01             sub      rdx, 1
0000000142cc391e  75f0                 jne      0x142cc3910
0000000142cc3920  0f5cd3               subps    xmm2, xmm3
0000000142cc3923  0f58cb               addps    xmm1, xmm3
0000000142cc3926  0f28c2               movaps   xmm0, xmm2
0000000142cc3929  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142cc392e  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc3932  0f50c0               movmskps eax, xmm0
0000000142cc3935  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
0000000142cc3939  83e007               and      eax, 7
0000000142cc393c  3c07                 cmp      al, 7
0000000142cc393e  7529                 jne      0x142cc3969
0000000142cc3940  0f282549f93b00       movaps   xmm4, xmmword ptr [rip + 0x3bf949]
0000000142cc3947  0f28c2               movaps   xmm0, xmm2
0000000142cc394a  0f54c4               andps    xmm0, xmm4
0000000142cc394d  0fc2c400             cmpeqps  xmm0, xmm4
0000000142cc3951  0f50c0               movmskps eax, xmm0
0000000142cc3954  a807                 test     al, 7
0000000142cc3956  7511                 jne      0x142cc3969
0000000142cc3958  0f28c1               movaps   xmm0, xmm1
0000000142cc395b  0f54c4               andps    xmm0, xmm4
0000000142cc395e  0fc2c400             cmpeqps  xmm0, xmm4
0000000142cc3962  0f50c0               movmskps eax, xmm0
0000000142cc3965  a807                 test     al, 7
0000000142cc3967  740f                 je       0x142cc3978
0000000142cc3969  0f58d3               addps    xmm2, xmm3
0000000142cc396c  0f5ccb               subps    xmm1, xmm3
0000000142cc396f  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142cc3974  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
0000000142cc3978  4d8b08               mov      r9, qword ptr [r8]
0000000142cc397b  488d4590             lea      rax, [rbp - 0x70]
0000000142cc397f  48898590000000       mov      qword ptr [rbp + 0x90], rax
0000000142cc3986  498d8eb0010000       lea      rcx, [r14 + 0x1b0]
0000000142cc398d  488d4590             lea      rax, [rbp - 0x70]
0000000142cc3991  4c894c2448           mov      qword ptr [rsp + 0x48], r9
0000000142cc3996  0f57c0               xorps    xmm0, xmm0
0000000142cc3999  49c1e930             shr      r9, 0x30
0000000142cc399d  4533ff               xor      r15d, r15d
0000000142cc39a0  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cc39a5  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cc39aa  4c897c2450           mov      qword ptr [rsp + 0x50], r15
0000000142cc39af  488d542440           lea      rdx, [rsp + 0x40]
0000000142cc39b4  48c7859800000020000000 mov      qword ptr [rbp + 0x98], 0x20
0000000142cc39bf  f30f7f442458         movdqu   xmmword ptr [rsp + 0x58], xmm0
0000000142cc39c5  4c89742440           mov      qword ptr [rsp + 0x40], r14
0000000142cc39ca  e84198ffff           call     0x142cbd210
0000000142cc39cf  48639d9c000000       movsxd   rbx, dword ptr [rbp + 0x9c]
0000000142cc39d6  85db                 test     ebx, ebx
0000000142cc39d8  0f8e6f010000         jle      0x142cc3b4d
0000000142cc39de  8b4f10               mov      ecx, dword ptr [rdi + 0x10]
0000000142cc39e1  488d85a0000000       lea      rax, [rbp + 0xa0]
0000000142cc39e8  488985a0040000       mov      qword ptr [rbp + 0x4a0], rax
0000000142cc39ef  4c89a424d8050000     mov      qword ptr [rsp + 0x5d8], r12
0000000142cc39f7  c785a804000040000000 mov      dword ptr [rbp + 0x4a8], 0x40
0000000142cc3a01  898dac040000         mov      dword ptr [rbp + 0x4ac], ecx
0000000142cc3a07  83f940               cmp      ecx, 0x40
0000000142cc3a0a  7e29                 jle      0x142cc3a35
0000000142cc3a0c  898da8040000         mov      dword ptr [rbp + 0x4a8], ecx
0000000142cc3a12  4c8d05e76f2b00       lea      r8, [rip + 0x2b6fe7]
0000000142cc3a19  c1e104               shl      ecx, 4
0000000142cc3a1c  4533c9               xor      r9d, r9d
0000000142cc3a1f  ba10000000           mov      edx, 0x10
0000000142cc3a24  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc3a29  e8b2a4feff           call     0x142cadee0
0000000142cc3a2e  488985a0040000       mov      qword ptr [rbp + 0x4a0], rax
0000000142cc3a35  4c8be3               mov      r12, rbx
0000000142cc3a38  498bdf               mov      rbx, r15
0000000142cc3a3b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc3a40  488b8590000000       mov      rax, qword ptr [rbp + 0x90]
0000000142cc3a47  488d542470           lea      rdx, [rsp + 0x70]
0000000142cc3a4c  4d8bc6               mov      r8, r14
0000000142cc3a4f  48630cd8             movsxd   rcx, dword ptr [rax + rbx*8]
0000000142cc3a53  4c8d3c49             lea      r15, [rcx + rcx*2]
0000000142cc3a57  49c1e706             shl      r15, 6
0000000142cc3a5b  4d03beb8020000       add      r15, qword ptr [r14 + 0x2b8]
0000000142cc3a62  498bcf               mov      rcx, r15
0000000142cc3a65  e81651ffff           call     0x142cb8b80
0000000142cc3a6a  33c9                 xor      ecx, ecx
0000000142cc3a6c  394f10               cmp      dword ptr [rdi + 0x10], ecx
0000000142cc3a6f  7e6e                 jle      0x142cc3adf
0000000142cc3a71  33d2                 xor      edx, edx
0000000142cc3a73  0f285580             movaps   xmm2, xmmword ptr [rbp - 0x80]
0000000142cc3a77  ffc1                 inc      ecx
0000000142cc3a79  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142cc3a7d  0f28da               movaps   xmm3, xmm2
0000000142cc3a80  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cc3a84  0f28e2               movaps   xmm4, xmm2
0000000142cc3a87  0fc6e2ff             shufps   xmm4, xmm2, 0xff
0000000142cc3a8b  0f102c02             movups   xmm5, xmmword ptr [rdx + rax]
0000000142cc3a8f  0f5c6c2470           subps    xmm5, xmmword ptr [rsp + 0x70]
0000000142cc3a94  488b85a0040000       mov      rax, qword ptr [rbp + 0x4a0]
0000000142cc3a9b  0f59e5               mulps    xmm4, xmm5
0000000142cc3a9e  0f28c5               movaps   xmm0, xmm5
0000000142cc3aa1  0fc6c5c9             shufps   xmm0, xmm5, 0xc9
0000000142cc3aa5  0f28cd               movaps   xmm1, xmm5
0000000142cc3aa8  0f59c2               mulps    xmm0, xmm2
0000000142cc3aab  0f59cb               mulps    xmm1, xmm3
0000000142cc3aae  0f5cc8               subps    xmm1, xmm0
0000000142cc3ab1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc3ab5  0f58e1               addps    xmm4, xmm1
0000000142cc3ab8  0f28c4               movaps   xmm0, xmm4
0000000142cc3abb  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cc3abf  0f59e3               mulps    xmm4, xmm3
0000000142cc3ac2  0f59c2               mulps    xmm0, xmm2
0000000142cc3ac5  0f5ce0               subps    xmm4, xmm0
0000000142cc3ac8  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cc3acc  0f58e4               addps    xmm4, xmm4
0000000142cc3acf  0f58e5               addps    xmm4, xmm5
0000000142cc3ad2  0f112402             movups   xmmword ptr [rdx + rax], xmm4
0000000142cc3ad6  4883c210             add      rdx, 0x10
0000000142cc3ada  3b4f10               cmp      ecx, dword ptr [rdi + 0x10]
0000000142cc3add  7c94                 jl       0x142cc3a73
0000000142cc3adf  0fb707               movzx    eax, word ptr [rdi]
0000000142cc3ae2  4c8d4f10             lea      r9, [rdi + 0x10]
0000000142cc3ae6  4c8b85a0040000       mov      r8, qword ptr [rbp + 0x4a0]
0000000142cc3aed  498bd6               mov      rdx, r14
0000000142cc3af0  6689442428           mov      word ptr [rsp + 0x28], ax
0000000142cc3af5  498bcf               mov      rcx, r15
0000000142cc3af8  488d442430           lea      rax, [rsp + 0x30]
0000000142cc3afd  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cc3b02  e86953ffff           call     0x142cb8e70
0000000142cc3b07  84c0                 test     al, al
0000000142cc3b09  7416                 je       0x142cc3b21
0000000142cc3b0b  488b8d90000000       mov      rcx, qword ptr [rbp + 0x90]
0000000142cc3b12  488b5718             mov      rdx, qword ptr [rdi + 0x18]
0000000142cc3b16  488b0cd9             mov      rcx, qword ptr [rcx + rbx*8]
0000000142cc3b1a  41ffd5               call     r13
0000000142cc3b1d  84c0                 test     al, al
0000000142cc3b1f  740c                 je       0x142cc3b2d
0000000142cc3b21  48ffc3               inc      rbx
0000000142cc3b24  493bdc               cmp      rbx, r12
0000000142cc3b27  0f8c13ffffff         jl       0x142cc3a40
0000000142cc3b2d  488b8da0040000       mov      rcx, qword ptr [rbp + 0x4a0]
0000000142cc3b34  488d85a0000000       lea      rax, [rbp + 0xa0]
0000000142cc3b3b  483bc8               cmp      rcx, rax
0000000142cc3b3e  7405                 je       0x142cc3b45
0000000142cc3b40  e8bba3feff           call     0x142cadf00
0000000142cc3b45  4c8ba424d8050000     mov      r12, qword ptr [rsp + 0x5d8]
0000000142cc3b4d  488b8d90000000       mov      rcx, qword ptr [rbp + 0x90]
0000000142cc3b54  488d4590             lea      rax, [rbp - 0x70]
0000000142cc3b58  4c8bbc24c0050000     mov      r15, qword ptr [rsp + 0x5c0]
0000000142cc3b60  4c8bb424c8050000     mov      r14, qword ptr [rsp + 0x5c8]
0000000142cc3b68  4c8bac24d0050000     mov      r13, qword ptr [rsp + 0x5d0]
0000000142cc3b70  488bbc24e0050000     mov      rdi, qword ptr [rsp + 0x5e0]
0000000142cc3b78  488bb424e8050000     mov      rsi, qword ptr [rsp + 0x5e8]
0000000142cc3b80  488b9c2418060000     mov      rbx, qword ptr [rsp + 0x618]
0000000142cc3b88  483bc8               cmp      rcx, rax
0000000142cc3b8b  7405                 je       0x142cc3b92
0000000142cc3b8d  e86ea3feff           call     0x142cadf00
0000000142cc3b92  488b8db0040000       mov      rcx, qword ptr [rbp + 0x4b0]
0000000142cc3b99  4833cc               xor      rcx, rsp
0000000142cc3b9c  e89f01a0ff           call     0x1426c3d40
0000000142cc3ba1  4881c4f0050000       add      rsp, 0x5f0
0000000142cc3ba8  5d                   pop      rbp
0000000142cc3ba9  c3                   ret      
