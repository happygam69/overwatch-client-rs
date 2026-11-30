; 0x140cb3990..0x140cb3b10 linear .pdata disassembly
0000000140cb3990  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cb3995  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cb399a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140cb399f  57                   push     rdi
0000000140cb39a0  448b9978080000       mov      r11d, dword ptr [rcx + 0x878]
0000000140cb39a7  32db                 xor      bl, bl
0000000140cb39a9  448b91e4000000       mov      r10d, dword ptr [rcx + 0xe4]
0000000140cb39b0  4533c9               xor      r9d, r9d
0000000140cb39b3  418be8               mov      ebp, r8d
0000000140cb39b6  488bf2               mov      rsi, rdx
0000000140cb39b9  488bf9               mov      rdi, rcx
0000000140cb39bc  4585db               test     r11d, r11d
0000000140cb39bf  7e2d                 jle      0x140cb39ee
0000000140cb39c1  4c8b8170080000       mov      r8, qword ptr [rcx + 0x870]
0000000140cb39c8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cb39d0  4963c1               movsxd   rax, r9d
0000000140cb39d3  486bd038             imul     rdx, rax, 0x38
0000000140cb39d7  4903d0               add      rdx, r8
0000000140cb39da  443b521c             cmp      r10d, dword ptr [rdx + 0x1c]
0000000140cb39de  7206                 jb       0x140cb39e6
0000000140cb39e0  443b5220             cmp      r10d, dword ptr [rdx + 0x20]
0000000140cb39e4  721c                 jb       0x140cb3a02
0000000140cb39e6  41ffc1               inc      r9d
0000000140cb39e9  453bcb               cmp      r9d, r11d
0000000140cb39ec  7ce2                 jl       0x140cb39d0
0000000140cb39ee  0fb6c3               movzx    eax, bl
0000000140cb39f1  488b5c2418           mov      rbx, qword ptr [rsp + 0x18]
0000000140cb39f6  488b6c2420           mov      rbp, qword ptr [rsp + 0x20]
0000000140cb39fb  488b742428           mov      rsi, qword ptr [rsp + 0x28]
0000000140cb3a00  5f                   pop      rdi
0000000140cb3a01  c3                   ret      
0000000140cb3a02  4885d2               test     rdx, rdx
0000000140cb3a05  74e7                 je       0x140cb39ee
0000000140cb3a07  4c89742410           mov      qword ptr [rsp + 0x10], r14
0000000140cb3a0c  4c8d35edc534ff       lea      r14, [rip - 0xcb3a13]
0000000140cb3a13  396a28               cmp      dword ptr [rdx + 0x28], ebp
0000000140cb3a16  7574                 jne      0x140cb3a8c
0000000140cb3a18  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cb3a1c  f30f104a30           movss    xmm1, dword ptr [rdx + 0x30]
0000000140cb3a21  83f805               cmp      eax, 5
0000000140cb3a24  7764                 ja       0x140cb3a8a
0000000140cb3a26  418b8c86f83acb00     mov      ecx, dword ptr [r14 + rax*4 + 0xcb3af8]
0000000140cb3a2e  4903ce               add      rcx, r14
0000000140cb3a31  ffe1                 jmp      rcx
0000000140cb3a33  f30f580e             addss    xmm1, dword ptr [rsi]
0000000140cb3a37  f30f110e             movss    dword ptr [rsi], xmm1
0000000140cb3a3b  eb4d                 jmp      0x140cb3a8a
0000000140cb3a3d  f30f590e             mulss    xmm1, dword ptr [rsi]
0000000140cb3a41  f30f110e             movss    dword ptr [rsi], xmm1
0000000140cb3a45  eb43                 jmp      0x140cb3a8a
0000000140cb3a47  f30f1016             movss    xmm2, dword ptr [rsi]
0000000140cb3a4b  0f28c1               movaps   xmm0, xmm1
0000000140cb3a4e  f30f5dd1             minss    xmm2, xmm1
0000000140cb3a52  f30f1116             movss    dword ptr [rsi], xmm2
0000000140cb3a56  eb32                 jmp      0x140cb3a8a
0000000140cb3a58  f30f1016             movss    xmm2, dword ptr [rsi]
0000000140cb3a5c  0f28c1               movaps   xmm0, xmm1
0000000140cb3a5f  f30f5fd1             maxss    xmm2, xmm1
0000000140cb3a63  f30f1116             movss    dword ptr [rsi], xmm2
0000000140cb3a67  eb21                 jmp      0x140cb3a8a
0000000140cb3a69  0f28c1               movaps   xmm0, xmm1
0000000140cb3a6c  0f28d0               movaps   xmm2, xmm0
0000000140cb3a6f  0f28e0               movaps   xmm4, xmm0
0000000140cb3a72  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cb3a77  f30f1006             movss    xmm0, dword ptr [rsi]
0000000140cb3a7b  0f28c8               movaps   xmm1, xmm0
0000000140cb3a7e  f30f5dca             minss    xmm1, xmm2
0000000140cb3a82  f30f5fcc             maxss    xmm1, xmm4
0000000140cb3a86  f30f110e             movss    dword ptr [rsi], xmm1
0000000140cb3a8a  b301                 mov      bl, 1
0000000140cb3a8c  448b8778080000       mov      r8d, dword ptr [rdi + 0x878]
0000000140cb3a93  41ffc1               inc      r9d
0000000140cb3a96  453bc8               cmp      r9d, r8d
0000000140cb3a99  7d41                 jge      0x140cb3adc
0000000140cb3a9b  4c8b9f70080000       mov      r11, qword ptr [rdi + 0x870]
0000000140cb3aa2  0f1f4000             nop      dword ptr [rax]
0000000140cb3aa6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb3ab0  4963c1               movsxd   rax, r9d
0000000140cb3ab3  486bd038             imul     rdx, rax, 0x38
0000000140cb3ab7  4903d3               add      rdx, r11
0000000140cb3aba  443b521c             cmp      r10d, dword ptr [rdx + 0x1c]
0000000140cb3abe  7206                 jb       0x140cb3ac6
0000000140cb3ac0  443b5220             cmp      r10d, dword ptr [rdx + 0x20]
0000000140cb3ac4  720d                 jb       0x140cb3ad3
0000000140cb3ac6  41ffc1               inc      r9d
0000000140cb3ac9  453bc8               cmp      r9d, r8d
0000000140cb3acc  7ce2                 jl       0x140cb3ab0
0000000140cb3ace  0fb6c3               movzx    eax, bl
0000000140cb3ad1  eb0c                 jmp      0x140cb3adf
0000000140cb3ad3  4885d2               test     rdx, rdx
0000000140cb3ad6  0f8537ffffff         jne      0x140cb3a13
0000000140cb3adc  0fb6c3               movzx    eax, bl
0000000140cb3adf  4c8b742410           mov      r14, qword ptr [rsp + 0x10]
0000000140cb3ae4  488b5c2418           mov      rbx, qword ptr [rsp + 0x18]
0000000140cb3ae9  488b6c2420           mov      rbp, qword ptr [rsp + 0x20]
0000000140cb3aee  488b742428           mov      rsi, qword ptr [rsp + 0x28]
0000000140cb3af3  5f                   pop      rdi
0000000140cb3af4  c3                   ret      
0000000140cb3af5  0f1f00               nop      dword ptr [rax]
0000000140cb3af8  333a                 xor      edi, dword ptr [rdx]
0000000140cb3afa  cb                   retf     
0000000140cb3afb  003d3acb0037         add      byte ptr [rip + 0x3700cb3a], bh
0000000140cb3b01  3acb                 cmp      cl, bl
0000000140cb3b03  00473a               add      byte ptr [rdi + 0x3a], al
0000000140cb3b06  cb                   retf     
0000000140cb3b07  00583a               add      byte ptr [rax + 0x3a], bl
0000000140cb3b0a  cb                   retf     
0000000140cb3b0b  00693a               add      byte ptr [rcx + 0x3a], ch
0000000140cb3b0e  cb                   retf     
0000000140cb3b0f  00                   .byte    0x00
