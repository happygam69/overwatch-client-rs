; 0x142cf7e50..0x142cf81c3 linear .pdata disassembly
0000000142cf7e50  4057                 push     rdi
0000000142cf7e52  4155                 push     r13
0000000142cf7e54  b868110000           mov      eax, 0x1168
0000000142cf7e59  e882be9cff           call     0x1426c3ce0
0000000142cf7e5e  482be0               sub      rsp, rax
0000000142cf7e61  488b05d8e0dc00       mov      rax, qword ptr [rip + 0xdce0d8]
0000000142cf7e68  4833c4               xor      rax, rsp
0000000142cf7e6b  4889842430110000     mov      qword ptr [rsp + 0x1130], rax
0000000142cf7e73  488b01               mov      rax, qword ptr [rcx]
0000000142cf7e76  4c8be9               mov      r13, rcx
0000000142cf7e79  488bb860010000       mov      rdi, qword ptr [rax + 0x160]
0000000142cf7e80  4885ff               test     rdi, rdi
0000000142cf7e83  0f841f030000         je       0x142cf81a8
0000000142cf7e89  0fb64f0c             movzx    ecx, byte ptr [rdi + 0xc]
0000000142cf7e8d  4533d2               xor      r10d, r10d
0000000142cf7e90  884c2420             mov      byte ptr [rsp + 0x20], cl
0000000142cf7e94  0fb64f0d             movzx    ecx, byte ptr [rdi + 0xd]
0000000142cf7e98  884c2421             mov      byte ptr [rsp + 0x21], cl
0000000142cf7e9c  0fb64f0e             movzx    ecx, byte ptr [rdi + 0xe]
0000000142cf7ea0  884c2422             mov      byte ptr [rsp + 0x22], cl
0000000142cf7ea4  0fb78894010000       movzx    ecx, word ptr [rax + 0x194]
0000000142cf7eab  49634540             movsxd   rax, dword ptr [r13 + 0x40]
0000000142cf7eaf  0f29b42440110000     movaps   xmmword ptr [rsp + 0x1140], xmm6
0000000142cf7eb7  f30f107708           movss    xmm6, dword ptr [rdi + 8]
0000000142cf7ebc  66894c2424           mov      word ptr [rsp + 0x24], cx
0000000142cf7ec1  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cf7ec6  4885c0               test     rax, rax
0000000142cf7ec9  0f8ed1020000         jle      0x142cf81a0
0000000142cf7ecf  0f282d2acb2800       movaps   xmm5, xmmword ptr [rip + 0x28cb2a]
0000000142cf7ed6  48899c2488110000     mov      qword ptr [rsp + 0x1188], rbx
0000000142cf7ede  4889ac2490110000     mov      qword ptr [rsp + 0x1190], rbp
0000000142cf7ee6  4889b42498110000     mov      qword ptr [rsp + 0x1198], rsi
0000000142cf7eee  33f6                 xor      esi, esi
0000000142cf7ef0  4c89a42460110000     mov      qword ptr [rsp + 0x1160], r12
0000000142cf7ef8  33db                 xor      ebx, ebx
0000000142cf7efa  4c89b42458110000     mov      qword ptr [rsp + 0x1158], r14
0000000142cf7f02  4c89bc2450110000     mov      qword ptr [rsp + 0x1150], r15
0000000142cf7f0a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf7f10  4d8b4d20             mov      r9, qword ptr [r13 + 0x20]
0000000142cf7f14  498b5500             mov      rdx, qword ptr [r13]
0000000142cf7f18  4d63bc19d8010000     movsxd   r15, dword ptr [r9 + rbx + 0x1d8]
0000000142cf7f20  4c8b9ab8020000       mov      r11, qword ptr [rdx + 0x2b8]
0000000142cf7f27  488b9288020000       mov      rdx, qword ptr [rdx + 0x288]
0000000142cf7f2e  4d63a419dc010000     movsxd   r12, dword ptr [r9 + rbx + 0x1dc]
0000000142cf7f36  4b8d2c7f             lea      rbp, [r15 + r15*2]
0000000142cf7f3a  48c1e506             shl      rbp, 6
0000000142cf7f3e  4f8d3464             lea      r14, [r12 + r12*2]
0000000142cf7f42  49c1e606             shl      r14, 6
0000000142cf7f46  4963442b50           movsxd   rax, dword ptr [r11 + rbp + 0x50]
0000000142cf7f4b  4869c8c0010000       imul     rcx, rax, 0x1c0
0000000142cf7f52  4b63441e50           movsxd   rax, dword ptr [r14 + r11 + 0x50]
0000000142cf7f57  440fb68411ac010000   movzx    r8d, byte ptr [rcx + rdx + 0x1ac]
0000000142cf7f60  4869c8c0010000       imul     rcx, rax, 0x1c0
0000000142cf7f67  0fb68411ac010000     movzx    eax, byte ptr [rcx + rdx + 0x1ac]
0000000142cf7f6f  443ac0               cmp      r8b, al
0000000142cf7f72  410f4fc0             cmovg    eax, r8d
0000000142cf7f76  84c0                 test     al, al
0000000142cf7f78  7506                 jne      0x142cf7f80
0000000142cf7f7a  38442420             cmp      byte ptr [rsp + 0x20], al
0000000142cf7f7e  eb14                 jmp      0x142cf7f94
0000000142cf7f80  3c01                 cmp      al, 1
0000000142cf7f82  7507                 jne      0x142cf7f8b
0000000142cf7f84  807c242100           cmp      byte ptr [rsp + 0x21], 0
0000000142cf7f89  eb09                 jmp      0x142cf7f94
0000000142cf7f8b  3c02                 cmp      al, 2
0000000142cf7f8d  750b                 jne      0x142cf7f9a
0000000142cf7f8f  807c242200           cmp      byte ptr [rsp + 0x22], 0
0000000142cf7f94  0f84ad010000         je       0x142cf8147
0000000142cf7f9a  490fbf8c19ec010000   movsx    rcx, word ptr [r9 + rbx + 0x1ec]
0000000142cf7fa3  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf7fa8  410f108419c0000000   movups   xmm0, xmmword ptr [r9 + rbx + 0xc0]
0000000142cf7fb1  0f57e4               xorps    xmm4, xmm4
0000000142cf7fb4  440fb7442424         movzx    r8d, word ptr [rsp + 0x24]
0000000142cf7fba  4869c610010000       imul     rax, rsi, 0x110
0000000142cf7fc1  4803d0               add      rdx, rax
0000000142cf7fc4  0f1182c0000000       movups   xmmword ptr [rdx + 0xc0], xmm0
0000000142cf7fcb  410f108c19f0000000   movups   xmm1, xmmword ptr [r9 + rbx + 0xf0]
0000000142cf7fd4  0f118ad0000000       movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cf7fdb  498b8419d0010000     mov      rax, qword ptr [r9 + rbx + 0x1d0]
0000000142cf7fe3  0f1080d0000000       movups   xmm0, xmmword ptr [rax + 0xd0]
0000000142cf7fea  4489baf0000000       mov      dword ptr [rdx + 0xf0], r15d
0000000142cf7ff1  4c8bf9               mov      r15, rcx
0000000142cf7ff4  0f1182e0000000       movups   xmmword ptr [rdx + 0xe0], xmm0
0000000142cf7ffb  66898a00010000       mov      word ptr [rdx + 0x100], cx
0000000142cf8002  66448982f6000000     mov      word ptr [rdx + 0xf6], r8w
0000000142cf800a  410fb7842ba8000000   movzx    eax, word ptr [r11 + rbp + 0xa8]
0000000142cf8013  668982f4000000       mov      word ptr [rdx + 0xf4], ax
0000000142cf801a  66448982fe000000     mov      word ptr [rdx + 0xfe], r8w
0000000142cf8022  4489a2f8000000       mov      dword ptr [rdx + 0xf8], r12d
0000000142cf8029  430fb7841ea8000000   movzx    eax, word ptr [r14 + r11 + 0xa8]
0000000142cf8032  4533f6               xor      r14d, r14d
0000000142cf8035  668982fc000000       mov      word ptr [rdx + 0xfc], ax
0000000142cf803c  4885c9               test     rcx, rcx
0000000142cf803f  0f8ed4000000         jle      0x142cf8119
0000000142cf8045  498b6d30             mov      rbp, qword ptr [r13 + 0x30]
0000000142cf8049  4c8d4224             lea      r8, [rdx + 0x24]
0000000142cf804d  49c7c3dcffffff       mov      r11, 0xffffffffffffffdc
0000000142cf8054  0f57c0               xorps    xmm0, xmm0
0000000142cf8057  4c2bda               sub      r11, rdx
0000000142cf805a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf8060  49638419e8010000     movsxd   rax, dword ptr [r9 + rbx + 0x1e8]
0000000142cf8068  4d8d4030             lea      r8, [r8 + 0x30]
0000000142cf806c  498b9419d0010000     mov      rdx, qword ptr [r9 + rbx + 0x1d0]
0000000142cf8074  4903c6               add      rax, r14
0000000142cf8077  4903d3               add      rdx, r11
0000000142cf807a  488d0c40             lea      rcx, [rax + rax*2]
0000000142cf807e  48c1e105             shl      rcx, 5
0000000142cf8082  f30f105c2954         movss    xmm3, dword ptr [rcx + rbp + 0x54]
0000000142cf8088  0f28e3               movaps   xmm4, xmm3
0000000142cf808b  f30f5de0             minss    xmm4, xmm0
0000000142cf808f  420f104402d0         movups   xmm0, xmmword ptr [rdx + r8 - 0x30]
0000000142cf8095  410f1140ac           movups   xmmword ptr [r8 - 0x54], xmm0
0000000142cf809a  0f28c5               movaps   xmm0, xmm5
0000000142cf809d  f30f104c294c         movss    xmm1, dword ptr [rcx + rbp + 0x4c]
0000000142cf80a3  f3410f1148c4         movss    dword ptr [r8 - 0x3c], xmm1
0000000142cf80a9  0f10542950           movups   xmm2, xmmword ptr [rcx + rbp + 0x50]
0000000142cf80ae  f3410f1158bc         movss    dword ptr [r8 - 0x44], xmm3
0000000142cf80b4  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf80b8  0fc2c201             cmpltps  xmm0, xmm2
0000000142cf80bc  0f50c0               movmskps eax, xmm0
0000000142cf80bf  83f80f               cmp      eax, 0xf
0000000142cf80c2  0f94c0               sete     al
0000000142cf80c5  418840d0             mov      byte ptr [r8 - 0x30], al
0000000142cf80c9  f30f10442958         movss    xmm0, dword ptr [rcx + rbp + 0x58]
0000000142cf80cf  f3410f1140c0         movss    dword ptr [r8 - 0x40], xmm0
0000000142cf80d5  0f28c4               movaps   xmm0, xmm4
0000000142cf80d8  428b4402e4           mov      eax, dword ptr [rdx + r8 - 0x1c]
0000000142cf80dd  418940c8             mov      dword ptr [r8 - 0x38], eax
0000000142cf80e1  420fb74402f0         movzx    eax, word ptr [rdx + r8 - 0x10]
0000000142cf80e7  66418940cc           mov      word ptr [r8 - 0x34], ax
0000000142cf80ec  498b8419d0010000     mov      rax, qword ptr [r9 + rbx + 0x1d0]
0000000142cf80f4  0fb788f4000000       movzx    ecx, word ptr [rax + 0xf4]
0000000142cf80fb  66418948ce           mov      word ptr [r8 - 0x32], cx
0000000142cf8100  42807c02e201         cmp      byte ptr [rdx + r8 - 0x1e], 1
0000000142cf8106  0f94c0               sete     al
0000000142cf8109  49ffc6               inc      r14
0000000142cf810c  418840d1             mov      byte ptr [r8 - 0x2f], al
0000000142cf8110  4d3bf7               cmp      r14, r15
0000000142cf8113  0f8c47ffffff         jl       0x142cf8060
0000000142cf8119  0f2fe6               comiss   xmm4, xmm6
0000000142cf811c  7729                 ja       0x142cf8147
0000000142cf811e  41ffc2               inc      r10d
0000000142cf8121  48ffc6               inc      rsi
0000000142cf8124  4183fa10             cmp      r10d, 0x10
0000000142cf8128  751d                 jne      0x142cf8147
0000000142cf812a  488b07               mov      rax, qword ptr [rdi]
0000000142cf812d  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf8132  458bc2               mov      r8d, r10d
0000000142cf8135  488bcf               mov      rcx, rdi
0000000142cf8138  ff5008               call     qword ptr [rax + 8]
0000000142cf813b  0f282dbec82800       movaps   xmm5, xmmword ptr [rip + 0x28c8be]
0000000142cf8142  4533d2               xor      r10d, r10d
0000000142cf8145  33f6                 xor      esi, esi
0000000142cf8147  4881c3f0010000       add      rbx, 0x1f0
0000000142cf814e  48836c242801         sub      qword ptr [rsp + 0x28], 1
0000000142cf8154  0f85b6fdffff         jne      0x142cf7f10
0000000142cf815a  4c8bbc2450110000     mov      r15, qword ptr [rsp + 0x1150]
0000000142cf8162  4c8bb42458110000     mov      r14, qword ptr [rsp + 0x1158]
0000000142cf816a  4c8ba42460110000     mov      r12, qword ptr [rsp + 0x1160]
0000000142cf8172  488bb42498110000     mov      rsi, qword ptr [rsp + 0x1198]
0000000142cf817a  488bac2490110000     mov      rbp, qword ptr [rsp + 0x1190]
0000000142cf8182  488b9c2488110000     mov      rbx, qword ptr [rsp + 0x1188]
0000000142cf818a  4585d2               test     r10d, r10d
0000000142cf818d  7e11                 jle      0x142cf81a0
0000000142cf818f  488b07               mov      rax, qword ptr [rdi]
0000000142cf8192  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf8197  458bc2               mov      r8d, r10d
0000000142cf819a  488bcf               mov      rcx, rdi
0000000142cf819d  ff5008               call     qword ptr [rax + 8]
0000000142cf81a0  0f28b42440110000     movaps   xmm6, xmmword ptr [rsp + 0x1140]
0000000142cf81a8  488b8c2430110000     mov      rcx, qword ptr [rsp + 0x1130]
0000000142cf81b0  4833cc               xor      rcx, rsp
0000000142cf81b3  e888bb9cff           call     0x1426c3d40
0000000142cf81b8  4881c468110000       add      rsp, 0x1168
0000000142cf81bf  415d                 pop      r13
0000000142cf81c1  5f                   pop      rdi
0000000142cf81c2  c3                   ret      
