; 0x140cb3b10..0x140cb3ced linear .pdata disassembly
0000000140cb3b10  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb3b15  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cb3b1a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000140cb3b1f  448b99e4000000       mov      r11d, dword ptr [rcx + 0xe4]
0000000140cb3b26  4c8bd2               mov      r10, rdx
0000000140cb3b29  8b9168090000         mov      edx, dword ptr [rcx + 0x968]
0000000140cb3b2f  32db                 xor      bl, bl
0000000140cb3b31  4533c9               xor      r9d, r9d
0000000140cb3b34  418bf0               mov      esi, r8d
0000000140cb3b37  488bf9               mov      rdi, rcx
0000000140cb3b3a  85d2                 test     edx, edx
0000000140cb3b3c  0f8e98010000         jle      0x140cb3cda
0000000140cb3b42  4c8b8160090000       mov      r8, qword ptr [rcx + 0x960]
0000000140cb3b49  0f1f8000000000       nop      dword ptr [rax]
0000000140cb3b50  4963c9               movsxd   rcx, r9d
0000000140cb3b53  48c1e106             shl      rcx, 6
0000000140cb3b57  4903c8               add      rcx, r8
0000000140cb3b5a  443b591c             cmp      r11d, dword ptr [rcx + 0x1c]
0000000140cb3b5e  7206                 jb       0x140cb3b66
0000000140cb3b60  443b5920             cmp      r11d, dword ptr [rcx + 0x20]
0000000140cb3b64  721b                 jb       0x140cb3b81
0000000140cb3b66  41ffc1               inc      r9d
0000000140cb3b69  443bca               cmp      r9d, edx
0000000140cb3b6c  7ce2                 jl       0x140cb3b50
0000000140cb3b6e  0fb6c3               movzx    eax, bl
0000000140cb3b71  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cb3b76  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000140cb3b7b  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000140cb3b80  c3                   ret      
0000000140cb3b81  4885c9               test     rcx, rcx
0000000140cb3b84  0f8450010000         je       0x140cb3cda
0000000140cb3b8a  660f1f440000         nop      word ptr [rax + rax]
0000000140cb3b90  397128               cmp      dword ptr [rcx + 0x28], esi
0000000140cb3b93  0f85f2000000         jne      0x140cb3c8b
0000000140cb3b99  8b512c               mov      edx, dword ptr [rcx + 0x2c]
0000000140cb3b9c  f3410f106a04         movss    xmm5, dword ptr [r10 + 4]
0000000140cb3ba2  85d2                 test     edx, edx
0000000140cb3ba4  0f84c8000000         je       0x140cb3c72
0000000140cb3baa  83ea01               sub      edx, 1
0000000140cb3bad  0f84b5000000         je       0x140cb3c68
0000000140cb3bb3  83ea01               sub      edx, 1
0000000140cb3bb6  0f84a6000000         je       0x140cb3c62
0000000140cb3bbc  83ea01               sub      edx, 1
0000000140cb3bbf  7455                 je       0x140cb3c16
0000000140cb3bc1  83fa01               cmp      edx, 1
0000000140cb3bc4  0f85b4000000         jne      0x140cb3c7e
0000000140cb3bca  0f106130             movups   xmm4, xmmword ptr [rcx + 0x30]
0000000140cb3bce  410f100a             movups   xmm1, xmmword ptr [r10]
0000000140cb3bd2  0f28dc               movaps   xmm3, xmm4
0000000140cb3bd5  0f59c9               mulps    xmm1, xmm1
0000000140cb3bd8  0f59dc               mulps    xmm3, xmm4
0000000140cb3bdb  0f28d1               movaps   xmm2, xmm1
0000000140cb3bde  0f28c1               movaps   xmm0, xmm1
0000000140cb3be1  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb3be5  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb3be9  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb3bed  0f58d0               addps    xmm2, xmm0
0000000140cb3bf0  0f28c3               movaps   xmm0, xmm3
0000000140cb3bf3  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb3bf7  0f58d1               addps    xmm2, xmm1
0000000140cb3bfa  0f28cb               movaps   xmm1, xmm3
0000000140cb3bfd  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb3c01  0f58c8               addps    xmm1, xmm0
0000000140cb3c04  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb3c08  0f58cb               addps    xmm1, xmm3
0000000140cb3c0b  0f2fd1               comiss   xmm2, xmm1
0000000140cb3c0e  736e                 jae      0x140cb3c7e
0000000140cb3c10  410f1122             movups   xmmword ptr [r10], xmm4
0000000140cb3c14  eb68                 jmp      0x140cb3c7e
0000000140cb3c16  0f106130             movups   xmm4, xmmword ptr [rcx + 0x30]
0000000140cb3c1a  410f100a             movups   xmm1, xmmword ptr [r10]
0000000140cb3c1e  0f28dc               movaps   xmm3, xmm4
0000000140cb3c21  0f59c9               mulps    xmm1, xmm1
0000000140cb3c24  0f59dc               mulps    xmm3, xmm4
0000000140cb3c27  0f28d1               movaps   xmm2, xmm1
0000000140cb3c2a  0f28c1               movaps   xmm0, xmm1
0000000140cb3c2d  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb3c31  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb3c35  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb3c39  0f58d0               addps    xmm2, xmm0
0000000140cb3c3c  0f28c3               movaps   xmm0, xmm3
0000000140cb3c3f  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb3c43  0f58d1               addps    xmm2, xmm1
0000000140cb3c46  0f28cb               movaps   xmm1, xmm3
0000000140cb3c49  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb3c4d  0f58c8               addps    xmm1, xmm0
0000000140cb3c50  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb3c54  0f58cb               addps    xmm1, xmm3
0000000140cb3c57  0f2fd1               comiss   xmm2, xmm1
0000000140cb3c5a  7622                 jbe      0x140cb3c7e
0000000140cb3c5c  410f1122             movups   xmmword ptr [r10], xmm4
0000000140cb3c60  eb1c                 jmp      0x140cb3c7e
0000000140cb3c62  0f104130             movups   xmm0, xmmword ptr [rcx + 0x30]
0000000140cb3c66  eb12                 jmp      0x140cb3c7a
0000000140cb3c68  410f1002             movups   xmm0, xmmword ptr [r10]
0000000140cb3c6c  0f594130             mulps    xmm0, xmmword ptr [rcx + 0x30]
0000000140cb3c70  eb08                 jmp      0x140cb3c7a
0000000140cb3c72  410f1002             movups   xmm0, xmmword ptr [r10]
0000000140cb3c76  0f584130             addps    xmm0, xmmword ptr [rcx + 0x30]
0000000140cb3c7a  410f1102             movups   xmmword ptr [r10], xmm0
0000000140cb3c7e  83fe01               cmp      esi, 1
0000000140cb3c81  7506                 jne      0x140cb3c89
0000000140cb3c83  f3410f116a04         movss    dword ptr [r10 + 4], xmm5
0000000140cb3c89  b301                 mov      bl, 1
0000000140cb3c8b  8b9768090000         mov      edx, dword ptr [rdi + 0x968]
0000000140cb3c91  41ffc1               inc      r9d
0000000140cb3c94  443bca               cmp      r9d, edx
0000000140cb3c97  7d41                 jge      0x140cb3cda
0000000140cb3c99  4c8b8760090000       mov      r8, qword ptr [rdi + 0x960]
0000000140cb3ca0  4963c9               movsxd   rcx, r9d
0000000140cb3ca3  48c1e106             shl      rcx, 6
0000000140cb3ca7  4903c8               add      rcx, r8
0000000140cb3caa  443b591c             cmp      r11d, dword ptr [rcx + 0x1c]
0000000140cb3cae  7206                 jb       0x140cb3cb6
0000000140cb3cb0  443b5920             cmp      r11d, dword ptr [rcx + 0x20]
0000000140cb3cb4  721b                 jb       0x140cb3cd1
0000000140cb3cb6  41ffc1               inc      r9d
0000000140cb3cb9  443bca               cmp      r9d, edx
0000000140cb3cbc  7ce2                 jl       0x140cb3ca0
0000000140cb3cbe  0fb6c3               movzx    eax, bl
0000000140cb3cc1  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cb3cc6  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000140cb3ccb  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000140cb3cd0  c3                   ret      
0000000140cb3cd1  4885c9               test     rcx, rcx
0000000140cb3cd4  0f85b6feffff         jne      0x140cb3b90
0000000140cb3cda  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000140cb3cdf  0fb6c3               movzx    eax, bl
0000000140cb3ce2  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cb3ce7  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000140cb3cec  c3                   ret      
