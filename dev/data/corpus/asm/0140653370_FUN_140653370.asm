; 0x140653370..0x14065348f linear .pdata disassembly
0000000140653370  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140653375  4889742418           mov      qword ptr [rsp + 0x18], rsi
000000014065337a  57                   push     rdi
000000014065337b  4156                 push     r14
000000014065337d  4157                 push     r15
000000014065337f  4883ec20             sub      rsp, 0x20
0000000140653383  448b7108             mov      r14d, dword ptr [rcx + 8]
0000000140653387  488bd9               mov      rbx, rcx
000000014065338a  8b490c               mov      ecx, dword ptr [rcx + 0xc]
000000014065338d  41ffc6               inc      r14d
0000000140653390  03c9                 add      ecx, ecx
0000000140653392  d1f9                 sar      ecx, 1
0000000140653394  443bf1               cmp      r14d, ecx
0000000140653397  0f8ea3000000         jle      0x140653440
000000014065339d  85c9                 test     ecx, ecx
000000014065339f  7410                 je       0x1406533b1
00000001406533a1  8bc1                 mov      eax, ecx
00000001406533a3  d1f8                 sar      eax, 1
00000001406533a5  03c8                 add      ecx, eax
00000001406533a7  413bce               cmp      ecx, r14d
00000001406533aa  410f4cce             cmovl    ecx, r14d
00000001406533ae  448bf1               mov      r14d, ecx
00000001406533b1  438d1476             lea      edx, [r14 + r14*2]
00000001406533b5  41b801000000         mov      r8d, 1
00000001406533bb  c1e202               shl      edx, 2
00000001406533be  488d0d53e93a03       lea      rcx, [rip + 0x33ae953]
00000001406533c5  e8c6005d01           call     0x141c23490
00000001406533ca  33ff                 xor      edi, edi
00000001406533cc  488bc8               mov      rcx, rax
00000001406533cf  4885c0               test     rax, rax
00000001406533d2  8bf7                 mov      esi, edi
00000001406533d4  410f45f6             cmovne   esi, r14d
00000001406533d8  7517                 jne      0x1406533f1
00000001406533da  8b7b0c               mov      edi, dword ptr [rbx + 0xc]
00000001406533dd  488b0b               mov      rcx, qword ptr [rbx]
00000001406533e0  8d343f               lea      esi, [rdi + rdi]
00000001406533e3  c1ef1f               shr      edi, 0x1f
00000001406533e6  d1fe                 sar      esi, 1
00000001406533e8  4885c9               test     rcx, rcx
00000001406533eb  0f8488000000         je       0x140653479
00000001406533f1  488b13               mov      rdx, qword ptr [rbx]
00000001406533f4  48896c2440           mov      qword ptr [rsp + 0x40], rbp
00000001406533f9  8b6b08               mov      ebp, dword ptr [rbx + 8]
00000001406533fc  3bf5                 cmp      esi, ebp
00000001406533fe  0f4cee               cmovl    ebp, esi
0000000140653401  4863c5               movsxd   rax, ebp
0000000140653404  4c8d0440             lea      r8, [rax + rax*2]
0000000140653408  49c1e002             shl      r8, 2
000000014065340c  e89fae8a02           call     0x142efe2b0
0000000140653411  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000140653415  4c8bf0               mov      r14, rax
0000000140653418  7c0f                 jl       0x140653429
000000014065341a  488b13               mov      rdx, qword ptr [rbx]
000000014065341d  488d0df4e83a03       lea      rcx, [rip + 0x33ae8f4]
0000000140653424  e8674df2ff           call     0x140578190
0000000140653429  c1e71f               shl      edi, 0x1f
000000014065342c  0fbaf61f             btr      esi, 0x1f
0000000140653430  0bfe                 or       edi, esi
0000000140653432  896b08               mov      dword ptr [rbx + 8], ebp
0000000140653435  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
000000014065343a  897b0c               mov      dword ptr [rbx + 0xc], edi
000000014065343d  4c8933               mov      qword ptr [rbx], r14
0000000140653440  48634308             movsxd   rax, dword ptr [rbx + 8]
0000000140653444  4c8d4308             lea      r8, [rbx + 8]
0000000140653448  488d0c40             lea      rcx, [rax + rax*2]
000000014065344c  488b03               mov      rax, qword ptr [rbx]
000000014065344f  488d1488             lea      rdx, [rax + rcx*4]
0000000140653453  33c0                 xor      eax, eax
0000000140653455  488902               mov      qword ptr [rdx], rax
0000000140653458  894208               mov      dword ptr [rdx + 8], eax
000000014065345b  8b05874cb303         mov      eax, dword ptr [rip + 0x3b34c87]
0000000140653461  8902                 mov      dword ptr [rdx], eax
0000000140653463  496308               movsxd   rcx, dword ptr [r8]
0000000140653466  8d4101               lea      eax, [rcx + 1]
0000000140653469  418900               mov      dword ptr [r8], eax
000000014065346c  488d0c49             lea      rcx, [rcx + rcx*2]
0000000140653470  488b03               mov      rax, qword ptr [rbx]
0000000140653473  488d0488             lea      rax, [rax + rcx*4]
0000000140653477  eb02                 jmp      0x14065347b
0000000140653479  33c0                 xor      eax, eax
000000014065347b  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140653480  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140653485  4883c420             add      rsp, 0x20
0000000140653489  415f                 pop      r15
000000014065348b  415e                 pop      r14
000000014065348d  5f                   pop      rdi
000000014065348e  c3                   ret      
