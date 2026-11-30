; 0x142cf99b0..0x142cf9ebc linear .pdata disassembly
0000000142cf99b0  4055                 push     rbp
0000000142cf99b2  53                   push     rbx
0000000142cf99b3  488dac24a8eeffff     lea      rbp, [rsp - 0x1158]
0000000142cf99bb  b858120000           mov      eax, 0x1258
0000000142cf99c0  e81ba39cff           call     0x1426c3ce0
0000000142cf99c5  482be0               sub      rsp, rax
0000000142cf99c8  488b0571c5dc00       mov      rax, qword ptr [rip + 0xdcc571]
0000000142cf99cf  4833c4               xor      rax, rsp
0000000142cf99d2  48898510110000       mov      qword ptr [rbp + 0x1110], rax
0000000142cf99d9  488b9d90110000       mov      rbx, qword ptr [rbp + 0x1190]
0000000142cf99e0  4889b42450120000     mov      qword ptr [rsp + 0x1250], rsi
0000000142cf99e8  488bf1               mov      rsi, rcx
0000000142cf99eb  4889bc2448120000     mov      qword ptr [rsp + 0x1248], rdi
0000000142cf99f3  488d8d00010000       lea      rcx, [rbp + 0x100]
0000000142cf99fa  4c89a42440120000     mov      qword ptr [rsp + 0x1240], r12
0000000142cf9a02  4d8be0               mov      r12, r8
0000000142cf9a05  4c89ac2438120000     mov      qword ptr [rsp + 0x1238], r13
0000000142cf9a0d  4c8bea               mov      r13, rdx
0000000142cf9a10  410fb65120           movzx    edx, byte ptr [r9 + 0x20]
0000000142cf9a15  4c89b42430120000     mov      qword ptr [rsp + 0x1230], r14
0000000142cf9a1d  4533f6               xor      r14d, r14d
0000000142cf9a20  418bc6               mov      eax, r14d
0000000142cf9a23  4c89442450           mov      qword ptr [rsp + 0x50], r8
0000000142cf9a28  418bfe               mov      edi, r14d
0000000142cf9a2b  4c8b85a8110000       mov      r8, qword ptr [rbp + 0x11a8]
0000000142cf9a32  89850c110000         mov      dword ptr [rbp + 0x110c], eax
0000000142cf9a38  48895c2448           mov      qword ptr [rsp + 0x48], rbx
0000000142cf9a3d  4c89442460           mov      qword ptr [rsp + 0x60], r8
0000000142cf9a42  88542440             mov      byte ptr [rsp + 0x40], dl
0000000142cf9a46  48898d00110000       mov      qword ptr [rbp + 0x1100], rcx
0000000142cf9a4d  c7850811000010000000 mov      dword ptr [rbp + 0x1108], 0x10
0000000142cf9a57  44397630             cmp      dword ptr [rsi + 0x30], r14d
0000000142cf9a5b  0f8ec3020000         jle      0x142cf9d24
0000000142cf9a61  49634124             movsxd   rax, dword ptr [r9 + 0x24]
0000000142cf9a65  41b9ffff0000         mov      r9d, 0xffff
0000000142cf9a6b  440fb7a598110000     movzx    r12d, word ptr [rbp + 0x1198]
0000000142cf9a73  4c89bc2428120000     mov      qword ptr [rsp + 0x1228], r15
0000000142cf9a7b  4c8d3c80             lea      r15, [rax + rax*4]
0000000142cf9a7f  49c1e704             shl      r15, 4
0000000142cf9a83  0f1f4000             nop      dword ptr [rax]
0000000142cf9a87  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf9a90  0f280569af2800       movaps   xmm0, xmmword ptr [rip + 0x28af69]
0000000142cf9a97  488b4638             mov      rax, qword ptr [rsi + 0x38]
0000000142cf9a9b  458b0406             mov      r8d, dword ptr [r14 + rax]
0000000142cf9a9f  33c0                 xor      eax, eax
0000000142cf9aa1  80fa03               cmp      dl, 3
0000000142cf9aa4  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cf9aa9  488d542470           lea      rdx, [rsp + 0x70]
0000000142cf9aae  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cf9ab2  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cf9ab6  c745ecffffffff       mov      dword ptr [rbp - 0x14], 0xffffffff
0000000142cf9abd  48c745d0ffffffff     mov      qword ptr [rbp - 0x30], 0xffffffffffffffff
0000000142cf9ac5  48c745d8ffffffff     mov      qword ptr [rbp - 0x28], 0xffffffffffffffff
0000000142cf9acd  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cf9ad1  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cf9ad5  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cf9ad9  48c745e0ffffffff     mov      qword ptr [rbp - 0x20], 0xffffffffffffffff
0000000142cf9ae1  66c745e80000         mov      word ptr [rbp - 0x18], 0
0000000142cf9ae7  c645ea00             mov      byte ptr [rbp - 0x16], 0
0000000142cf9aeb  8945f0               mov      dword ptr [rbp - 0x10], eax
0000000142cf9aee  6644894df4           mov      word ptr [rbp - 0xc], r9w
0000000142cf9af3  7511                 jne      0x142cf9b06
0000000142cf9af5  498b8d18030000       mov      rcx, qword ptr [r13 + 0x318]
0000000142cf9afc  4903cf               add      rcx, r15
0000000142cf9aff  e8dc4cfbff           call     0x142cae7e0
0000000142cf9b04  eb0f                 jmp      0x142cf9b15
0000000142cf9b06  498b8d30030000       mov      rcx, qword ptr [r13 + 0x330]
0000000142cf9b0d  4903cf               add      rcx, r15
0000000142cf9b10  e80b5dfdff           call     0x142ccf820
0000000142cf9b15  0f2805e4ae2800       movaps   xmm0, xmmword ptr [rip + 0x28aee4]
0000000142cf9b1c  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cf9b21  488b5638             mov      rdx, qword ptr [rsi + 0x38]
0000000142cf9b25  33c0                 xor      eax, eax
0000000142cf9b27  4883c204             add      rdx, 4
0000000142cf9b2b  4863cf               movsxd   rcx, edi
0000000142cf9b2e  48c1e105             shl      rcx, 5
0000000142cf9b32  4c8bcb               mov      r9, rbx
0000000142cf9b35  4803d1               add      rdx, rcx
0000000142cf9b38  0f2985d0000000       movaps   xmmword ptr [rbp + 0xd0], xmm0
0000000142cf9b3f  488d4d00             lea      rcx, [rbp]
0000000142cf9b43  0f2985e0000000       movaps   xmmword ptr [rbp + 0xe0], xmm0
0000000142cf9b4a  48c785f000000000000000 mov      qword ptr [rbp + 0xf0], 0
0000000142cf9b55  89451c               mov      dword ptr [rbp + 0x1c], eax
0000000142cf9b58  48894510             mov      qword ptr [rbp + 0x10], rax
0000000142cf9b5c  c7452000000100       mov      dword ptr [rbp + 0x20], 0x10000
0000000142cf9b63  89454c               mov      dword ptr [rbp + 0x4c], eax
0000000142cf9b66  48894540             mov      qword ptr [rbp + 0x40], rax
0000000142cf9b6a  c7455000000100       mov      dword ptr [rbp + 0x50], 0x10000
0000000142cf9b71  89457c               mov      dword ptr [rbp + 0x7c], eax
0000000142cf9b74  48894570             mov      qword ptr [rbp + 0x70], rax
0000000142cf9b78  c7858000000000000100 mov      dword ptr [rbp + 0x80], 0x10000
0000000142cf9b82  8985ac000000         mov      dword ptr [rbp + 0xac], eax
0000000142cf9b88  488985a0000000       mov      qword ptr [rbp + 0xa0], rax
0000000142cf9b8f  c785b000000000000100 mov      dword ptr [rbp + 0xb0], 0x10000
0000000142cf9b99  e8424e0200           call     0x142d1e9e0
0000000142cf9b9e  0fb785f6000000       movzx    eax, word ptr [rbp + 0xf6]
0000000142cf9ba5  6685c0               test     ax, ax
0000000142cf9ba8  0f8e3a010000         jle      0x142cf9ce8
0000000142cf9bae  33c9                 xor      ecx, ecx
0000000142cf9bb0  664489a5f4000000     mov      word ptr [rbp + 0xf4], r12w
0000000142cf9bb8  8bd1                 mov      edx, ecx
0000000142cf9bba  663bc8               cmp      cx, ax
0000000142cf9bbd  7d26                 jge      0x142cf9be5
0000000142cf9bbf  440fb745f0           movzx    r8d, word ptr [rbp - 0x10]
0000000142cf9bc4  488d4d20             lea      rcx, [rbp + 0x20]
0000000142cf9bc8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf9bd0  66448901             mov      word ptr [rcx], r8w
0000000142cf9bd4  488d4930             lea      rcx, [rcx + 0x30]
0000000142cf9bd8  0fbf85f6000000       movsx    eax, word ptr [rbp + 0xf6]
0000000142cf9bdf  ffc2                 inc      edx
0000000142cf9be1  3bd0                 cmp      edx, eax
0000000142cf9be3  7ceb                 jl       0x142cf9bd0
0000000142cf9be5  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cf9beb  8b8d08110000         mov      ecx, dword ptr [rbp + 0x1108]
0000000142cf9bf1  3bc1                 cmp      eax, ecx
0000000142cf9bf3  756b                 jne      0x142cf9c60
0000000142cf9bf5  03c9                 add      ecx, ecx
0000000142cf9bf7  488d05020e2800       lea      rax, [rip + 0x280e02]
0000000142cf9bfe  898d08110000         mov      dword ptr [rbp + 0x1108], ecx
0000000142cf9c04  4533c9               xor      r9d, r9d
0000000142cf9c07  c1e108               shl      ecx, 8
0000000142cf9c0a  4c8bc0               mov      r8, rax
0000000142cf9c0d  ba10000000           mov      edx, 0x10
0000000142cf9c12  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf9c17  e8c442fbff           call     0x142cadee0
0000000142cf9c1c  4c63850c110000       movsxd   r8, dword ptr [rbp + 0x110c]
0000000142cf9c23  488bc8               mov      rcx, rax
0000000142cf9c26  488b9500110000       mov      rdx, qword ptr [rbp + 0x1100]
0000000142cf9c2d  488bd8               mov      rbx, rax
0000000142cf9c30  49c1e008             shl      r8, 8
0000000142cf9c34  e877462000           call     0x142efe2b0
0000000142cf9c39  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cf9c40  488d8500010000       lea      rax, [rbp + 0x100]
0000000142cf9c47  483bc8               cmp      rcx, rax
0000000142cf9c4a  7405                 je       0x142cf9c51
0000000142cf9c4c  e8af42fbff           call     0x142cadf00
0000000142cf9c51  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cf9c57  48899d00110000       mov      qword ptr [rbp + 0x1100], rbx
0000000142cf9c5e  eb07                 jmp      0x142cf9c67
0000000142cf9c60  488b9d00110000       mov      rbx, qword ptr [rbp + 0x1100]
0000000142cf9c67  4863c8               movsxd   rcx, eax
0000000142cf9c6a  ba02000000           mov      edx, 2
0000000142cf9c6f  48c1e108             shl      rcx, 8
0000000142cf9c73  488d4500             lea      rax, [rbp]
0000000142cf9c77  4803cb               add      rcx, rbx
0000000142cf9c7a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf9c80  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cf9c87  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cf9c8a  488d8080000000       lea      rax, [rax + 0x80]
0000000142cf9c91  0f114180             movups   xmmword ptr [rcx - 0x80], xmm0
0000000142cf9c95  0f104890             movups   xmm1, xmmword ptr [rax - 0x70]
0000000142cf9c99  0f114990             movups   xmmword ptr [rcx - 0x70], xmm1
0000000142cf9c9d  0f1040a0             movups   xmm0, xmmword ptr [rax - 0x60]
0000000142cf9ca1  0f1141a0             movups   xmmword ptr [rcx - 0x60], xmm0
0000000142cf9ca5  0f1048b0             movups   xmm1, xmmword ptr [rax - 0x50]
0000000142cf9ca9  0f1149b0             movups   xmmword ptr [rcx - 0x50], xmm1
0000000142cf9cad  0f1040c0             movups   xmm0, xmmword ptr [rax - 0x40]
0000000142cf9cb1  0f1141c0             movups   xmmword ptr [rcx - 0x40], xmm0
0000000142cf9cb5  0f1048d0             movups   xmm1, xmmword ptr [rax - 0x30]
0000000142cf9cb9  0f1149d0             movups   xmmword ptr [rcx - 0x30], xmm1
0000000142cf9cbd  0f1040e0             movups   xmm0, xmmword ptr [rax - 0x20]
0000000142cf9cc1  0f1141e0             movups   xmmword ptr [rcx - 0x20], xmm0
0000000142cf9cc5  0f1048f0             movups   xmm1, xmmword ptr [rax - 0x10]
0000000142cf9cc9  0f1149f0             movups   xmmword ptr [rcx - 0x10], xmm1
0000000142cf9ccd  4883ea01             sub      rdx, 1
0000000142cf9cd1  75ad                 jne      0x142cf9c80
0000000142cf9cd3  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cf9cd9  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142cf9cde  ffc0                 inc      eax
0000000142cf9ce0  89850c110000         mov      dword ptr [rbp + 0x110c], eax
0000000142cf9ce6  eb06                 jmp      0x142cf9cee
0000000142cf9ce8  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cf9cee  0fb6542440           movzx    edx, byte ptr [rsp + 0x40]
0000000142cf9cf3  ffc7                 inc      edi
0000000142cf9cf5  4983c620             add      r14, 0x20
0000000142cf9cf9  41b9ffff0000         mov      r9d, 0xffff
0000000142cf9cff  3b7e30               cmp      edi, dword ptr [rsi + 0x30]
0000000142cf9d02  0f8c88fdffff         jl       0x142cf9a90
0000000142cf9d08  4c8bbc2428120000     mov      r15, qword ptr [rsp + 0x1228]
0000000142cf9d10  4533f6               xor      r14d, r14d
0000000142cf9d13  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cf9d1a  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000142cf9d1f  4c8b442460           mov      r8, qword ptr [rsp + 0x60]
0000000142cf9d24  488bbc2448120000     mov      rdi, qword ptr [rsp + 0x1248]
0000000142cf9d2c  85c0                 test     eax, eax
0000000142cf9d2e  7507                 jne      0x142cf9d37
0000000142cf9d30  32db                 xor      bl, bl
0000000142cf9d32  e938010000           jmp      0x142cf9e6f
0000000142cf9d37  488b9da0110000       mov      rbx, qword ptr [rbp + 0x11a0]
0000000142cf9d3e  488d542460           lea      rdx, [rsp + 0x60]
0000000142cf9d43  4c89442430           mov      qword ptr [rsp + 0x30], r8
0000000142cf9d48  4c8bc9               mov      r9, rcx
0000000142cf9d4b  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142cf9d50  4d8bc4               mov      r8, r12
0000000142cf9d53  498bd5               mov      rdx, r13
0000000142cf9d56  89442420             mov      dword ptr [rsp + 0x20], eax
0000000142cf9d5a  0f104310             movups   xmm0, xmmword ptr [rbx + 0x10]
0000000142cf9d5e  488bce               mov      rcx, rsi
0000000142cf9d61  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cf9d66  e8f50b0000           call     0x142cfa960
0000000142cf9d6b  41837c243800         cmp      dword ptr [r12 + 0x38], 0
0000000142cf9d71  418bce               mov      ecx, r14d
0000000142cf9d74  0f8eec000000         jle      0x142cf9e66
0000000142cf9d7a  4d8bc6               mov      r8, r14
0000000142cf9d7d  0f1f00               nop      dword ptr [rax]
0000000142cf9d80  0f105310             movups   xmm2, xmmword ptr [rbx + 0x10]
0000000142cf9d84  458bce               mov      r9d, r14d
0000000142cf9d87  498b542430           mov      rdx, qword ptr [r12 + 0x30]
0000000142cf9d8c  0f28da               movaps   xmm3, xmm2
0000000142cf9d8f  4903d0               add      rdx, r8
0000000142cf9d92  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cf9d96  0f28c3               movaps   xmm0, xmm3
0000000142cf9d99  0f10a2c0000000       movups   xmm4, xmmword ptr [rdx + 0xc0]
0000000142cf9da0  4c8d92f6000000       lea      r10, [rdx + 0xf6]
0000000142cf9da7  0f28cc               movaps   xmm1, xmm4
0000000142cf9daa  0f59c4               mulps    xmm0, xmm4
0000000142cf9dad  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cf9db1  0f59ca               mulps    xmm1, xmm2
0000000142cf9db4  0f5cc8               subps    xmm1, xmm0
0000000142cf9db7  0f28c2               movaps   xmm0, xmm2
0000000142cf9dba  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cf9dbe  0f59c4               mulps    xmm0, xmm4
0000000142cf9dc1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf9dc5  0f58c1               addps    xmm0, xmm1
0000000142cf9dc8  0f28c8               movaps   xmm1, xmm0
0000000142cf9dcb  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cf9dcf  0f59ca               mulps    xmm1, xmm2
0000000142cf9dd2  0f59c3               mulps    xmm0, xmm3
0000000142cf9dd5  0f5cc8               subps    xmm1, xmm0
0000000142cf9dd8  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf9ddc  0f58c9               addps    xmm1, xmm1
0000000142cf9ddf  0f58cc               addps    xmm1, xmm4
0000000142cf9de2  0f118ac0000000       movups   xmmword ptr [rdx + 0xc0], xmm1
0000000142cf9de9  66453b32             cmp      r14w, word ptr [r10]
0000000142cf9ded  7d63                 jge      0x142cf9e52
0000000142cf9def  90                   nop      
0000000142cf9df0  0f105310             movups   xmm2, xmmword ptr [rbx + 0x10]
0000000142cf9df4  41ffc1               inc      r9d
0000000142cf9df7  0f1022               movups   xmm4, xmmword ptr [rdx]
0000000142cf9dfa  0f28da               movaps   xmm3, xmm2
0000000142cf9dfd  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cf9e01  0f28cc               movaps   xmm1, xmm4
0000000142cf9e04  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cf9e08  0f28c3               movaps   xmm0, xmm3
0000000142cf9e0b  0f59ca               mulps    xmm1, xmm2
0000000142cf9e0e  0f59c4               mulps    xmm0, xmm4
0000000142cf9e11  0f5cc8               subps    xmm1, xmm0
0000000142cf9e14  0f28c2               movaps   xmm0, xmm2
0000000142cf9e17  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cf9e1b  0f59c4               mulps    xmm0, xmm4
0000000142cf9e1e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf9e22  0f58c1               addps    xmm0, xmm1
0000000142cf9e25  0f28c8               movaps   xmm1, xmm0
0000000142cf9e28  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cf9e2c  0f59ca               mulps    xmm1, xmm2
0000000142cf9e2f  0f59c3               mulps    xmm0, xmm3
0000000142cf9e32  0f5cc8               subps    xmm1, xmm0
0000000142cf9e35  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf9e39  0f58c9               addps    xmm1, xmm1
0000000142cf9e3c  0f58cc               addps    xmm1, xmm4
0000000142cf9e3f  0f580b               addps    xmm1, xmmword ptr [rbx]
0000000142cf9e42  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142cf9e45  4883c230             add      rdx, 0x30
0000000142cf9e49  410fbf02             movsx    eax, word ptr [r10]
0000000142cf9e4d  443bc8               cmp      r9d, eax
0000000142cf9e50  7c9e                 jl       0x142cf9df0
0000000142cf9e52  ffc1                 inc      ecx
0000000142cf9e54  4981c000010000       add      r8, 0x100
0000000142cf9e5b  413b4c2438           cmp      ecx, dword ptr [r12 + 0x38]
0000000142cf9e60  0f8c1affffff         jl       0x142cf9d80
0000000142cf9e66  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cf9e6d  b301                 mov      bl, 1
0000000142cf9e6f  4c8bb42430120000     mov      r14, qword ptr [rsp + 0x1230]
0000000142cf9e77  488d8500010000       lea      rax, [rbp + 0x100]
0000000142cf9e7e  4c8bac2438120000     mov      r13, qword ptr [rsp + 0x1238]
0000000142cf9e86  4c8ba42440120000     mov      r12, qword ptr [rsp + 0x1240]
0000000142cf9e8e  488bb42450120000     mov      rsi, qword ptr [rsp + 0x1250]
0000000142cf9e96  483bc8               cmp      rcx, rax
0000000142cf9e99  7405                 je       0x142cf9ea0
0000000142cf9e9b  e86040fbff           call     0x142cadf00
0000000142cf9ea0  0fb6c3               movzx    eax, bl
0000000142cf9ea3  488b8d10110000       mov      rcx, qword ptr [rbp + 0x1110]
0000000142cf9eaa  4833cc               xor      rcx, rsp
0000000142cf9ead  e88e9e9cff           call     0x1426c3d40
0000000142cf9eb2  4881c458120000       add      rsp, 0x1258
0000000142cf9eb9  5b                   pop      rbx
0000000142cf9eba  5d                   pop      rbp
0000000142cf9ebb  c3                   ret      
