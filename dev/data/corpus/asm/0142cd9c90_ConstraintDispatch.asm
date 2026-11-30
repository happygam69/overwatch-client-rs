; 0x142cd9c90..0x142cd9ef0 linear .pdata disassembly
0000000142cd9c90  4053                 push     rbx
0000000142cd9c92  4883ec30             sub      rsp, 0x30
0000000142cd9c96  4c8b9288020000       mov      r10, qword ptr [rdx + 0x288]
0000000142cd9c9d  4c8bd9               mov      r11, rcx
0000000142cd9ca0  486381b0000000       movsxd   rax, dword ptr [rcx + 0xb0]
0000000142cd9ca7  4869d8c0010000       imul     rbx, rax, 0x1c0
0000000142cd9cae  486381bc000000       movsxd   rax, dword ptr [rcx + 0xbc]
0000000142cd9cb5  4903da               add      rbx, r10
0000000142cd9cb8  4c69c8c0010000       imul     r9, rax, 0x1c0
0000000142cd9cbf  8b8368010000         mov      eax, dword ptr [rbx + 0x168]
0000000142cd9cc5  898190000000         mov      dword ptr [rcx + 0x90], eax
0000000142cd9ccb  4d03d1               add      r10, r9
0000000142cd9cce  418b8268010000       mov      eax, dword ptr [r10 + 0x168]
0000000142cd9cd5  898194000000         mov      dword ptr [rcx + 0x94], eax
0000000142cd9cdb  0f1083f0000000       movups   xmm0, xmmword ptr [rbx + 0xf0]
0000000142cd9ce2  0fbe81a4000000       movsx    eax, byte ptr [rcx + 0xa4]
0000000142cd9ce9  ffc8                 dec      eax
0000000142cd9ceb  0f114110             movups   xmmword ptr [rcx + 0x10], xmm0
0000000142cd9cef  0f108b00010000       movups   xmm1, xmmword ptr [rbx + 0x100]
0000000142cd9cf6  0f114920             movups   xmmword ptr [rcx + 0x20], xmm1
0000000142cd9cfa  0f108310010000       movups   xmm0, xmmword ptr [rbx + 0x110]
0000000142cd9d01  0f114130             movups   xmmword ptr [rcx + 0x30], xmm0
0000000142cd9d05  0f108b20010000       movups   xmm1, xmmword ptr [rbx + 0x120]
0000000142cd9d0c  0f114940             movups   xmmword ptr [rcx + 0x40], xmm1
0000000142cd9d10  410f1082f0000000     movups   xmm0, xmmword ptr [r10 + 0xf0]
0000000142cd9d18  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
0000000142cd9d1c  410f108a00010000     movups   xmm1, xmmword ptr [r10 + 0x100]
0000000142cd9d24  0f114960             movups   xmmword ptr [rcx + 0x60], xmm1
0000000142cd9d28  410f108210010000     movups   xmm0, xmmword ptr [r10 + 0x110]
0000000142cd9d30  0f114170             movups   xmmword ptr [rcx + 0x70], xmm0
0000000142cd9d34  410f108a20010000     movups   xmm1, xmmword ptr [r10 + 0x120]
0000000142cd9d3c  0f118980000000       movups   xmmword ptr [rcx + 0x80], xmm1
0000000142cd9d43  83f808               cmp      eax, 8
0000000142cd9d46  0f877a010000         ja       0x142cd9ec6
0000000142cd9d4c  4c8d0dad6232fd       lea      r9, [rip - 0x2cd9d53]
0000000142cd9d53  4898                 cdqe     
0000000142cd9d55  418b8c81cc9ecd02     mov      ecx, dword ptr [r9 + rax*4 + 0x2cd9ecc]
0000000142cd9d5d  4903c9               add      rcx, r9
0000000142cd9d60  ffe1                 jmp      rcx
0000000142cd9d62  496383a8000000       movsxd   rax, dword ptr [r11 + 0xa8]
0000000142cd9d69  4d8bcb               mov      r9, r11
0000000142cd9d6c  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9d71  4d8bc2               mov      r8, r10
0000000142cd9d74  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd9d78  48c1e105             shl      rcx, 5
0000000142cd9d7c  48038aa8030000       add      rcx, qword ptr [rdx + 0x3a8]
0000000142cd9d83  488bd3               mov      rdx, rbx
0000000142cd9d86  e885890200           call     0x142d02710
0000000142cd9d8b  4883c430             add      rsp, 0x30
0000000142cd9d8f  5b                   pop      rbx
0000000142cd9d90  c3                   ret      
0000000142cd9d91  496383a8000000       movsxd   rax, dword ptr [r11 + 0xa8]
0000000142cd9d98  4d8bcb               mov      r9, r11
0000000142cd9d9b  4869c810010000       imul     rcx, rax, 0x110
0000000142cd9da2  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9da7  4d8bc2               mov      r8, r10
0000000142cd9daa  48038ac0030000       add      rcx, qword ptr [rdx + 0x3c0]
0000000142cd9db1  488bd3               mov      rdx, rbx
0000000142cd9db4  e8478d0200           call     0x142d02b00
0000000142cd9db9  4883c430             add      rsp, 0x30
0000000142cd9dbd  5b                   pop      rbx
0000000142cd9dbe  c3                   ret      
0000000142cd9dbf  496383a8000000       movsxd   rax, dword ptr [r11 + 0xa8]
0000000142cd9dc6  4d8bc8               mov      r9, r8
0000000142cd9dc9  4d8bc3               mov      r8, r11
0000000142cd9dcc  488d0cc0             lea      rcx, [rax + rax*8]
0000000142cd9dd0  48c1e105             shl      rcx, 5
0000000142cd9dd4  48038af0030000       add      rcx, qword ptr [rdx + 0x3f0]
0000000142cd9ddb  498bd2               mov      rdx, r10
0000000142cd9dde  4883c430             add      rsp, 0x30
0000000142cd9de2  5b                   pop      rbx
0000000142cd9de3  e9c89c0200           jmp      0x142d03ab0
0000000142cd9de8  496383a8000000       movsxd   rax, dword ptr [r11 + 0xa8]
0000000142cd9def  4d8bcb               mov      r9, r11
0000000142cd9df2  4869c8d0010000       imul     rcx, rax, 0x1d0
0000000142cd9df9  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9dfe  4d8bc2               mov      r8, r10
0000000142cd9e01  48038a08040000       add      rcx, qword ptr [rdx + 0x408]
0000000142cd9e08  488bd3               mov      rdx, rbx
0000000142cd9e0b  e8a0a40200           call     0x142d042b0
0000000142cd9e10  4883c430             add      rsp, 0x30
0000000142cd9e14  5b                   pop      rbx
0000000142cd9e15  c3                   ret      
0000000142cd9e16  496383a8000000       movsxd   rax, dword ptr [r11 + 0xa8]
0000000142cd9e1d  4d8bcb               mov      r9, r11
0000000142cd9e20  4869c8e0020000       imul     rcx, rax, 0x2e0
0000000142cd9e27  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9e2c  4d8bc2               mov      r8, r10
0000000142cd9e2f  48038a20040000       add      rcx, qword ptr [rdx + 0x420]
0000000142cd9e36  488bd3               mov      rdx, rbx
0000000142cd9e39  e832d30200           call     0x142d07170
0000000142cd9e3e  4883c430             add      rsp, 0x30
0000000142cd9e42  5b                   pop      rbx
0000000142cd9e43  c3                   ret      
0000000142cd9e44  496383a8000000       movsxd   rax, dword ptr [r11 + 0xa8]
0000000142cd9e4b  4d8bcb               mov      r9, r11
0000000142cd9e4e  4869c810030000       imul     rcx, rax, 0x310
0000000142cd9e55  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9e5a  4d8bc2               mov      r8, r10
0000000142cd9e5d  48038a38040000       add      rcx, qword ptr [rdx + 0x438]
0000000142cd9e64  488bd3               mov      rdx, rbx
0000000142cd9e67  e854060300           call     0x142d0a4c0
0000000142cd9e6c  4883c430             add      rsp, 0x30
0000000142cd9e70  5b                   pop      rbx
0000000142cd9e71  c3                   ret      
0000000142cd9e72  496383a8000000       movsxd   rax, dword ptr [r11 + 0xa8]
0000000142cd9e79  4d8bcb               mov      r9, r11
0000000142cd9e7c  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9e81  4d8bc2               mov      r8, r10
0000000142cd9e84  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd9e88  48c1e107             shl      rcx, 7
0000000142cd9e8c  48038a50040000       add      rcx, qword ptr [rdx + 0x450]
0000000142cd9e93  488bd3               mov      rdx, rbx
0000000142cd9e96  e8d5370300           call     0x142d0d670
0000000142cd9e9b  4883c430             add      rsp, 0x30
0000000142cd9e9f  5b                   pop      rbx
0000000142cd9ea0  c3                   ret      
0000000142cd9ea1  49638ba8000000       movsxd   rcx, dword ptr [r11 + 0xa8]
0000000142cd9ea8  4d8bcb               mov      r9, r11
0000000142cd9eab  48c1e109             shl      rcx, 9
0000000142cd9eaf  48038a68040000       add      rcx, qword ptr [rdx + 0x468]
0000000142cd9eb6  488bd3               mov      rdx, rbx
0000000142cd9eb9  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9ebe  4d8bc2               mov      r8, r10
0000000142cd9ec1  e8aa510300           call     0x142d0f070
0000000142cd9ec6  4883c430             add      rsp, 0x30
0000000142cd9eca  5b                   pop      rbx
0000000142cd9ecb  c3                   ret      
0000000142cd9ecc  62                   .byte    0x62
0000000142cd9ecd  9d                   popfq    
0000000142cd9ece  cd02                 int      2
0000000142cd9ed0  91                   xchg     ecx, eax
0000000142cd9ed1  9d                   popfq    
0000000142cd9ed2  cd02                 int      2
0000000142cd9ed4  c6                   .byte    0xc6
0000000142cd9ed5  9e                   sahf     
0000000142cd9ed6  cd02                 int      2
0000000142cd9ed8  bf9dcd02e8           mov      edi, 0xe802cd9d
0000000142cd9edd  9d                   popfq    
0000000142cd9ede  cd02                 int      2
0000000142cd9ee0  16                   .byte    0x16
0000000142cd9ee1  9e                   sahf     
0000000142cd9ee2  cd02                 int      2
0000000142cd9ee4  449e                 sahf     
0000000142cd9ee6  cd02                 int      2
0000000142cd9ee8  729e                 jb       0x142cd9e88
0000000142cd9eea  cd02                 int      2
0000000142cd9eec  a1                   .byte    0xa1
0000000142cd9eed  9e                   sahf     
0000000142cd9eee  cd02                 int      2
