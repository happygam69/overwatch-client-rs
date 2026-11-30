; 0x140caebb0..0x140caec21 linear .pdata disassembly
0000000140caebb0  4883ec08             sub      rsp, 8
0000000140caebb4  448b89c8040000       mov      r9d, dword ptr [rcx + 0x4c8]
0000000140caebbb  33c0                 xor      eax, eax
0000000140caebbd  4c8bd1               mov      r10, rcx
0000000140caebc0  4585c9               test     r9d, r9d
0000000140caebc3  7e57                 jle      0x140caec1c
0000000140caebc5  48891c24             mov      qword ptr [rsp], rbx
0000000140caebc9  448bc0               mov      r8d, eax
0000000140caebcc  0f1f4000             nop      dword ptr [rax]
0000000140caebd0  498b9ac0040000       mov      rbx, qword ptr [r10 + 0x4c0]
0000000140caebd7  4d63d9               movsxd   r11, r9d
0000000140caebda  4139541808           cmp      dword ptr [r8 + rbx + 8], edx
0000000140caebdf  752c                 jne      0x140caec0d
0000000140caebe1  418d4bff             lea      ecx, [r11 - 1]
0000000140caebe5  3bc1                 cmp      eax, ecx
0000000140caebe7  7410                 je       0x140caebf9
0000000140caebe9  498bcb               mov      rcx, r11
0000000140caebec  4803c9               add      rcx, rcx
0000000140caebef  0f1044cbf0           movups   xmm0, xmmword ptr [rbx + rcx*8 - 0x10]
0000000140caebf4  410f110418           movups   xmmword ptr [r8 + rbx], xmm0
0000000140caebf9  41ff8ac8040000       dec      dword ptr [r10 + 0x4c8]
0000000140caec00  ffc8                 dec      eax
0000000140caec02  458b8ac8040000       mov      r9d, dword ptr [r10 + 0x4c8]
0000000140caec09  4983e810             sub      r8, 0x10
0000000140caec0d  ffc0                 inc      eax
0000000140caec0f  4983c010             add      r8, 0x10
0000000140caec13  413bc1               cmp      eax, r9d
0000000140caec16  7cb8                 jl       0x140caebd0
0000000140caec18  488b1c24             mov      rbx, qword ptr [rsp]
0000000140caec1c  4883c408             add      rsp, 8
0000000140caec20  c3                   ret      
