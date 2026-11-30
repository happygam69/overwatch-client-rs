; 0x140ca6f30..0x140ca701e linear .pdata disassembly
0000000140ca6f30  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca6f35  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140ca6f3a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000140ca6f3f  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140ca6f47  488bd9               mov      rbx, rcx
0000000140ca6f4a  7445                 je       0x140ca6f91
0000000140ca6f4c  448b9198060000       mov      r10d, dword ptr [rcx + 0x698]
0000000140ca6f53  33c0                 xor      eax, eax
0000000140ca6f55  448b4a10             mov      r9d, dword ptr [rdx + 0x10]
0000000140ca6f59  4585d2               test     r10d, r10d
0000000140ca6f5c  7e33                 jle      0x140ca6f91
0000000140ca6f5e  4c8b9990060000       mov      r11, qword ptr [rcx + 0x690]
0000000140ca6f65  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140ca6f70  4863c8               movsxd   rcx, eax
0000000140ca6f73  4c8d0449             lea      r8, [rcx + rcx*2]
0000000140ca6f77  49c1e004             shl      r8, 4
0000000140ca6f7b  4d03c3               add      r8, r11
0000000140ca6f7e  453b481c             cmp      r9d, dword ptr [r8 + 0x1c]
0000000140ca6f82  7206                 jb       0x140ca6f8a
0000000140ca6f84  453b4820             cmp      r9d, dword ptr [r8 + 0x20]
0000000140ca6f88  7219                 jb       0x140ca6fa3
0000000140ca6f8a  ffc0                 inc      eax
0000000140ca6f8c  413bc2               cmp      eax, r10d
0000000140ca6f8f  7cdf                 jl       0x140ca6f70
0000000140ca6f91  33c0                 xor      eax, eax
0000000140ca6f93  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca6f98  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000140ca6f9d  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000140ca6fa2  c3                   ret      
0000000140ca6fa3  4d85c0               test     r8, r8
0000000140ca6fa6  74e9                 je       0x140ca6f91
0000000140ca6fa8  8b3a                 mov      edi, dword ptr [rdx]
0000000140ca6faa  660f1f440000         nop      word ptr [rax + rax]
0000000140ca6fb0  41397808             cmp      dword ptr [r8 + 8], edi
0000000140ca6fb4  750a                 jne      0x140ca6fc0
0000000140ca6fb6  488b4a08             mov      rcx, qword ptr [rdx + 8]
0000000140ca6fba  49394810             cmp      qword ptr [r8 + 0x10], rcx
0000000140ca6fbe  744a                 je       0x140ca700a
0000000140ca6fc0  ffc0                 inc      eax
0000000140ca6fc2  413bc2               cmp      eax, r10d
0000000140ca6fc5  7dca                 jge      0x140ca6f91
0000000140ca6fc7  4c8b9b90060000       mov      r11, qword ptr [rbx + 0x690]
0000000140ca6fce  6690                 nop      
0000000140ca6fd0  4863c8               movsxd   rcx, eax
0000000140ca6fd3  4c8d0449             lea      r8, [rcx + rcx*2]
0000000140ca6fd7  49c1e004             shl      r8, 4
0000000140ca6fdb  4d03c3               add      r8, r11
0000000140ca6fde  453b481c             cmp      r9d, dword ptr [r8 + 0x1c]
0000000140ca6fe2  7206                 jb       0x140ca6fea
0000000140ca6fe4  453b4820             cmp      r9d, dword ptr [r8 + 0x20]
0000000140ca6fe8  7219                 jb       0x140ca7003
0000000140ca6fea  ffc0                 inc      eax
0000000140ca6fec  413bc2               cmp      eax, r10d
0000000140ca6fef  7cdf                 jl       0x140ca6fd0
0000000140ca6ff1  33c0                 xor      eax, eax
0000000140ca6ff3  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca6ff8  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000140ca6ffd  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000140ca7002  c3                   ret      
0000000140ca7003  4d85c0               test     r8, r8
0000000140ca7006  7489                 je       0x140ca6f91
0000000140ca7008  eba6                 jmp      0x140ca6fb0
0000000140ca700a  498b4028             mov      rax, qword ptr [r8 + 0x28]
0000000140ca700e  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca7013  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000140ca7018  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000140ca701d  c3                   ret      
