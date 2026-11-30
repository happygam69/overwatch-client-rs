; 0x140caec30..0x140caeca1 linear .pdata disassembly
0000000140caec30  4883ec08             sub      rsp, 8
0000000140caec34  448b89f8040000       mov      r9d, dword ptr [rcx + 0x4f8]
0000000140caec3b  33c0                 xor      eax, eax
0000000140caec3d  4c8bd1               mov      r10, rcx
0000000140caec40  4585c9               test     r9d, r9d
0000000140caec43  7e57                 jle      0x140caec9c
0000000140caec45  48891c24             mov      qword ptr [rsp], rbx
0000000140caec49  448bc0               mov      r8d, eax
0000000140caec4c  0f1f4000             nop      dword ptr [rax]
0000000140caec50  498b9af0040000       mov      rbx, qword ptr [r10 + 0x4f0]
0000000140caec57  4d63d9               movsxd   r11, r9d
0000000140caec5a  4139541808           cmp      dword ptr [r8 + rbx + 8], edx
0000000140caec5f  752c                 jne      0x140caec8d
0000000140caec61  418d4bff             lea      ecx, [r11 - 1]
0000000140caec65  3bc1                 cmp      eax, ecx
0000000140caec67  7410                 je       0x140caec79
0000000140caec69  498bcb               mov      rcx, r11
0000000140caec6c  4803c9               add      rcx, rcx
0000000140caec6f  0f1044cbf0           movups   xmm0, xmmword ptr [rbx + rcx*8 - 0x10]
0000000140caec74  410f110418           movups   xmmword ptr [r8 + rbx], xmm0
0000000140caec79  41ff8af8040000       dec      dword ptr [r10 + 0x4f8]
0000000140caec80  ffc8                 dec      eax
0000000140caec82  458b8af8040000       mov      r9d, dword ptr [r10 + 0x4f8]
0000000140caec89  4983e810             sub      r8, 0x10
0000000140caec8d  ffc0                 inc      eax
0000000140caec8f  4983c010             add      r8, 0x10
0000000140caec93  413bc1               cmp      eax, r9d
0000000140caec96  7cb8                 jl       0x140caec50
0000000140caec98  488b1c24             mov      rbx, qword ptr [rsp]
0000000140caec9c  4883c408             add      rsp, 8
0000000140caeca0  c3                   ret      
