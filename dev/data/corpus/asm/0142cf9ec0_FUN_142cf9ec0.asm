; 0x142cf9ec0..0x142cfa3ec linear .pdata disassembly
0000000142cf9ec0  4055                 push     rbp
0000000142cf9ec2  53                   push     rbx
0000000142cf9ec3  488dac24a8eeffff     lea      rbp, [rsp - 0x1158]
0000000142cf9ecb  b858120000           mov      eax, 0x1258
0000000142cf9ed0  e80b9e9cff           call     0x1426c3ce0
0000000142cf9ed5  482be0               sub      rsp, rax
0000000142cf9ed8  488b0561c0dc00       mov      rax, qword ptr [rip + 0xdcc061]
0000000142cf9edf  4833c4               xor      rax, rsp
0000000142cf9ee2  48898510110000       mov      qword ptr [rbp + 0x1110], rax
0000000142cf9ee9  488b85a0110000       mov      rax, qword ptr [rbp + 0x11a0]
0000000142cf9ef0  488b9d90110000       mov      rbx, qword ptr [rbp + 0x1190]
0000000142cf9ef7  4889b42450120000     mov      qword ptr [rsp + 0x1250], rsi
0000000142cf9eff  33f6                 xor      esi, esi
0000000142cf9f01  4889bc2448120000     mov      qword ptr [rsp + 0x1248], rdi
0000000142cf9f09  488bf9               mov      rdi, rcx
0000000142cf9f0c  4c89a42440120000     mov      qword ptr [rsp + 0x1240], r12
0000000142cf9f14  488d8d00010000       lea      rcx, [rbp + 0x100]
0000000142cf9f1b  4c89ac2438120000     mov      qword ptr [rsp + 0x1238], r13
0000000142cf9f23  4d8be0               mov      r12, r8
0000000142cf9f26  4c89442458           mov      qword ptr [rsp + 0x58], r8
0000000142cf9f2b  4c8bea               mov      r13, rdx
0000000142cf9f2e  4c8b85b0110000       mov      r8, qword ptr [rbp + 0x11b0]
0000000142cf9f35  410fb65120           movzx    edx, byte ptr [r9 + 0x20]
0000000142cf9f3a  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cf9f3f  8bc6                 mov      eax, esi
0000000142cf9f41  4c89b42430120000     mov      qword ptr [rsp + 0x1230], r14
0000000142cf9f49  448bf6               mov      r14d, esi
0000000142cf9f4c  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000142cf9f51  4c89442460           mov      qword ptr [rsp + 0x60], r8
0000000142cf9f56  88542440             mov      byte ptr [rsp + 0x40], dl
0000000142cf9f5a  48898d00110000       mov      qword ptr [rbp + 0x1100], rcx
0000000142cf9f61  c7850811000010000000 mov      dword ptr [rbp + 0x1108], 0x10
0000000142cf9f6b  89850c110000         mov      dword ptr [rbp + 0x110c], eax
0000000142cf9f71  397730               cmp      dword ptr [rdi + 0x30], esi
0000000142cf9f74  0f8edb020000         jle      0x142cfa255
0000000142cf9f7a  49634124             movsxd   rax, dword ptr [r9 + 0x24]
0000000142cf9f7e  41b9ffff0000         mov      r9d, 0xffff
0000000142cf9f84  440fb7a598110000     movzx    r12d, word ptr [rbp + 0x1198]
0000000142cf9f8c  4c89bc2428120000     mov      qword ptr [rsp + 0x1228], r15
0000000142cf9f94  4c8d3c80             lea      r15, [rax + rax*4]
0000000142cf9f98  49c1e704             shl      r15, 4
0000000142cf9f9c  0f1f4000             nop      dword ptr [rax]
0000000142cf9fa0  0f280559aa2800       movaps   xmm0, xmmword ptr [rip + 0x28aa59]
0000000142cf9fa7  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cf9fab  448b0406             mov      r8d, dword ptr [rsi + rax]
0000000142cf9faf  33c0                 xor      eax, eax
0000000142cf9fb1  80fa03               cmp      dl, 3
0000000142cf9fb4  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cf9fb9  488d542470           lea      rdx, [rsp + 0x70]
0000000142cf9fbe  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cf9fc2  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cf9fc6  c745ecffffffff       mov      dword ptr [rbp - 0x14], 0xffffffff
0000000142cf9fcd  48c745d0ffffffff     mov      qword ptr [rbp - 0x30], 0xffffffffffffffff
0000000142cf9fd5  48c745d8ffffffff     mov      qword ptr [rbp - 0x28], 0xffffffffffffffff
0000000142cf9fdd  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cf9fe1  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cf9fe5  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cf9fe9  48c745e0ffffffff     mov      qword ptr [rbp - 0x20], 0xffffffffffffffff
0000000142cf9ff1  66c745e80000         mov      word ptr [rbp - 0x18], 0
0000000142cf9ff7  c645ea00             mov      byte ptr [rbp - 0x16], 0
0000000142cf9ffb  8945f0               mov      dword ptr [rbp - 0x10], eax
0000000142cf9ffe  6644894df4           mov      word ptr [rbp - 0xc], r9w
0000000142cfa003  7511                 jne      0x142cfa016
0000000142cfa005  498b8d18030000       mov      rcx, qword ptr [r13 + 0x318]
0000000142cfa00c  4903cf               add      rcx, r15
0000000142cfa00f  e8cc47fbff           call     0x142cae7e0
0000000142cfa014  eb0f                 jmp      0x142cfa025
0000000142cfa016  498b8d30030000       mov      rcx, qword ptr [r13 + 0x330]
0000000142cfa01d  4903cf               add      rcx, r15
0000000142cfa020  e8fb57fdff           call     0x142ccf820
0000000142cfa025  80bdb811000000       cmp      byte ptr [rbp + 0x11b8], 0
0000000142cfa02c  7409                 je       0x142cfa037
0000000142cfa02e  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cfa032  c644301600           mov      byte ptr [rax + rsi + 0x16], 0
0000000142cfa037  0f2805c2a92800       movaps   xmm0, xmmword ptr [rip + 0x28a9c2]
0000000142cfa03e  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cfa043  488b5738             mov      rdx, qword ptr [rdi + 0x38]
0000000142cfa047  33c0                 xor      eax, eax
0000000142cfa049  4883c210             add      rdx, 0x10
0000000142cfa04d  89451c               mov      dword ptr [rbp + 0x1c], eax
0000000142cfa050  48894510             mov      qword ptr [rbp + 0x10], rax
0000000142cfa054  4c8bcb               mov      r9, rbx
0000000142cfa057  89454c               mov      dword ptr [rbp + 0x4c], eax
0000000142cfa05a  48894540             mov      qword ptr [rbp + 0x40], rax
0000000142cfa05e  89457c               mov      dword ptr [rbp + 0x7c], eax
0000000142cfa061  48894570             mov      qword ptr [rbp + 0x70], rax
0000000142cfa065  8985ac000000         mov      dword ptr [rbp + 0xac], eax
0000000142cfa06b  488985a0000000       mov      qword ptr [rbp + 0xa0], rax
0000000142cfa072  488b442448           mov      rax, qword ptr [rsp + 0x48]
0000000142cfa077  4963ce               movsxd   rcx, r14d
0000000142cfa07a  48c1e105             shl      rcx, 5
0000000142cfa07e  4803d1               add      rdx, rcx
0000000142cfa081  0f2985d0000000       movaps   xmmword ptr [rbp + 0xd0], xmm0
0000000142cfa088  488d4d00             lea      rcx, [rbp]
0000000142cfa08c  0f2985e0000000       movaps   xmmword ptr [rbp + 0xe0], xmm0
0000000142cfa093  48c785f000000000000000 mov      qword ptr [rbp + 0xf0], 0
0000000142cfa09e  c7452000000100       mov      dword ptr [rbp + 0x20], 0x10000
0000000142cfa0a5  c7455000000100       mov      dword ptr [rbp + 0x50], 0x10000
0000000142cfa0ac  c7858000000000000100 mov      dword ptr [rbp + 0x80], 0x10000
0000000142cfa0b6  c785b000000000000100 mov      dword ptr [rbp + 0xb0], 0x10000
0000000142cfa0c0  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cfa0c5  e8f66e0200           call     0x142d20fc0
0000000142cfa0ca  0fb785f6000000       movzx    eax, word ptr [rbp + 0xf6]
0000000142cfa0d1  6685c0               test     ax, ax
0000000142cfa0d4  0f8e3e010000         jle      0x142cfa218
0000000142cfa0da  33c9                 xor      ecx, ecx
0000000142cfa0dc  664489a5f4000000     mov      word ptr [rbp + 0xf4], r12w
0000000142cfa0e4  8bd1                 mov      edx, ecx
0000000142cfa0e6  663bc8               cmp      cx, ax
0000000142cfa0e9  7d2a                 jge      0x142cfa115
0000000142cfa0eb  440fb745f0           movzx    r8d, word ptr [rbp - 0x10]
0000000142cfa0f0  488d4d20             lea      rcx, [rbp + 0x20]
0000000142cfa0f4  0f1f4000             nop      dword ptr [rax]
0000000142cfa0f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cfa100  66448901             mov      word ptr [rcx], r8w
0000000142cfa104  488d4930             lea      rcx, [rcx + 0x30]
0000000142cfa108  0fbf85f6000000       movsx    eax, word ptr [rbp + 0xf6]
0000000142cfa10f  ffc2                 inc      edx
0000000142cfa111  3bd0                 cmp      edx, eax
0000000142cfa113  7ceb                 jl       0x142cfa100
0000000142cfa115  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa11b  8b8d08110000         mov      ecx, dword ptr [rbp + 0x1108]
0000000142cfa121  3bc1                 cmp      eax, ecx
0000000142cfa123  756b                 jne      0x142cfa190
0000000142cfa125  03c9                 add      ecx, ecx
0000000142cfa127  488d05d2082800       lea      rax, [rip + 0x2808d2]
0000000142cfa12e  898d08110000         mov      dword ptr [rbp + 0x1108], ecx
0000000142cfa134  4533c9               xor      r9d, r9d
0000000142cfa137  c1e108               shl      ecx, 8
0000000142cfa13a  4c8bc0               mov      r8, rax
0000000142cfa13d  ba10000000           mov      edx, 0x10
0000000142cfa142  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cfa147  e8943dfbff           call     0x142cadee0
0000000142cfa14c  4c63850c110000       movsxd   r8, dword ptr [rbp + 0x110c]
0000000142cfa153  488bc8               mov      rcx, rax
0000000142cfa156  488b9500110000       mov      rdx, qword ptr [rbp + 0x1100]
0000000142cfa15d  488bd8               mov      rbx, rax
0000000142cfa160  49c1e008             shl      r8, 8
0000000142cfa164  e847412000           call     0x142efe2b0
0000000142cfa169  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cfa170  488d8500010000       lea      rax, [rbp + 0x100]
0000000142cfa177  483bc8               cmp      rcx, rax
0000000142cfa17a  7405                 je       0x142cfa181
0000000142cfa17c  e87f3dfbff           call     0x142cadf00
0000000142cfa181  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa187  48899d00110000       mov      qword ptr [rbp + 0x1100], rbx
0000000142cfa18e  eb07                 jmp      0x142cfa197
0000000142cfa190  488b9d00110000       mov      rbx, qword ptr [rbp + 0x1100]
0000000142cfa197  4863c8               movsxd   rcx, eax
0000000142cfa19a  ba02000000           mov      edx, 2
0000000142cfa19f  48c1e108             shl      rcx, 8
0000000142cfa1a3  488d4500             lea      rax, [rbp]
0000000142cfa1a7  4803cb               add      rcx, rbx
0000000142cfa1aa  660f1f440000         nop      word ptr [rax + rax]
0000000142cfa1b0  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cfa1b7  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfa1ba  488d8080000000       lea      rax, [rax + 0x80]
0000000142cfa1c1  0f114180             movups   xmmword ptr [rcx - 0x80], xmm0
0000000142cfa1c5  0f104890             movups   xmm1, xmmword ptr [rax - 0x70]
0000000142cfa1c9  0f114990             movups   xmmword ptr [rcx - 0x70], xmm1
0000000142cfa1cd  0f1040a0             movups   xmm0, xmmword ptr [rax - 0x60]
0000000142cfa1d1  0f1141a0             movups   xmmword ptr [rcx - 0x60], xmm0
0000000142cfa1d5  0f1048b0             movups   xmm1, xmmword ptr [rax - 0x50]
0000000142cfa1d9  0f1149b0             movups   xmmword ptr [rcx - 0x50], xmm1
0000000142cfa1dd  0f1040c0             movups   xmm0, xmmword ptr [rax - 0x40]
0000000142cfa1e1  0f1141c0             movups   xmmword ptr [rcx - 0x40], xmm0
0000000142cfa1e5  0f1048d0             movups   xmm1, xmmword ptr [rax - 0x30]
0000000142cfa1e9  0f1149d0             movups   xmmword ptr [rcx - 0x30], xmm1
0000000142cfa1ed  0f1040e0             movups   xmm0, xmmword ptr [rax - 0x20]
0000000142cfa1f1  0f1141e0             movups   xmmword ptr [rcx - 0x20], xmm0
0000000142cfa1f5  0f1048f0             movups   xmm1, xmmword ptr [rax - 0x10]
0000000142cfa1f9  0f1149f0             movups   xmmword ptr [rcx - 0x10], xmm1
0000000142cfa1fd  4883ea01             sub      rdx, 1
0000000142cfa201  75ad                 jne      0x142cfa1b0
0000000142cfa203  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa209  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142cfa20e  ffc0                 inc      eax
0000000142cfa210  89850c110000         mov      dword ptr [rbp + 0x110c], eax
0000000142cfa216  eb06                 jmp      0x142cfa21e
0000000142cfa218  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa21e  0fb6542440           movzx    edx, byte ptr [rsp + 0x40]
0000000142cfa223  41ffc6               inc      r14d
0000000142cfa226  4883c620             add      rsi, 0x20
0000000142cfa22a  41b9ffff0000         mov      r9d, 0xffff
0000000142cfa230  443b7730             cmp      r14d, dword ptr [rdi + 0x30]
0000000142cfa234  0f8c66fdffff         jl       0x142cf9fa0
0000000142cfa23a  4c8bbc2428120000     mov      r15, qword ptr [rsp + 0x1228]
0000000142cfa242  33f6                 xor      esi, esi
0000000142cfa244  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cfa24b  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000142cfa250  4c8b442460           mov      r8, qword ptr [rsp + 0x60]
0000000142cfa255  4c8bb42430120000     mov      r14, qword ptr [rsp + 0x1230]
0000000142cfa25d  85c0                 test     eax, eax
0000000142cfa25f  7507                 jne      0x142cfa268
0000000142cfa261  32db                 xor      bl, bl
0000000142cfa263  e937010000           jmp      0x142cfa39f
0000000142cfa268  488b9da8110000       mov      rbx, qword ptr [rbp + 0x11a8]
0000000142cfa26f  488d542460           lea      rdx, [rsp + 0x60]
0000000142cfa274  4c89442430           mov      qword ptr [rsp + 0x30], r8
0000000142cfa279  4c8bc9               mov      r9, rcx
0000000142cfa27c  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142cfa281  4d8bc4               mov      r8, r12
0000000142cfa284  498bd5               mov      rdx, r13
0000000142cfa287  89442420             mov      dword ptr [rsp + 0x20], eax
0000000142cfa28b  0f104310             movups   xmm0, xmmword ptr [rbx + 0x10]
0000000142cfa28f  488bcf               mov      rcx, rdi
0000000142cfa292  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cfa297  e8c4060000           call     0x142cfa960
0000000142cfa29c  41837c243800         cmp      dword ptr [r12 + 0x38], 0
0000000142cfa2a2  8bce                 mov      ecx, esi
0000000142cfa2a4  0f8eec000000         jle      0x142cfa396
0000000142cfa2aa  4c8bc6               mov      r8, rsi
0000000142cfa2ad  0f1f00               nop      dword ptr [rax]
0000000142cfa2b0  0f105310             movups   xmm2, xmmword ptr [rbx + 0x10]
0000000142cfa2b4  448bce               mov      r9d, esi
0000000142cfa2b7  498b542430           mov      rdx, qword ptr [r12 + 0x30]
0000000142cfa2bc  0f28da               movaps   xmm3, xmm2
0000000142cfa2bf  4903d0               add      rdx, r8
0000000142cfa2c2  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfa2c6  0f28c3               movaps   xmm0, xmm3
0000000142cfa2c9  0f10a2c0000000       movups   xmm4, xmmword ptr [rdx + 0xc0]
0000000142cfa2d0  4c8d92f6000000       lea      r10, [rdx + 0xf6]
0000000142cfa2d7  0f28cc               movaps   xmm1, xmm4
0000000142cfa2da  0f59c4               mulps    xmm0, xmm4
0000000142cfa2dd  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfa2e1  0f59ca               mulps    xmm1, xmm2
0000000142cfa2e4  0f5cc8               subps    xmm1, xmm0
0000000142cfa2e7  0f28c2               movaps   xmm0, xmm2
0000000142cfa2ea  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfa2ee  0f59c4               mulps    xmm0, xmm4
0000000142cfa2f1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa2f5  0f58c1               addps    xmm0, xmm1
0000000142cfa2f8  0f28c8               movaps   xmm1, xmm0
0000000142cfa2fb  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfa2ff  0f59ca               mulps    xmm1, xmm2
0000000142cfa302  0f59c3               mulps    xmm0, xmm3
0000000142cfa305  0f5cc8               subps    xmm1, xmm0
0000000142cfa308  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa30c  0f58c9               addps    xmm1, xmm1
0000000142cfa30f  0f58cc               addps    xmm1, xmm4
0000000142cfa312  0f118ac0000000       movups   xmmword ptr [rdx + 0xc0], xmm1
0000000142cfa319  66413b32             cmp      si, word ptr [r10]
0000000142cfa31d  7d63                 jge      0x142cfa382
0000000142cfa31f  90                   nop      
0000000142cfa320  0f105310             movups   xmm2, xmmword ptr [rbx + 0x10]
0000000142cfa324  41ffc1               inc      r9d
0000000142cfa327  0f1022               movups   xmm4, xmmword ptr [rdx]
0000000142cfa32a  0f28da               movaps   xmm3, xmm2
0000000142cfa32d  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfa331  0f28cc               movaps   xmm1, xmm4
0000000142cfa334  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfa338  0f28c3               movaps   xmm0, xmm3
0000000142cfa33b  0f59ca               mulps    xmm1, xmm2
0000000142cfa33e  0f59c4               mulps    xmm0, xmm4
0000000142cfa341  0f5cc8               subps    xmm1, xmm0
0000000142cfa344  0f28c2               movaps   xmm0, xmm2
0000000142cfa347  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfa34b  0f59c4               mulps    xmm0, xmm4
0000000142cfa34e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa352  0f58c1               addps    xmm0, xmm1
0000000142cfa355  0f28c8               movaps   xmm1, xmm0
0000000142cfa358  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfa35c  0f59ca               mulps    xmm1, xmm2
0000000142cfa35f  0f59c3               mulps    xmm0, xmm3
0000000142cfa362  0f5cc8               subps    xmm1, xmm0
0000000142cfa365  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa369  0f58c9               addps    xmm1, xmm1
0000000142cfa36c  0f58cc               addps    xmm1, xmm4
0000000142cfa36f  0f580b               addps    xmm1, xmmword ptr [rbx]
0000000142cfa372  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142cfa375  4883c230             add      rdx, 0x30
0000000142cfa379  410fbf02             movsx    eax, word ptr [r10]
0000000142cfa37d  443bc8               cmp      r9d, eax
0000000142cfa380  7c9e                 jl       0x142cfa320
0000000142cfa382  ffc1                 inc      ecx
0000000142cfa384  4981c000010000       add      r8, 0x100
0000000142cfa38b  413b4c2438           cmp      ecx, dword ptr [r12 + 0x38]
0000000142cfa390  0f8c1affffff         jl       0x142cfa2b0
0000000142cfa396  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cfa39d  b301                 mov      bl, 1
0000000142cfa39f  4c8bac2438120000     mov      r13, qword ptr [rsp + 0x1238]
0000000142cfa3a7  488d8500010000       lea      rax, [rbp + 0x100]
0000000142cfa3ae  4c8ba42440120000     mov      r12, qword ptr [rsp + 0x1240]
0000000142cfa3b6  488bbc2448120000     mov      rdi, qword ptr [rsp + 0x1248]
0000000142cfa3be  488bb42450120000     mov      rsi, qword ptr [rsp + 0x1250]
0000000142cfa3c6  483bc8               cmp      rcx, rax
0000000142cfa3c9  7405                 je       0x142cfa3d0
0000000142cfa3cb  e8303bfbff           call     0x142cadf00
0000000142cfa3d0  0fb6c3               movzx    eax, bl
0000000142cfa3d3  488b8d10110000       mov      rcx, qword ptr [rbp + 0x1110]
0000000142cfa3da  4833cc               xor      rcx, rsp
0000000142cfa3dd  e85e999cff           call     0x1426c3d40
0000000142cfa3e2  4881c458120000       add      rsp, 0x1258
0000000142cfa3e9  5b                   pop      rbx
0000000142cfa3ea  5d                   pop      rbp
0000000142cfa3eb  c3                   ret      
