; 0x142464340..0x1424643f3 linear .pdata disassembly
0000000142464340  4883ec08             sub      rsp, 8
0000000142464344  448b4908             mov      r9d, dword ptr [rcx + 8]
0000000142464348  4c8bd9               mov      r11, rcx
000000014246434b  4183f940             cmp      r9d, 0x40
000000014246434f  760a                 jbe      0x14246435b
0000000142464351  b803000000           mov      eax, 3
0000000142464356  4883c408             add      rsp, 8
000000014246435a  c3                   ret      
000000014246435b  4c8b5110             mov      r10, qword ptr [rcx + 0x10]
000000014246435f  48891c24             mov      qword ptr [rsp], rbx
0000000142464363  488b5918             mov      rbx, qword ptr [rcx + 0x18]
0000000142464367  488d4308             lea      rax, [rbx + 8]
000000014246436b  4c3bd0               cmp      r10, rax
000000014246436e  7227                 jb       0x142464397
0000000142464370  488b1c24             mov      rbx, qword ptr [rsp]
0000000142464374  498bc1               mov      rax, r9
0000000142464377  48c1e803             shr      rax, 3
000000014246437b  4183e107             and      r9d, 7
000000014246437f  4c2bd0               sub      r10, rax
0000000142464382  44894908             mov      dword ptr [rcx + 8], r9d
0000000142464386  4c895110             mov      qword ptr [rcx + 0x10], r10
000000014246438a  498b02               mov      rax, qword ptr [r10]
000000014246438d  488901               mov      qword ptr [rcx], rax
0000000142464390  33c0                 xor      eax, eax
0000000142464392  4883c408             add      rsp, 8
0000000142464396  c3                   ret      
0000000142464397  4c3bd3               cmp      r10, rbx
000000014246439a  7512                 jne      0x1424643ae
000000014246439c  488b1c24             mov      rbx, qword ptr [rsp]
00000001424643a0  4183f940             cmp      r9d, 0x40
00000001424643a4  1bc0                 sbb      eax, eax
00000001424643a6  83c002               add      eax, 2
00000001424643a9  4883c408             add      rsp, 8
00000001424643ad  c3                   ret      
00000001424643ae  33c0                 xor      eax, eax
00000001424643b0  458bc1               mov      r8d, r9d
00000001424643b3  41c1e803             shr      r8d, 3
00000001424643b7  418bca               mov      ecx, r10d
00000001424643ba  498bd2               mov      rdx, r10
00000001424643bd  492bd0               sub      rdx, r8
00000001424643c0  483bd3               cmp      rdx, rbx
00000001424643c3  0f92c0               setb     al
00000001424643c6  2bcb                 sub      ecx, ebx
00000001424643c8  483bd3               cmp      rdx, rbx
00000001424643cb  488b1c24             mov      rbx, qword ptr [rsp]
00000001424643cf  410f43c8             cmovae   ecx, r8d
00000001424643d3  4c2bd1               sub      r10, rcx
00000001424643d6  4d895310             mov      qword ptr [r11 + 0x10], r10
00000001424643da  8d0ccd00000000       lea      ecx, [rcx*8]
00000001424643e1  442bc9               sub      r9d, ecx
00000001424643e4  45894b08             mov      dword ptr [r11 + 8], r9d
00000001424643e8  498b0a               mov      rcx, qword ptr [r10]
00000001424643eb  49890b               mov      qword ptr [r11], rcx
00000001424643ee  4883c408             add      rsp, 8
00000001424643f2  c3                   ret      
