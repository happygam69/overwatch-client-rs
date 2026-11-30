; 0x142cdb1e0..0x142cdb2b1 linear .pdata disassembly
0000000142cdb1e0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cdb1e5  488bc1               mov      rax, rcx
0000000142cdb1e8  488bda               mov      rbx, rdx
0000000142cdb1eb  48c1e830             shr      rax, 0x30
0000000142cdb1ef  baff3f0000           mov      edx, 0x3fff
0000000142cdb1f4  4d8bd1               mov      r10, r9
0000000142cdb1f7  4d8bd8               mov      r11, r8
0000000142cdb1fa  663bd0               cmp      dx, ax
0000000142cdb1fd  0f86a8000000         jbe      0x142cdb2ab
0000000142cdb203  83f9ff               cmp      ecx, -1
0000000142cdb206  0f849f000000         je       0x142cdb2ab
0000000142cdb20c  4c8bc8               mov      r9, rax
0000000142cdb20f  488b05aa595c01       mov      rax, qword ptr [rip + 0x15c59aa]
0000000142cdb216  4e8b04c8             mov      r8, qword ptr [rax + r9*8]
0000000142cdb21a  48b84ea0b22b7764d94c movabs   rax, 0x4cd964772bb2a04e
0000000142cdb224  4c2bc0               sub      r8, rax
0000000142cdb227  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cdb231  4c33c0               xor      r8, rax
0000000142cdb234  7475                 je       0x142cdb2ab
0000000142cdb236  85c9                 test     ecx, ecx
0000000142cdb238  7871                 js       0x142cdb2ab
0000000142cdb23a  413b889c030000       cmp      ecx, dword ptr [r8 + 0x39c]
0000000142cdb241  7d68                 jge      0x142cdb2ab
0000000142cdb243  4863c1               movsxd   rax, ecx
0000000142cdb246  4869d0e0000000       imul     rdx, rax, 0xe0
0000000142cdb24d  498b8090030000       mov      rax, qword ptr [r8 + 0x390]
0000000142cdb254  398c02ac000000       cmp      dword ptr [rdx + rax + 0xac], ecx
0000000142cdb25b  754e                 jne      0x142cdb2ab
0000000142cdb25d  48c1e920             shr      rcx, 0x20
0000000142cdb261  663b8c02d0000000     cmp      cx, word ptr [rdx + rax + 0xd0]
0000000142cdb269  7540                 jne      0x142cdb2ab
0000000142cdb26b  80bc02a400000009     cmp      byte ptr [rdx + rax + 0xa4], 9
0000000142cdb273  7536                 jne      0x142cdb2ab
0000000142cdb275  48639402a8000000     movsxd   rdx, dword ptr [rdx + rax + 0xa8]
0000000142cdb27d  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cdb280  410f100b             movups   xmm1, xmmword ptr [r11]
0000000142cdb284  488b442428           mov      rax, qword ptr [rsp + 0x28]
0000000142cdb289  48c1e209             shl      rdx, 9
0000000142cdb28d  49039068040000       add      rdx, qword ptr [r8 + 0x468]
0000000142cdb294  0f114210             movups   xmmword ptr [rdx + 0x10], xmm0
0000000142cdb298  410f1002             movups   xmm0, xmmword ptr [r10]
0000000142cdb29c  0f114a20             movups   xmmword ptr [rdx + 0x20], xmm1
0000000142cdb2a0  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cdb2a3  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cdb2a7  0f114a40             movups   xmmword ptr [rdx + 0x40], xmm1
0000000142cdb2ab  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cdb2b0  c3                   ret      
