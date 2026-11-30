; 0x140654070..0x140654252 linear .pdata disassembly
0000000140654070  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000140654075  56                   push     rsi
0000000140654076  57                   push     rdi
0000000140654077  4157                 push     r15
0000000140654079  4883ec20             sub      rsp, 0x20
000000014065407d  488b39               mov      rdi, qword ptr [rcx]
0000000140654080  498bd8               mov      rbx, r8
0000000140654083  4c63fa               movsxd   r15, edx
0000000140654086  488bf1               mov      rsi, rcx
0000000140654089  443b7908             cmp      r15d, dword ptr [rcx + 8]
000000014065408d  7f4b                 jg       0x1406540da
000000014065408f  4d8bcf               mov      r9, r15
0000000140654092  85d2                 test     edx, edx
0000000140654094  7430                 je       0x1406540c6
0000000140654096  66660f1f840000000000 nop      word ptr [rax + rax]
00000001406540a0  488bd3               mov      rdx, rbx
00000001406540a3  488bcf               mov      rcx, rdi
00000001406540a6  488bc3               mov      rax, rbx
00000001406540a9  4c8bc7               mov      r8, rdi
00000001406540ac  4883c320             add      rbx, 0x20
00000001406540b0  4883c720             add      rdi, 0x20
00000001406540b4  0f1002               movups   xmm0, xmmword ptr [rdx]
00000001406540b7  0f1101               movups   xmmword ptr [rcx], xmm0
00000001406540ba  8b4210               mov      eax, dword ptr [rdx + 0x10]
00000001406540bd  894110               mov      dword ptr [rcx + 0x10], eax
00000001406540c0  4983e901             sub      r9, 1
00000001406540c4  75da                 jne      0x1406540a0
00000001406540c6  44897e08             mov      dword ptr [rsi + 8], r15d
00000001406540ca  b001                 mov      al, 1
00000001406540cc  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
00000001406540d1  4883c420             add      rsp, 0x20
00000001406540d5  415f                 pop      r15
00000001406540d7  5f                   pop      rdi
00000001406540d8  5e                   pop      rsi
00000001406540d9  c3                   ret      
00000001406540da  48896c2448           mov      qword ptr [rsp + 0x48], rbp
00000001406540df  4c89742450           mov      qword ptr [rsp + 0x50], r14
00000001406540e4  448b710c             mov      r14d, dword ptr [rcx + 0xc]
00000001406540e8  438d2c36             lea      ebp, [r14 + r14]
00000001406540ec  41c1ee1f             shr      r14d, 0x1f
00000001406540f0  d1fd                 sar      ebp, 1
00000001406540f2  443bfd               cmp      r15d, ebp
00000001406540f5  7e47                 jle      0x14065413e
00000001406540f7  418bd7               mov      edx, r15d
00000001406540fa  488d0d17dc3a03       lea      rcx, [rip + 0x33adc17]
0000000140654101  c1e205               shl      edx, 5
0000000140654104  41b801000000         mov      r8d, 1
000000014065410a  e881f35c01           call     0x141c23490
000000014065410f  4533f6               xor      r14d, r14d
0000000140654112  488bf8               mov      rdi, rax
0000000140654115  4885c0               test     rax, rax
0000000140654118  418bee               mov      ebp, r14d
000000014065411b  410f45ef             cmovne   ebp, r15d
000000014065411f  751d                 jne      0x14065413e
0000000140654121  448b760c             mov      r14d, dword ptr [rsi + 0xc]
0000000140654125  488b3e               mov      rdi, qword ptr [rsi]
0000000140654128  438d2c36             lea      ebp, [r14 + r14]
000000014065412c  41c1ee1f             shr      r14d, 0x1f
0000000140654130  d1fd                 sar      ebp, 1
0000000140654132  4885ff               test     rdi, rdi
0000000140654135  7507                 jne      0x14065413e
0000000140654137  32c0                 xor      al, al
0000000140654139  e9fc000000           jmp      0x14065423a
000000014065413e  4c8b0e               mov      r9, qword ptr [rsi]
0000000140654141  493bf9               cmp      rdi, r9
0000000140654144  0f8589000000         jne      0x1406541d3
000000014065414a  4c635e08             movsxd   r11, dword ptr [rsi + 8]
000000014065414e  4c8bd3               mov      r10, rbx
0000000140654151  4d85db               test     r11, r11
0000000140654154  7430                 je       0x140654186
0000000140654156  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140654160  498bd2               mov      rdx, r10
0000000140654163  498bc9               mov      rcx, r9
0000000140654166  498bc2               mov      rax, r10
0000000140654169  4d8bc1               mov      r8, r9
000000014065416c  4983c220             add      r10, 0x20
0000000140654170  4983c120             add      r9, 0x20
0000000140654174  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000140654177  0f1101               movups   xmmword ptr [rcx], xmm0
000000014065417a  8b4210               mov      eax, dword ptr [rdx + 0x10]
000000014065417d  894110               mov      dword ptr [rcx + 0x10], eax
0000000140654180  4983eb01             sub      r11, 1
0000000140654184  75da                 jne      0x140654160
0000000140654186  48635608             movsxd   rdx, dword ptr [rsi + 8]
000000014065418a  418bc7               mov      eax, r15d
000000014065418d  4c8b06               mov      r8, qword ptr [rsi]
0000000140654190  488bca               mov      rcx, rdx
0000000140654193  2bc2                 sub      eax, edx
0000000140654195  48c1e105             shl      rcx, 5
0000000140654199  4c03c1               add      r8, rcx
000000014065419c  4863d0               movsxd   rdx, eax
000000014065419f  48c1e205             shl      rdx, 5
00000001406541a3  4903d0               add      rdx, r8
00000001406541a6  4c8d0c19             lea      r9, [rcx + rbx]
00000001406541aa  4c3bc2               cmp      r8, rdx
00000001406541ad  7476                 je       0x140654225
00000001406541af  90                   nop      
00000001406541b0  498bc9               mov      rcx, r9
00000001406541b3  498bc1               mov      rax, r9
00000001406541b6  4983c120             add      r9, 0x20
00000001406541ba  0f1001               movups   xmm0, xmmword ptr [rcx]
00000001406541bd  410f1100             movups   xmmword ptr [r8], xmm0
00000001406541c1  8b4110               mov      eax, dword ptr [rcx + 0x10]
00000001406541c4  41894010             mov      dword ptr [r8 + 0x10], eax
00000001406541c8  4983c020             add      r8, 0x20
00000001406541cc  4c3bc2               cmp      r8, rdx
00000001406541cf  75df                 jne      0x1406541b0
00000001406541d1  eb52                 jmp      0x140654225
00000001406541d3  498bd7               mov      rdx, r15
00000001406541d6  48c1e205             shl      rdx, 5
00000001406541da  4803d7               add      rdx, rdi
00000001406541dd  483bfa               cmp      rdi, rdx
00000001406541e0  742b                 je       0x14065420d
00000001406541e2  4c8bc7               mov      r8, rdi
00000001406541e5  4c2bc3               sub      r8, rbx
00000001406541e8  0f1f840000000000     nop      dword ptr [rax + rax]
00000001406541f0  0f1003               movups   xmm0, xmmword ptr [rbx]
00000001406541f3  410f110418           movups   xmmword ptr [r8 + rbx], xmm0
00000001406541f8  8b4310               mov      eax, dword ptr [rbx + 0x10]
00000001406541fb  4189441810           mov      dword ptr [r8 + rbx + 0x10], eax
0000000140654200  488d5b20             lea      rbx, [rbx + 0x20]
0000000140654204  498d0418             lea      rax, [r8 + rbx]
0000000140654208  483bc2               cmp      rax, rdx
000000014065420b  75e3                 jne      0x1406541f0
000000014065420d  837e0c00             cmp      dword ptr [rsi + 0xc], 0
0000000140654211  7c0f                 jl       0x140654222
0000000140654213  488b16               mov      rdx, qword ptr [rsi]
0000000140654216  488d0dfbda3a03       lea      rcx, [rip + 0x33adafb]
000000014065421d  e86e3ff2ff           call     0x140578190
0000000140654222  48893e               mov      qword ptr [rsi], rdi
0000000140654225  41c1e61f             shl      r14d, 0x1f
0000000140654229  0fbaf51f             btr      ebp, 0x1f
000000014065422d  440bf5               or       r14d, ebp
0000000140654230  44897e08             mov      dword ptr [rsi + 8], r15d
0000000140654234  4489760c             mov      dword ptr [rsi + 0xc], r14d
0000000140654238  b001                 mov      al, 1
000000014065423a  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
000000014065423f  4c8b742450           mov      r14, qword ptr [rsp + 0x50]
0000000140654244  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140654249  4883c420             add      rsp, 0x20
000000014065424d  415f                 pop      r15
000000014065424f  5f                   pop      rdi
0000000140654250  5e                   pop      rsi
0000000140654251  c3                   ret      
