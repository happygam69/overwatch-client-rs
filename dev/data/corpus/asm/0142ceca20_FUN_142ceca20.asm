; 0x142ceca20..0x142ceca7a linear .pdata disassembly
0000000142ceca20  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ceca25  4c8b5a10             mov      r11, qword ptr [rdx + 0x10]
0000000142ceca29  4c8bd2               mov      r10, rdx
0000000142ceca2c  488b5910             mov      rbx, qword ptr [rcx + 0x10]
0000000142ceca30  498bc3               mov      rax, r11
0000000142ceca33  48f76908             imul     qword ptr [rcx + 8]
0000000142ceca37  4c8bc8               mov      r9, rax
0000000142ceca3a  4c8bc2               mov      r8, rdx
0000000142ceca3d  488bc3               mov      rax, rbx
0000000142ceca40  49f76a08             imul     qword ptr [r10 + 8]
0000000142ceca44  4c3bc2               cmp      r8, rdx
0000000142ceca47  7529                 jne      0x142ceca72
0000000142ceca49  4c3bc8               cmp      r9, rax
0000000142ceca4c  7524                 jne      0x142ceca72
0000000142ceca4e  498bc3               mov      rax, r11
0000000142ceca51  48f729               imul     qword ptr [rcx]
0000000142ceca54  4c8bc0               mov      r8, rax
0000000142ceca57  488bca               mov      rcx, rdx
0000000142ceca5a  488bc3               mov      rax, rbx
0000000142ceca5d  49f72a               imul     qword ptr [r10]
0000000142ceca60  483bca               cmp      rcx, rdx
0000000142ceca63  750d                 jne      0x142ceca72
0000000142ceca65  4c3bc0               cmp      r8, rax
0000000142ceca68  7508                 jne      0x142ceca72
0000000142ceca6a  b001                 mov      al, 1
0000000142ceca6c  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ceca71  c3                   ret      
0000000142ceca72  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ceca77  32c0                 xor      al, al
0000000142ceca79  c3                   ret      
