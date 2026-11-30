; 0x142cd8b60..0x142cd95e8 linear .pdata disassembly
0000000142cd8b60  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cd8b65  55                   push     rbp
0000000142cd8b66  56                   push     rsi
0000000142cd8b67  57                   push     rdi
0000000142cd8b68  4154                 push     r12
0000000142cd8b6a  4155                 push     r13
0000000142cd8b6c  4156                 push     r14
0000000142cd8b6e  4157                 push     r15
0000000142cd8b70  4883ec30             sub      rsp, 0x30
0000000142cd8b74  450fbe08             movsx    r9d, byte ptr [r8]
0000000142cd8b78  488bf1               mov      rsi, rcx
0000000142cd8b7b  448889a4000000       mov      byte ptr [rcx + 0xa4], r9b
0000000142cd8b82  4d8bf8               mov      r15, r8
0000000142cd8b85  418b680c             mov      ebp, dword ptr [r8 + 0xc]
0000000142cd8b89  488bfa               mov      rdi, rdx
0000000142cd8b8c  4d636004             movsxd   r12, dword ptr [r8 + 4]
0000000142cd8b90  4489a1b0000000       mov      dword ptr [rcx + 0xb0], r12d
0000000142cd8b97  89a9bc000000         mov      dword ptr [rcx + 0xbc], ebp
0000000142cd8b9d  0f28054c207c00       movaps   xmm0, xmmword ptr [rip + 0x7c204c]
0000000142cd8ba4  0f114110             movups   xmmword ptr [rcx + 0x10], xmm0
0000000142cd8ba8  896c2470             mov      dword ptr [rsp + 0x70], ebp
0000000142cd8bac  0f280d4d207c00       movaps   xmm1, xmmword ptr [rip + 0x7c204d]
0000000142cd8bb3  0f114920             movups   xmmword ptr [rcx + 0x20], xmm1
0000000142cd8bb7  0f280552207c00       movaps   xmm0, xmmword ptr [rip + 0x7c2052]
0000000142cd8bbe  0f114130             movups   xmmword ptr [rcx + 0x30], xmm0
0000000142cd8bc2  0f280d57207c00       movaps   xmm1, xmmword ptr [rip + 0x7c2057]
0000000142cd8bc9  0f114940             movups   xmmword ptr [rcx + 0x40], xmm1
0000000142cd8bcd  0f28051c207c00       movaps   xmm0, xmmword ptr [rip + 0x7c201c]
0000000142cd8bd4  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
0000000142cd8bd8  0f280d21207c00       movaps   xmm1, xmmword ptr [rip + 0x7c2021]
0000000142cd8bdf  0f114960             movups   xmmword ptr [rcx + 0x60], xmm1
0000000142cd8be3  0f280526207c00       movaps   xmm0, xmmword ptr [rip + 0x7c2026]
0000000142cd8bea  0f114170             movups   xmmword ptr [rcx + 0x70], xmm0
0000000142cd8bee  0f280d2b207c00       movaps   xmm1, xmmword ptr [rip + 0x7c202b]
0000000142cd8bf5  0f118980000000       movups   xmmword ptr [rcx + 0x80], xmm1
0000000142cd8bfc  33c9                 xor      ecx, ecx
0000000142cd8bfe  48898e90000000       mov      qword ptr [rsi + 0x90], rcx
0000000142cd8c05  410fb64015           movzx    eax, byte ptr [r8 + 0x15]
0000000142cd8c0a  8886d2000000         mov      byte ptr [rsi + 0xd2], al
0000000142cd8c10  410fb64016           movzx    eax, byte ptr [r8 + 0x16]
0000000142cd8c15  8886d3000000         mov      byte ptr [rsi + 0xd3], al
0000000142cd8c1b  418d41ff             lea      eax, [r9 - 1]
0000000142cd8c1f  48c786c8000000ffffffff mov      qword ptr [rsi + 0xc8], 0xffffffffffffffff
0000000142cd8c2a  898ea0000000         mov      dword ptr [rsi + 0xa0], ecx
0000000142cd8c30  83f808               cmp      eax, 8
0000000142cd8c33  0f8797020000         ja       0x142cd8ed0
0000000142cd8c39  488d15c07332fd       lea      rdx, [rip - 0x2cd8c40]
0000000142cd8c40  4898                 cdqe     
0000000142cd8c42  8b8c82c495cd02       mov      ecx, dword ptr [rdx + rax*4 + 0x2cd95c4]
0000000142cd8c49  4803ca               add      rcx, rdx
0000000142cd8c4c  ffe1                 jmp      rcx
0000000142cd8c4e  488d8fa8030000       lea      rcx, [rdi + 0x3a8]
0000000142cd8c55  e826faffff           call     0x142cd8680
0000000142cd8c5a  8986a8000000         mov      dword ptr [rsi + 0xa8], eax
0000000142cd8c60  83f8ff               cmp      eax, -1
0000000142cd8c63  0f8467020000         je       0x142cd8ed0
0000000142cd8c69  4898                 cdqe     
0000000142cd8c6b  4d8bc7               mov      r8, r15
0000000142cd8c6e  488bd7               mov      rdx, rdi
0000000142cd8c71  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd8c75  48c1e105             shl      rcx, 5
0000000142cd8c79  48038fa8030000       add      rcx, qword ptr [rdi + 0x3a8]
0000000142cd8c80  e84b9a0200           call     0x142d026d0
0000000142cd8c85  e98e070000           jmp      0x142cd9418
0000000142cd8c8a  4c8db7c0030000       lea      r14, [rdi + 0x3c0]
0000000142cd8c91  41837e14ff           cmp      dword ptr [r14 + 0x14], -1
0000000142cd8c96  0f85cf000000         jne      0x142cd8d6b
0000000142cd8c9c  418b4e0c             mov      ecx, dword ptr [r14 + 0xc]
0000000142cd8ca0  4c8d05591d2a00       lea      r8, [rip + 0x2a1d59]
0000000142cd8ca7  8bc1                 mov      eax, ecx
0000000142cd8ca9  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd8cae  99                   cdq      
0000000142cd8caf  2bc2                 sub      eax, edx
0000000142cd8cb1  ba10000000           mov      edx, 0x10
0000000142cd8cb6  d1f8                 sar      eax, 1
0000000142cd8cb8  448d2c08             lea      r13d, [rax + rcx]
0000000142cd8cbc  b802000000           mov      eax, 2
0000000142cd8cc1  443be8               cmp      r13d, eax
0000000142cd8cc4  440f4ce8             cmovl    r13d, eax
0000000142cd8cc8  4533c9               xor      r9d, r9d
0000000142cd8ccb  4169cd10010000       imul     ecx, r13d, 0x110
0000000142cd8cd2  e80952fdff           call     0x142cadee0
0000000142cd8cd7  4963dd               movsxd   rbx, r13d
0000000142cd8cda  33d2                 xor      edx, edx
0000000142cd8cdc  4c69c310010000       imul     r8, rbx, 0x110
0000000142cd8ce3  488bc8               mov      rcx, rax
0000000142cd8ce6  488be8               mov      rbp, rax
0000000142cd8ce9  e8625c2200           call     0x142efe950
0000000142cd8cee  49634e0c             movsxd   rcx, dword ptr [r14 + 0xc]
0000000142cd8cf2  498b16               mov      rdx, qword ptr [r14]
0000000142cd8cf5  4c69c110010000       imul     r8, rcx, 0x110
0000000142cd8cfc  488bcd               mov      rcx, rbp
0000000142cd8cff  e8ac552200           call     0x142efe2b0
0000000142cd8d04  49634e0c             movsxd   rcx, dword ptr [r14 + 0xc]
0000000142cd8d08  4c8d4bff             lea      r9, [rbx - 1]
0000000142cd8d0c  41894e14             mov      dword ptr [r14 + 0x14], ecx
0000000142cd8d10  4c8bc1               mov      r8, rcx
0000000142cd8d13  498bde               mov      rbx, r14
0000000142cd8d16  493bc9               cmp      rcx, r9
0000000142cd8d19  7d2d                 jge      0x142cd8d48
0000000142cd8d1b  4969c010010000       imul     rax, r8, 0x110
0000000142cd8d22  ffc1                 inc      ecx
0000000142cd8d24  498bd1               mov      rdx, r9
0000000142cd8d27  4803c5               add      rax, rbp
0000000142cd8d2a  492bd0               sub      rdx, r8
0000000142cd8d2d  0f1f00               nop      dword ptr [rax]
0000000142cd8d30  8908                 mov      dword ptr [rax], ecx
0000000142cd8d32  488d8010010000       lea      rax, [rax + 0x110]
0000000142cd8d39  ffc1                 inc      ecx
0000000142cd8d3b  4883ea01             sub      rdx, 1
0000000142cd8d3f  75ef                 jne      0x142cd8d30
0000000142cd8d41  488d9fc0030000       lea      rbx, [rdi + 0x3c0]
0000000142cd8d48  4969c110010000       imul     rax, r9, 0x110
0000000142cd8d4f  c70428ffffffff       mov      dword ptr [rax + rbp], 0xffffffff
0000000142cd8d56  498b0e               mov      rcx, qword ptr [r14]
0000000142cd8d59  e8a251fdff           call     0x142cadf00
0000000142cd8d5e  49892e               mov      qword ptr [r14], rbp
0000000142cd8d61  8b6c2470             mov      ebp, dword ptr [rsp + 0x70]
0000000142cd8d65  45896e0c             mov      dword ptr [r14 + 0xc], r13d
0000000142cd8d69  eb03                 jmp      0x142cd8d6e
0000000142cd8d6b  498bde               mov      rbx, r14
0000000142cd8d6e  49635614             movsxd   rdx, dword ptr [r14 + 0x14]
0000000142cd8d72  498b0e               mov      rcx, qword ptr [r14]
0000000142cd8d75  4c69c210010000       imul     r8, rdx, 0x110
0000000142cd8d7c  418b0408             mov      eax, dword ptr [r8 + rcx]
0000000142cd8d80  41894614             mov      dword ptr [r14 + 0x14], eax
0000000142cd8d84  41891408             mov      dword ptr [r8 + rcx], edx
0000000142cd8d88  8d4a01               lea      ecx, [rdx + 1]
0000000142cd8d8b  41ff4608             inc      dword ptr [r14 + 8]
0000000142cd8d8f  41394e10             cmp      dword ptr [r14 + 0x10], ecx
0000000142cd8d93  410f4f4e10           cmovg    ecx, dword ptr [r14 + 0x10]
0000000142cd8d98  41894e10             mov      dword ptr [r14 + 0x10], ecx
0000000142cd8d9c  8996a8000000         mov      dword ptr [rsi + 0xa8], edx
0000000142cd8da2  83faff               cmp      edx, -1
0000000142cd8da5  0f8425010000         je       0x142cd8ed0
0000000142cd8dab  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd8dae  498bd7               mov      rdx, r15
0000000142cd8db1  4903c8               add      rcx, r8
0000000142cd8db4  e8e79c0200           call     0x142d02aa0
0000000142cd8db9  e95a060000           jmp      0x142cd9418
0000000142cd8dbe  83bfec030000ff       cmp      dword ptr [rdi + 0x3ec], -1
0000000142cd8dc5  0f85bd000000         jne      0x142cd8e88
0000000142cd8dcb  8b8fe4030000         mov      ecx, dword ptr [rdi + 0x3e4]
0000000142cd8dd1  4c8d05281c2a00       lea      r8, [rip + 0x2a1c28]
0000000142cd8dd8  8bc1                 mov      eax, ecx
0000000142cd8dda  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd8ddf  99                   cdq      
0000000142cd8de0  2bc2                 sub      eax, edx
0000000142cd8de2  ba10000000           mov      edx, 0x10
0000000142cd8de7  d1f8                 sar      eax, 1
0000000142cd8de9  8d2c08               lea      ebp, [rax + rcx]
0000000142cd8dec  b802000000           mov      eax, 2
0000000142cd8df1  3be8                 cmp      ebp, eax
0000000142cd8df3  0f4ce8               cmovl    ebp, eax
0000000142cd8df6  4533c9               xor      r9d, r9d
0000000142cd8df9  8d0cad00000000       lea      ecx, [rbp*4]
0000000142cd8e00  e8db50fdff           call     0x142cadee0
0000000142cd8e05  4c63c5               movsxd   r8, ebp
0000000142cd8e08  33d2                 xor      edx, edx
0000000142cd8e0a  49c1e002             shl      r8, 2
0000000142cd8e0e  488bc8               mov      rcx, rax
0000000142cd8e11  488bd8               mov      rbx, rax
0000000142cd8e14  e8375b2200           call     0x142efe950
0000000142cd8e19  4c6387e4030000       movsxd   r8, dword ptr [rdi + 0x3e4]
0000000142cd8e20  488bcb               mov      rcx, rbx
0000000142cd8e23  488b97d8030000       mov      rdx, qword ptr [rdi + 0x3d8]
0000000142cd8e2a  49c1e002             shl      r8, 2
0000000142cd8e2e  e87d542200           call     0x142efe2b0
0000000142cd8e33  4c6387e4030000       movsxd   r8, dword ptr [rdi + 0x3e4]
0000000142cd8e3a  8d45ff               lea      eax, [rbp - 1]
0000000142cd8e3d  4863d0               movsxd   rdx, eax
0000000142cd8e40  498bc8               mov      rcx, r8
0000000142cd8e43  448987ec030000       mov      dword ptr [rdi + 0x3ec], r8d
0000000142cd8e4a  4c3bc2               cmp      r8, rdx
0000000142cd8e4d  7d11                 jge      0x142cd8e60
0000000142cd8e4f  418d4001             lea      eax, [r8 + 1]
0000000142cd8e53  89048b               mov      dword ptr [rbx + rcx*4], eax
0000000142cd8e56  ffc0                 inc      eax
0000000142cd8e58  48ffc1               inc      rcx
0000000142cd8e5b  483bca               cmp      rcx, rdx
0000000142cd8e5e  7cf3                 jl       0x142cd8e53
0000000142cd8e60  4863c5               movsxd   rax, ebp
0000000142cd8e63  c74483fcffffffff     mov      dword ptr [rbx + rax*4 - 4], 0xffffffff
0000000142cd8e6b  488b8fd8030000       mov      rcx, qword ptr [rdi + 0x3d8]
0000000142cd8e72  e88950fdff           call     0x142cadf00
0000000142cd8e77  89afe4030000         mov      dword ptr [rdi + 0x3e4], ebp
0000000142cd8e7d  8b6c2470             mov      ebp, dword ptr [rsp + 0x70]
0000000142cd8e81  48899fd8030000       mov      qword ptr [rdi + 0x3d8], rbx
0000000142cd8e88  4c6387ec030000       movsxd   r8, dword ptr [rdi + 0x3ec]
0000000142cd8e8f  488b8fd8030000       mov      rcx, qword ptr [rdi + 0x3d8]
0000000142cd8e96  428b0481             mov      eax, dword ptr [rcx + r8*4]
0000000142cd8e9a  8987ec030000         mov      dword ptr [rdi + 0x3ec], eax
0000000142cd8ea0  46890481             mov      dword ptr [rcx + r8*4], r8d
0000000142cd8ea4  418d4801             lea      ecx, [r8 + 1]
0000000142cd8ea8  ff87e0030000         inc      dword ptr [rdi + 0x3e0]
0000000142cd8eae  8b87e8030000         mov      eax, dword ptr [rdi + 0x3e8]
0000000142cd8eb4  3bc1                 cmp      eax, ecx
0000000142cd8eb6  0f4fc8               cmovg    ecx, eax
0000000142cd8eb9  898fe8030000         mov      dword ptr [rdi + 0x3e8], ecx
0000000142cd8ebf  448986a8000000       mov      dword ptr [rsi + 0xa8], r8d
0000000142cd8ec6  4183f8ff             cmp      r8d, -1
0000000142cd8eca  0f8548050000         jne      0x142cd9418
0000000142cd8ed0  32c0                 xor      al, al
0000000142cd8ed2  488b5c2478           mov      rbx, qword ptr [rsp + 0x78]
0000000142cd8ed7  4883c430             add      rsp, 0x30
0000000142cd8edb  415f                 pop      r15
0000000142cd8edd  415e                 pop      r14
0000000142cd8edf  415d                 pop      r13
0000000142cd8ee1  415c                 pop      r12
0000000142cd8ee3  5f                   pop      rdi
0000000142cd8ee4  5e                   pop      rsi
0000000142cd8ee5  5d                   pop      rbp
0000000142cd8ee6  c3                   ret      
0000000142cd8ee7  488d8ff0030000       lea      rcx, [rdi + 0x3f0]
0000000142cd8eee  e8cdf8ffff           call     0x142cd87c0
0000000142cd8ef3  8986a8000000         mov      dword ptr [rsi + 0xa8], eax
0000000142cd8ef9  83f8ff               cmp      eax, -1
0000000142cd8efc  74d2                 je       0x142cd8ed0
0000000142cd8efe  4898                 cdqe     
0000000142cd8f00  498bd7               mov      rdx, r15
0000000142cd8f03  488d0cc0             lea      rcx, [rax + rax*8]
0000000142cd8f07  48c1e105             shl      rcx, 5
0000000142cd8f0b  48038ff0030000       add      rcx, qword ptr [rdi + 0x3f0]
0000000142cd8f12  e849ab0200           call     0x142d03a60
0000000142cd8f17  e9fc040000           jmp      0x142cd9418
0000000142cd8f1c  488d9f08040000       lea      rbx, [rdi + 0x408]
0000000142cd8f23  837b14ff             cmp      dword ptr [rbx + 0x14], -1
0000000142cd8f27  0f85d5000000         jne      0x142cd9002
0000000142cd8f2d  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cd8f30  4c8d05c91a2a00       lea      r8, [rip + 0x2a1ac9]
0000000142cd8f37  8bc1                 mov      eax, ecx
0000000142cd8f39  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd8f3e  99                   cdq      
0000000142cd8f3f  2bc2                 sub      eax, edx
0000000142cd8f41  ba10000000           mov      edx, 0x10
0000000142cd8f46  d1f8                 sar      eax, 1
0000000142cd8f48  448d2c08             lea      r13d, [rax + rcx]
0000000142cd8f4c  b802000000           mov      eax, 2
0000000142cd8f51  443be8               cmp      r13d, eax
0000000142cd8f54  440f4ce8             cmovl    r13d, eax
0000000142cd8f58  4533c9               xor      r9d, r9d
0000000142cd8f5b  4169cdd0010000       imul     ecx, r13d, 0x1d0
0000000142cd8f62  e8794ffdff           call     0x142cadee0
0000000142cd8f67  4963cd               movsxd   rcx, r13d
0000000142cd8f6a  33d2                 xor      edx, edx
0000000142cd8f6c  4c69c1d0010000       imul     r8, rcx, 0x1d0
0000000142cd8f73  488bc8               mov      rcx, rax
0000000142cd8f76  488be8               mov      rbp, rax
0000000142cd8f79  e8d2592200           call     0x142efe950
0000000142cd8f7e  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cd8f82  488b13               mov      rdx, qword ptr [rbx]
0000000142cd8f85  4c69c1d0010000       imul     r8, rcx, 0x1d0
0000000142cd8f8c  488bcd               mov      rcx, rbp
0000000142cd8f8f  e81c532200           call     0x142efe2b0
0000000142cd8f94  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cd8f98  418d45ff             lea      eax, [r13 - 1]
0000000142cd8f9c  4863d0               movsxd   rdx, eax
0000000142cd8f9f  4c8bc1               mov      r8, rcx
0000000142cd8fa2  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cd8fa5  4c8bf3               mov      r14, rbx
0000000142cd8fa8  483bca               cmp      rcx, rdx
0000000142cd8fab  7d2b                 jge      0x142cd8fd8
0000000142cd8fad  4969c0d0010000       imul     rax, r8, 0x1d0
0000000142cd8fb4  ffc1                 inc      ecx
0000000142cd8fb6  4803c5               add      rax, rbp
0000000142cd8fb9  492bd0               sub      rdx, r8
0000000142cd8fbc  0f1f4000             nop      dword ptr [rax]
0000000142cd8fc0  8908                 mov      dword ptr [rax], ecx
0000000142cd8fc2  488d80d0010000       lea      rax, [rax + 0x1d0]
0000000142cd8fc9  ffc1                 inc      ecx
0000000142cd8fcb  4883ea01             sub      rdx, 1
0000000142cd8fcf  75ef                 jne      0x142cd8fc0
0000000142cd8fd1  4c8db708040000       lea      r14, [rdi + 0x408]
0000000142cd8fd8  4963c5               movsxd   rax, r13d
0000000142cd8fdb  4869c8d0010000       imul     rcx, rax, 0x1d0
0000000142cd8fe2  c7842930feffffffffffff mov      dword ptr [rcx + rbp - 0x1d0], 0xffffffff
0000000142cd8fed  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd8ff0  e80b4ffdff           call     0x142cadf00
0000000142cd8ff5  48892b               mov      qword ptr [rbx], rbp
0000000142cd8ff8  8b6c2470             mov      ebp, dword ptr [rsp + 0x70]
0000000142cd8ffc  44896b0c             mov      dword ptr [rbx + 0xc], r13d
0000000142cd9000  eb03                 jmp      0x142cd9005
0000000142cd9002  4c8bf3               mov      r14, rbx
0000000142cd9005  48635314             movsxd   rdx, dword ptr [rbx + 0x14]
0000000142cd9009  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd900c  4c69c2d0010000       imul     r8, rdx, 0x1d0
0000000142cd9013  428b0401             mov      eax, dword ptr [rcx + r8]
0000000142cd9017  894314               mov      dword ptr [rbx + 0x14], eax
0000000142cd901a  42891401             mov      dword ptr [rcx + r8], edx
0000000142cd901e  8d4a01               lea      ecx, [rdx + 1]
0000000142cd9021  ff4308               inc      dword ptr [rbx + 8]
0000000142cd9024  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000142cd9027  0f4f4b10             cmovg    ecx, dword ptr [rbx + 0x10]
0000000142cd902b  894b10               mov      dword ptr [rbx + 0x10], ecx
0000000142cd902e  8996a8000000         mov      dword ptr [rsi + 0xa8], edx
0000000142cd9034  83faff               cmp      edx, -1
0000000142cd9037  0f8493feffff         je       0x142cd8ed0
0000000142cd903d  498b0e               mov      rcx, qword ptr [r14]
0000000142cd9040  498bd7               mov      rdx, r15
0000000142cd9043  4903c8               add      rcx, r8
0000000142cd9046  e825b10200           call     0x142d04170
0000000142cd904b  e9c8030000           jmp      0x142cd9418
0000000142cd9050  488d9f20040000       lea      rbx, [rdi + 0x420]
0000000142cd9057  837b14ff             cmp      dword ptr [rbx + 0x14], -1
0000000142cd905b  0f85d1000000         jne      0x142cd9132
0000000142cd9061  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cd9064  4c8d0595192a00       lea      r8, [rip + 0x2a1995]
0000000142cd906b  8bc1                 mov      eax, ecx
0000000142cd906d  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd9072  99                   cdq      
0000000142cd9073  2bc2                 sub      eax, edx
0000000142cd9075  ba10000000           mov      edx, 0x10
0000000142cd907a  d1f8                 sar      eax, 1
0000000142cd907c  448d2c08             lea      r13d, [rax + rcx]
0000000142cd9080  b802000000           mov      eax, 2
0000000142cd9085  443be8               cmp      r13d, eax
0000000142cd9088  440f4ce8             cmovl    r13d, eax
0000000142cd908c  4533c9               xor      r9d, r9d
0000000142cd908f  4169cde0020000       imul     ecx, r13d, 0x2e0
0000000142cd9096  e8454efdff           call     0x142cadee0
0000000142cd909b  4963cd               movsxd   rcx, r13d
0000000142cd909e  33d2                 xor      edx, edx
0000000142cd90a0  4c69c1e0020000       imul     r8, rcx, 0x2e0
0000000142cd90a7  488bc8               mov      rcx, rax
0000000142cd90aa  488be8               mov      rbp, rax
0000000142cd90ad  e89e582200           call     0x142efe950
0000000142cd90b2  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cd90b6  488b13               mov      rdx, qword ptr [rbx]
0000000142cd90b9  4c69c1e0020000       imul     r8, rcx, 0x2e0
0000000142cd90c0  488bcd               mov      rcx, rbp
0000000142cd90c3  e8e8512200           call     0x142efe2b0
0000000142cd90c8  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cd90cc  418d45ff             lea      eax, [r13 - 1]
0000000142cd90d0  4863d0               movsxd   rdx, eax
0000000142cd90d3  4c8bc1               mov      r8, rcx
0000000142cd90d6  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cd90d9  4c8bf3               mov      r14, rbx
0000000142cd90dc  483bca               cmp      rcx, rdx
0000000142cd90df  7d27                 jge      0x142cd9108
0000000142cd90e1  4969c0e0020000       imul     rax, r8, 0x2e0
0000000142cd90e8  ffc1                 inc      ecx
0000000142cd90ea  4803c5               add      rax, rbp
0000000142cd90ed  492bd0               sub      rdx, r8
0000000142cd90f0  8908                 mov      dword ptr [rax], ecx
0000000142cd90f2  488d80e0020000       lea      rax, [rax + 0x2e0]
0000000142cd90f9  ffc1                 inc      ecx
0000000142cd90fb  4883ea01             sub      rdx, 1
0000000142cd90ff  75ef                 jne      0x142cd90f0
0000000142cd9101  4c8db720040000       lea      r14, [rdi + 0x420]
0000000142cd9108  4963c5               movsxd   rax, r13d
0000000142cd910b  4869c8e0020000       imul     rcx, rax, 0x2e0
0000000142cd9112  c7842920fdffffffffffff mov      dword ptr [rcx + rbp - 0x2e0], 0xffffffff
0000000142cd911d  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd9120  e8db4dfdff           call     0x142cadf00
0000000142cd9125  48892b               mov      qword ptr [rbx], rbp
0000000142cd9128  8b6c2470             mov      ebp, dword ptr [rsp + 0x70]
0000000142cd912c  44896b0c             mov      dword ptr [rbx + 0xc], r13d
0000000142cd9130  eb03                 jmp      0x142cd9135
0000000142cd9132  4c8bf3               mov      r14, rbx
0000000142cd9135  48635314             movsxd   rdx, dword ptr [rbx + 0x14]
0000000142cd9139  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd913c  4c69c2e0020000       imul     r8, rdx, 0x2e0
0000000142cd9143  418b0408             mov      eax, dword ptr [r8 + rcx]
0000000142cd9147  894314               mov      dword ptr [rbx + 0x14], eax
0000000142cd914a  41891408             mov      dword ptr [r8 + rcx], edx
0000000142cd914e  8d4a01               lea      ecx, [rdx + 1]
0000000142cd9151  ff4308               inc      dword ptr [rbx + 8]
0000000142cd9154  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000142cd9157  0f4f4b10             cmovg    ecx, dword ptr [rbx + 0x10]
0000000142cd915b  894b10               mov      dword ptr [rbx + 0x10], ecx
0000000142cd915e  8996a8000000         mov      dword ptr [rsi + 0xa8], edx
0000000142cd9164  83faff               cmp      edx, -1
0000000142cd9167  0f8463fdffff         je       0x142cd8ed0
0000000142cd916d  498b0e               mov      rcx, qword ptr [r14]
0000000142cd9170  498bd7               mov      rdx, r15
0000000142cd9173  4903c8               add      rcx, r8
0000000142cd9176  e875de0200           call     0x142d06ff0
0000000142cd917b  e998020000           jmp      0x142cd9418
0000000142cd9180  488d9f38040000       lea      rbx, [rdi + 0x438]
0000000142cd9187  837b14ff             cmp      dword ptr [rbx + 0x14], -1
0000000142cd918b  0f85d1000000         jne      0x142cd9262
0000000142cd9191  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cd9194  4c8d0565182a00       lea      r8, [rip + 0x2a1865]
0000000142cd919b  8bc1                 mov      eax, ecx
0000000142cd919d  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd91a2  99                   cdq      
0000000142cd91a3  2bc2                 sub      eax, edx
0000000142cd91a5  ba10000000           mov      edx, 0x10
0000000142cd91aa  d1f8                 sar      eax, 1
0000000142cd91ac  448d2c08             lea      r13d, [rax + rcx]
0000000142cd91b0  b802000000           mov      eax, 2
0000000142cd91b5  443be8               cmp      r13d, eax
0000000142cd91b8  440f4ce8             cmovl    r13d, eax
0000000142cd91bc  4533c9               xor      r9d, r9d
0000000142cd91bf  4169cd10030000       imul     ecx, r13d, 0x310
0000000142cd91c6  e8154dfdff           call     0x142cadee0
0000000142cd91cb  4963cd               movsxd   rcx, r13d
0000000142cd91ce  33d2                 xor      edx, edx
0000000142cd91d0  4c69c110030000       imul     r8, rcx, 0x310
0000000142cd91d7  488bc8               mov      rcx, rax
0000000142cd91da  488be8               mov      rbp, rax
0000000142cd91dd  e86e572200           call     0x142efe950
0000000142cd91e2  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cd91e6  488b13               mov      rdx, qword ptr [rbx]
0000000142cd91e9  4c69c110030000       imul     r8, rcx, 0x310
0000000142cd91f0  488bcd               mov      rcx, rbp
0000000142cd91f3  e8b8502200           call     0x142efe2b0
0000000142cd91f8  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cd91fc  418d45ff             lea      eax, [r13 - 1]
0000000142cd9200  4863d0               movsxd   rdx, eax
0000000142cd9203  4c8bc1               mov      r8, rcx
0000000142cd9206  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cd9209  4c8bf3               mov      r14, rbx
0000000142cd920c  483bca               cmp      rcx, rdx
0000000142cd920f  7d27                 jge      0x142cd9238
0000000142cd9211  4969c010030000       imul     rax, r8, 0x310
0000000142cd9218  ffc1                 inc      ecx
0000000142cd921a  4803c5               add      rax, rbp
0000000142cd921d  492bd0               sub      rdx, r8
0000000142cd9220  8908                 mov      dword ptr [rax], ecx
0000000142cd9222  488d8010030000       lea      rax, [rax + 0x310]
0000000142cd9229  ffc1                 inc      ecx
0000000142cd922b  4883ea01             sub      rdx, 1
0000000142cd922f  75ef                 jne      0x142cd9220
0000000142cd9231  4c8db738040000       lea      r14, [rdi + 0x438]
0000000142cd9238  4963c5               movsxd   rax, r13d
0000000142cd923b  4869c810030000       imul     rcx, rax, 0x310
0000000142cd9242  c78429f0fcffffffffffff mov      dword ptr [rcx + rbp - 0x310], 0xffffffff
0000000142cd924d  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd9250  e8ab4cfdff           call     0x142cadf00
0000000142cd9255  48892b               mov      qword ptr [rbx], rbp
0000000142cd9258  8b6c2470             mov      ebp, dword ptr [rsp + 0x70]
0000000142cd925c  44896b0c             mov      dword ptr [rbx + 0xc], r13d
0000000142cd9260  eb03                 jmp      0x142cd9265
0000000142cd9262  4c8bf3               mov      r14, rbx
0000000142cd9265  48635314             movsxd   rdx, dword ptr [rbx + 0x14]
0000000142cd9269  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd926c  4c69c210030000       imul     r8, rdx, 0x310
0000000142cd9273  418b0408             mov      eax, dword ptr [r8 + rcx]
0000000142cd9277  894314               mov      dword ptr [rbx + 0x14], eax
0000000142cd927a  41891408             mov      dword ptr [r8 + rcx], edx
0000000142cd927e  8d4a01               lea      ecx, [rdx + 1]
0000000142cd9281  ff4308               inc      dword ptr [rbx + 8]
0000000142cd9284  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000142cd9287  0f4f4b10             cmovg    ecx, dword ptr [rbx + 0x10]
0000000142cd928b  894b10               mov      dword ptr [rbx + 0x10], ecx
0000000142cd928e  8996a8000000         mov      dword ptr [rsi + 0xa8], edx
0000000142cd9294  83faff               cmp      edx, -1
0000000142cd9297  0f8433fcffff         je       0x142cd8ed0
0000000142cd929d  498b0e               mov      rcx, qword ptr [r14]
0000000142cd92a0  498bd7               mov      rdx, r15
0000000142cd92a3  4903c8               add      rcx, r8
0000000142cd92a6  e8850f0300           call     0x142d0a230
0000000142cd92ab  e968010000           jmp      0x142cd9418
0000000142cd92b0  488d8f50040000       lea      rcx, [rdi + 0x450]
0000000142cd92b7  e844f6ffff           call     0x142cd8900
0000000142cd92bc  8986a8000000         mov      dword ptr [rsi + 0xa8], eax
0000000142cd92c2  83f8ff               cmp      eax, -1
0000000142cd92c5  0f8405fcffff         je       0x142cd8ed0
0000000142cd92cb  4898                 cdqe     
0000000142cd92cd  498bd7               mov      rdx, r15
0000000142cd92d0  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd92d4  48c1e107             shl      rcx, 7
0000000142cd92d8  48038f50040000       add      rcx, qword ptr [rdi + 0x450]
0000000142cd92df  e83c430300           call     0x142d0d620
0000000142cd92e4  e92f010000           jmp      0x142cd9418
0000000142cd92e9  488d9f68040000       lea      rbx, [rdi + 0x468]
0000000142cd92f0  837b14ff             cmp      dword ptr [rbx + 0x14], -1
0000000142cd92f4  0f85d5000000         jne      0x142cd93cf
0000000142cd92fa  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cd92fd  4c8d05fc162a00       lea      r8, [rip + 0x2a16fc]
0000000142cd9304  8bc1                 mov      eax, ecx
0000000142cd9306  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd930b  99                   cdq      
0000000142cd930c  2bc2                 sub      eax, edx
0000000142cd930e  ba10000000           mov      edx, 0x10
0000000142cd9313  d1f8                 sar      eax, 1
0000000142cd9315  448d2c08             lea      r13d, [rax + rcx]
0000000142cd9319  b802000000           mov      eax, 2
0000000142cd931e  443be8               cmp      r13d, eax
0000000142cd9321  440f4ce8             cmovl    r13d, eax
0000000142cd9325  4533c9               xor      r9d, r9d
0000000142cd9328  418bcd               mov      ecx, r13d
0000000142cd932b  c1e109               shl      ecx, 9
0000000142cd932e  e8ad4bfdff           call     0x142cadee0
0000000142cd9333  4d63c5               movsxd   r8, r13d
0000000142cd9336  33d2                 xor      edx, edx
0000000142cd9338  49c1e009             shl      r8, 9
0000000142cd933c  488bc8               mov      rcx, rax
0000000142cd933f  488be8               mov      rbp, rax
0000000142cd9342  e809562200           call     0x142efe950
0000000142cd9347  4c63430c             movsxd   r8, dword ptr [rbx + 0xc]
0000000142cd934b  488bcd               mov      rcx, rbp
0000000142cd934e  488b13               mov      rdx, qword ptr [rbx]
0000000142cd9351  49c1e009             shl      r8, 9
0000000142cd9355  e8564f2200           call     0x142efe2b0
0000000142cd935a  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cd935e  418d45ff             lea      eax, [r13 - 1]
0000000142cd9362  4863d0               movsxd   rdx, eax
0000000142cd9365  4c8bc1               mov      r8, rcx
0000000142cd9368  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cd936b  4c8bf3               mov      r14, rbx
0000000142cd936e  483bca               cmp      rcx, rdx
0000000142cd9371  7d35                 jge      0x142cd93a8
0000000142cd9373  498bc0               mov      rax, r8
0000000142cd9376  ffc1                 inc      ecx
0000000142cd9378  48c1e009             shl      rax, 9
0000000142cd937c  4803c5               add      rax, rbp
0000000142cd937f  492bd0               sub      rdx, r8
0000000142cd9382  0f1f4000             nop      dword ptr [rax]
0000000142cd9386  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd9390  8908                 mov      dword ptr [rax], ecx
0000000142cd9392  488d8000020000       lea      rax, [rax + 0x200]
0000000142cd9399  ffc1                 inc      ecx
0000000142cd939b  4883ea01             sub      rdx, 1
0000000142cd939f  75ef                 jne      0x142cd9390
0000000142cd93a1  4c8db768040000       lea      r14, [rdi + 0x468]
0000000142cd93a8  4963c5               movsxd   rax, r13d
0000000142cd93ab  48c1e009             shl      rax, 9
0000000142cd93af  c7842800feffffffffffff mov      dword ptr [rax + rbp - 0x200], 0xffffffff
0000000142cd93ba  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd93bd  e83e4bfdff           call     0x142cadf00
0000000142cd93c2  48892b               mov      qword ptr [rbx], rbp
0000000142cd93c5  8b6c2470             mov      ebp, dword ptr [rsp + 0x70]
0000000142cd93c9  44896b0c             mov      dword ptr [rbx + 0xc], r13d
0000000142cd93cd  eb03                 jmp      0x142cd93d2
0000000142cd93cf  4c8bf3               mov      r14, rbx
0000000142cd93d2  48635314             movsxd   rdx, dword ptr [rbx + 0x14]
0000000142cd93d6  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd93d9  4c8bc2               mov      r8, rdx
0000000142cd93dc  49c1e009             shl      r8, 9
0000000142cd93e0  428b0401             mov      eax, dword ptr [rcx + r8]
0000000142cd93e4  894314               mov      dword ptr [rbx + 0x14], eax
0000000142cd93e7  42891401             mov      dword ptr [rcx + r8], edx
0000000142cd93eb  8d4a01               lea      ecx, [rdx + 1]
0000000142cd93ee  ff4308               inc      dword ptr [rbx + 8]
0000000142cd93f1  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000142cd93f4  0f4f4b10             cmovg    ecx, dword ptr [rbx + 0x10]
0000000142cd93f8  894b10               mov      dword ptr [rbx + 0x10], ecx
0000000142cd93fb  8996a8000000         mov      dword ptr [rsi + 0xa8], edx
0000000142cd9401  83faff               cmp      edx, -1
0000000142cd9404  0f84c6faffff         je       0x142cd8ed0
0000000142cd940a  498b0e               mov      rcx, qword ptr [r14]
0000000142cd940d  498bd7               mov      rdx, r15
0000000142cd9410  4903c8               add      rcx, r8
0000000142cd9413  e8b85a0300           call     0x142d0eed0
0000000142cd9418  488b9788020000       mov      rdx, qword ptr [rdi + 0x288]
0000000142cd941f  4863c5               movsxd   rax, ebp
0000000142cd9422  4869e8c0010000       imul     rbp, rax, 0x1c0
0000000142cd9429  4969ccc0010000       imul     rcx, r12, 0x1c0
0000000142cd9430  8b86ac000000         mov      eax, dword ptr [rsi + 0xac]
0000000142cd9436  4803ea               add      rbp, rdx
0000000142cd9439  c786b8000000ffffffff mov      dword ptr [rsi + 0xb8], 0xffffffff
0000000142cd9443  448d0400             lea      r8d, [rax + rax]
0000000142cd9447  8b841160010000       mov      eax, dword ptr [rcx + rdx + 0x160]
0000000142cd944e  8986b4000000         mov      dword ptr [rsi + 0xb4], eax
0000000142cd9454  4489841160010000     mov      dword ptr [rcx + rdx + 0x160], r8d
0000000142cd945c  486386b4000000       movsxd   rax, dword ptr [rsi + 0xb4]
0000000142cd9463  83f8ff               cmp      eax, -1
0000000142cd9466  7427                 je       0x142cd948f
0000000142cd9468  488bd0               mov      rdx, rax
0000000142cd946b  48d1f8               sar      rax, 1
0000000142cd946e  4869c8e0000000       imul     rcx, rax, 0xe0
0000000142cd9475  83e201               and      edx, 1
0000000142cd9478  488d0452             lea      rax, [rdx + rdx*2]
0000000142cd947c  488d0c81             lea      rcx, [rcx + rax*4]
0000000142cd9480  488b8790030000       mov      rax, qword ptr [rdi + 0x390]
0000000142cd9487  44898401b8000000     mov      dword ptr [rcx + rax + 0xb8], r8d
0000000142cd948f  8b86ac000000         mov      eax, dword ptr [rsi + 0xac]
0000000142cd9495  c786c4000000ffffffff mov      dword ptr [rsi + 0xc4], 0xffffffff
0000000142cd949f  448d044501000000     lea      r8d, [rax*2 + 1]
0000000142cd94a7  8b8560010000         mov      eax, dword ptr [rbp + 0x160]
0000000142cd94ad  8986c0000000         mov      dword ptr [rsi + 0xc0], eax
0000000142cd94b3  44898560010000       mov      dword ptr [rbp + 0x160], r8d
0000000142cd94ba  486386c0000000       movsxd   rax, dword ptr [rsi + 0xc0]
0000000142cd94c1  83f8ff               cmp      eax, -1
0000000142cd94c4  7427                 je       0x142cd94ed
0000000142cd94c6  488bd0               mov      rdx, rax
0000000142cd94c9  48d1f8               sar      rax, 1
0000000142cd94cc  4869c8e0000000       imul     rcx, rax, 0xe0
0000000142cd94d3  83e201               and      edx, 1
0000000142cd94d6  488d0452             lea      rax, [rdx + rdx*2]
0000000142cd94da  488d0c81             lea      rcx, [rcx + rax*4]
0000000142cd94de  488b8790030000       mov      rax, qword ptr [rdi + 0x390]
0000000142cd94e5  44898401b8000000     mov      dword ptr [rcx + rax + 0xb8], r8d
0000000142cd94ed  80bed200000000       cmp      byte ptr [rsi + 0xd2], 0
0000000142cd94f4  0f85bc000000         jne      0x142cd95b6
0000000142cd94fa  8bad58010000         mov      ebp, dword ptr [rbp + 0x158]
0000000142cd9500  83fdff               cmp      ebp, -1
0000000142cd9503  0f84ad000000         je       0x142cd95b6
0000000142cd9509  0f1f8000000000       nop      dword ptr [rax]
0000000142cd9510  4863c5               movsxd   rax, ebp
0000000142cd9513  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd9517  488b87b8020000       mov      rax, qword ptr [rdi + 0x2b8]
0000000142cd951e  48c1e106             shl      rcx, 6
0000000142cd9522  448b4c0148           mov      r9d, dword ptr [rcx + rax + 0x48]
0000000142cd9527  4183f9ff             cmp      r9d, -1
0000000142cd952b  746a                 je       0x142cd9597
0000000142cd952d  0f1f00               nop      dword ptr [rax]
0000000142cd9530  4963d1               movsxd   rdx, r9d
0000000142cd9533  488bc2               mov      rax, rdx
0000000142cd9536  83e201               and      edx, 1
0000000142cd9539  48d1f8               sar      rax, 1
0000000142cd953c  4c6bc058             imul     r8, rax, 0x58
0000000142cd9540  488d0452             lea      rax, [rdx + rdx*2]
0000000142cd9544  4c038748030000       add      r8, qword ptr [rdi + 0x348]
0000000142cd954b  418b5c801c           mov      ebx, dword ptr [r8 + rax*4 + 0x1c]
0000000142cd9550  418bc1               mov      eax, r9d
0000000142cd9553  f7d0                 not      eax
0000000142cd9555  83e001               and      eax, 1
0000000142cd9558  488d0440             lea      rax, [rax + rax*2]
0000000142cd955c  49634c8014           movsxd   rcx, dword ptr [r8 + rax*4 + 0x14]
0000000142cd9561  488d0449             lea      rax, [rcx + rcx*2]
0000000142cd9565  488b8fb8020000       mov      rcx, qword ptr [rdi + 0x2b8]
0000000142cd956c  48c1e006             shl      rax, 6
0000000142cd9570  4439640850           cmp      dword ptr [rax + rcx + 0x50], r12d
0000000142cd9575  7518                 jne      0x142cd958f
0000000142cd9577  80bc08b000000001     cmp      byte ptr [rax + rcx + 0xb0], 1
0000000142cd957f  750e                 jne      0x142cd958f
0000000142cd9581  41d1f9               sar      r9d, 1
0000000142cd9584  488bcf               mov      rcx, rdi
0000000142cd9587  418bd1               mov      edx, r9d
0000000142cd958a  e82174feff           call     0x142cc09b0
0000000142cd958f  448bcb               mov      r9d, ebx
0000000142cd9592  83fbff               cmp      ebx, -1
0000000142cd9595  7599                 jne      0x142cd9530
0000000142cd9597  4863c5               movsxd   rax, ebp
0000000142cd959a  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd959e  488b87b8020000       mov      rax, qword ptr [rdi + 0x2b8]
0000000142cd95a5  48c1e106             shl      rcx, 6
0000000142cd95a9  8b6c0154             mov      ebp, dword ptr [rcx + rax + 0x54]
0000000142cd95ad  83fdff               cmp      ebp, -1
0000000142cd95b0  0f855affffff         jne      0x142cd9510
0000000142cd95b6  66ff86d0000000       inc      word ptr [rsi + 0xd0]
0000000142cd95bd  b001                 mov      al, 1
0000000142cd95bf  e90ef9ffff           jmp      0x142cd8ed2
0000000142cd95c4  4e8ccd               mov      rbp, cs
0000000142cd95c7  028a8ccd02be         add      cl, byte ptr [rdx - 0x41fd3274]
0000000142cd95cd  8d                   .byte    0x8d
0000000142cd95ce  cd02                 int      2
0000000142cd95d0  e78e                 out      0x8e, eax
0000000142cd95d2  cd02                 int      2
0000000142cd95d4  1c8f                 sbb      al, 0x8f
0000000142cd95d6  cd02                 int      2
0000000142cd95d8  50                   push     rax
0000000142cd95d9  90                   nop      
0000000142cd95da  cd02                 int      2
0000000142cd95dc  8091cd02b092cd       adc      byte ptr [rcx - 0x6d4ffd33], 0xcd
0000000142cd95e3  02e9                 add      ch, cl
0000000142cd95e5  92                   xchg     edx, eax
0000000142cd95e6  cd02                 int      2
