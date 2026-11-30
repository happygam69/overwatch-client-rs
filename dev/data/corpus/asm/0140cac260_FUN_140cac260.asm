; 0x140cac260..0x140cac2df linear .pdata disassembly
0000000140cac260  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cac265  448b9914040000       mov      r11d, dword ptr [rcx + 0x414]
0000000140cac26c  8bda                 mov      ebx, edx
0000000140cac26e  4c8bc9               mov      r9, rcx
0000000140cac271  4585db               test     r11d, r11d
0000000140cac274  7461                 je       0x140cac2d7
0000000140cac276  448b9110040000       mov      r10d, dword ptr [rcx + 0x410]
0000000140cac27d  33c0                 xor      eax, eax
0000000140cac27f  418bca               mov      ecx, r10d
0000000140cac282  4585d2               test     r10d, r10d
0000000140cac285  7912                 jns      0x140cac299
0000000140cac287  418b9100040000       mov      edx, dword ptr [r9 + 0x400]
0000000140cac28e  443bda               cmp      r11d, edx
0000000140cac291  7d04                 jge      0x140cac297
0000000140cac293  8bc8                 mov      ecx, eax
0000000140cac295  eb0c                 jmp      0x140cac2a3
0000000140cac297  03ca                 add      ecx, edx
0000000140cac299  4863c9               movsxd   rcx, ecx
0000000140cac29c  48c1e104             shl      rcx, 4
0000000140cac2a0  4903c9               add      rcx, r9
0000000140cac2a3  3b5908               cmp      ebx, dword ptr [rcx + 8]
0000000140cac2a6  772f                 ja       0x140cac2d7
0000000140cac2a8  452bd3               sub      r10d, r11d
0000000140cac2ab  418d4a01             lea      ecx, [r10 + 1]
0000000140cac2af  85c9                 test     ecx, ecx
0000000140cac2b1  790e                 jns      0x140cac2c1
0000000140cac2b3  418b9100040000       mov      edx, dword ptr [r9 + 0x400]
0000000140cac2ba  443bda               cmp      r11d, edx
0000000140cac2bd  7c0c                 jl       0x140cac2cb
0000000140cac2bf  03ca                 add      ecx, edx
0000000140cac2c1  4863c1               movsxd   rax, ecx
0000000140cac2c4  48c1e004             shl      rax, 4
0000000140cac2c8  4903c1               add      rax, r9
0000000140cac2cb  3b5808               cmp      ebx, dword ptr [rax + 8]
0000000140cac2ce  0f93c0               setae    al
0000000140cac2d1  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cac2d6  c3                   ret      
0000000140cac2d7  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cac2dc  32c0                 xor      al, al
0000000140cac2de  c3                   ret      
