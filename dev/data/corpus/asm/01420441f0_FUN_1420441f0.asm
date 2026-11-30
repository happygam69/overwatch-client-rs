; 0x1420441f0..0x1420442c0 linear .pdata disassembly
00000001420441f0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420441f5  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001420441fa  48897c2418           mov      qword ptr [rsp + 0x18], rdi
00000001420441ff  4156                 push     r14
0000000142044201  4883ec20             sub      rsp, 0x20
0000000142044205  4c8b1d9ca81502       mov      r11, qword ptr [rip + 0x215a89c]
000000014204420c  33c0                 xor      eax, eax
000000014204420e  498bf1               mov      rsi, r9
0000000142044211  4d8bf0               mov      r14, r8
0000000142044214  8bda                 mov      ebx, edx
0000000142044216  413913               cmp      dword ptr [r11], edx
0000000142044219  7717                 ja       0x142044232
000000014204421b  458b13               mov      r10d, dword ptr [r11]
000000014204421e  8bd0                 mov      edx, eax
0000000142044220  443bd3               cmp      r10d, ebx
0000000142044223  7428                 je       0x14204424d
0000000142044225  ffc0                 inc      eax
0000000142044227  8bd0                 mov      edx, eax
0000000142044229  458b1483             mov      r10d, dword ptr [r11 + rax*4]
000000014204422d  443bd3               cmp      r10d, ebx
0000000142044230  76f1                 jbe      0x142044223
0000000142044232  b806000000           mov      eax, 6
0000000142044237  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204423c  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142044241  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142044246  4883c420             add      rsp, 0x20
000000014204424a  415e                 pop      r14
000000014204424c  c3                   ret      
000000014204424d  488b055ca81502       mov      rax, qword ptr [rip + 0x215a85c]
0000000142044254  0fb63c02             movzx    edi, byte ptr [rdx + rax]
0000000142044258  4022b9b0050000       and      dil, byte ptr [rcx + 0x5b0]
000000014204425f  40f6c701             test     dil, 1
0000000142044263  7429                 je       0x14204428e
0000000142044265  488b0d2ca81502       mov      rcx, qword ptr [rip + 0x215a82c]
000000014204426c  4d8bce               mov      r9, r14
000000014204426f  488b542450           mov      rdx, qword ptr [rsp + 0x50]
0000000142044274  448bc3               mov      r8d, ebx
0000000142044277  488b01               mov      rax, qword ptr [rcx]
000000014204427a  ff5008               call     qword ptr [rax + 8]
000000014204427d  83f803               cmp      eax, 3
0000000142044280  7f0c                 jg       0x14204428e
0000000142044282  488b0d0fa81502       mov      rcx, qword ptr [rip + 0x215a80f]
0000000142044289  48890e               mov      qword ptr [rsi], rcx
000000014204428c  eba9                 jmp      0x142044237
000000014204428e  40f6c702             test     dil, 2
0000000142044292  749e                 je       0x142044232
0000000142044294  488b0d05a81502       mov      rcx, qword ptr [rip + 0x215a805]
000000014204429b  4d8bce               mov      r9, r14
000000014204429e  488b542450           mov      rdx, qword ptr [rsp + 0x50]
00000001420442a3  448bc3               mov      r8d, ebx
00000001420442a6  488b01               mov      rax, qword ptr [rcx]
00000001420442a9  ff5008               call     qword ptr [rax + 8]
00000001420442ac  83f803               cmp      eax, 3
00000001420442af  7f81                 jg       0x142044232
00000001420442b1  488b0de8a71502       mov      rcx, qword ptr [rip + 0x215a7e8]
00000001420442b8  48890e               mov      qword ptr [rsi], rcx
00000001420442bb  e977ffffff           jmp      0x142044237
