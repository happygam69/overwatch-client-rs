; 0x141febe90..0x141fec0bd linear .pdata disassembly
0000000141febe90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141febe95  57                   push     rdi
0000000141febe96  4883ec20             sub      rsp, 0x20
0000000141febe9a  8b4110               mov      eax, dword ptr [rcx + 0x10]
0000000141febe9d  8bda                 mov      ebx, edx
0000000141febe9f  488bf9               mov      rdi, rcx
0000000141febea2  90                   nop      
0000000141febea3  83f806               cmp      eax, 6
0000000141febea6  0f848d010000         je       0x141fec039
0000000141febeac  83f808               cmp      eax, 8
0000000141febeaf  0f8425010000         je       0x141febfda
0000000141febeb5  83f80b               cmp      eax, 0xb
0000000141febeb8  747b                 je       0x141febf35
0000000141febeba  83f80d               cmp      eax, 0xd
0000000141febebd  0f85e0010000         jne      0x141fec0a3
0000000141febec3  8bca                 mov      ecx, edx
0000000141febec5  e89668ffff           call     0x141fe2760
0000000141febeca  803d5233a90100       cmp      byte ptr [rip + 0x1a93352], 0
0000000141febed1  4c8bc8               mov      r9, rax
0000000141febed4  7448                 je       0x141febf1e
0000000141febed6  33d2                 xor      edx, edx
0000000141febed8  f7053e33a901ffffff00 test     dword ptr [rip + 0x1a9333e], 0xffffff
0000000141febee2  7633                 jbe      0x141febf17
0000000141febee4  4c8d05154101fe       lea      r8, [rip - 0x1febeeb]
0000000141febeeb  0f1f440000           nop      dword ptr [rax + rax]
0000000141febef0  8bc2                 mov      eax, edx
0000000141febef2  83e007               and      eax, 7
0000000141febef5  420fb6840018f2a703   movzx    eax, byte ptr [rax + r8 + 0x3a7f218]
0000000141febefe  4230840224f2a703     xor      byte ptr [rdx + r8 + 0x3a7f224], al
0000000141febf06  ffc2                 inc      edx
0000000141febf08  8b051233a901         mov      eax, dword ptr [rip + 0x1a93312]
0000000141febf0e  25ffffff00           and      eax, 0xffffff
0000000141febf13  3bd0                 cmp      edx, eax
0000000141febf15  72d9                 jb       0x141febef0
0000000141febf17  c6050533a90100       mov      byte ptr [rip + 0x1a93305], 0
0000000141febf1e  4d8bc1               mov      r8, r9
0000000141febf21  488d15fc32a901       lea      rdx, [rip + 0x1a932fc]
0000000141febf28  488bcf               mov      rcx, rdi
0000000141febf2b  e800e4dbff           call     0x141daa330
0000000141febf30  e96e010000           jmp      0x141fec0a3
0000000141febf35  83fb04               cmp      ebx, 4
0000000141febf38  7538                 jne      0x141febf72
0000000141febf3a  488b0d37541502       mov      rcx, qword ptr [rip + 0x2155437]
0000000141febf41  4885c9               test     rcx, rcx
0000000141febf44  742c                 je       0x141febf72
0000000141febf46  488b01               mov      rax, qword ptr [rcx]
0000000141febf49  4c8d0d1812f900       lea      r9, [rip + 0xf91218]
0000000141febf50  448b051d541502       mov      r8d, dword ptr [rip + 0x215541d]
0000000141febf57  8b1523541502         mov      edx, dword ptr [rip + 0x2155423]
0000000141febf5d  ff5078               call     qword ptr [rax + 0x78]
0000000141febf60  33d2                 xor      edx, edx
0000000141febf62  488b08               mov      rcx, qword ptr [rax]
0000000141febf65  4c8b8180000000       mov      r8, qword ptr [rcx + 0x80]
0000000141febf6c  488bc8               mov      rcx, rax
0000000141febf6f  41ffd0               call     r8
0000000141febf72  8bcb                 mov      ecx, ebx
0000000141febf74  e8e767ffff           call     0x141fe2760
0000000141febf79  803d1332a90100       cmp      byte ptr [rip + 0x1a93213], 0
0000000141febf80  4c8bc8               mov      r9, rax
0000000141febf83  7449                 je       0x141febfce
0000000141febf85  33d2                 xor      edx, edx
0000000141febf87  f705ff31a901ffffff00 test     dword ptr [rip + 0x1a931ff], 0xffffff
0000000141febf91  7634                 jbe      0x141febfc7
0000000141febf93  4c8d05664001fe       lea      r8, [rip - 0x1febf9a]
0000000141febf9a  660f1f440000         nop      word ptr [rax + rax]
0000000141febfa0  8bc2                 mov      eax, edx
0000000141febfa2  83e007               and      eax, 7
0000000141febfa5  420fb6840088f1a703   movzx    eax, byte ptr [rax + r8 + 0x3a7f188]
0000000141febfae  4230840294f1a703     xor      byte ptr [rdx + r8 + 0x3a7f194], al
0000000141febfb6  ffc2                 inc      edx
0000000141febfb8  8b05d231a901         mov      eax, dword ptr [rip + 0x1a931d2]
0000000141febfbe  25ffffff00           and      eax, 0xffffff
0000000141febfc3  3bd0                 cmp      edx, eax
0000000141febfc5  72d9                 jb       0x141febfa0
0000000141febfc7  c605c531a90100       mov      byte ptr [rip + 0x1a931c5], 0
0000000141febfce  4c8d05bf31a901       lea      r8, [rip + 0x1a931bf]
0000000141febfd5  e9bc000000           jmp      0x141fec096
0000000141febfda  8bcb                 mov      ecx, ebx
0000000141febfdc  e87f67ffff           call     0x141fe2760
0000000141febfe1  803ddb31a90100       cmp      byte ptr [rip + 0x1a931db], 0
0000000141febfe8  4c8bc8               mov      r9, rax
0000000141febfeb  7443                 je       0x141fec030
0000000141febfed  33d2                 xor      edx, edx
0000000141febfef  f705c731a901ffffff00 test     dword ptr [rip + 0x1a931c7], 0xffffff
0000000141febff9  762e                 jbe      0x141fec029
0000000141febffb  4c8d05fe3f01fe       lea      r8, [rip - 0x1fec002]
0000000141fec002  8bc2                 mov      eax, edx
0000000141fec004  83e007               and      eax, 7
0000000141fec007  420fb68400b8f1a703   movzx    eax, byte ptr [rax + r8 + 0x3a7f1b8]
0000000141fec010  42308402c4f1a703     xor      byte ptr [rdx + r8 + 0x3a7f1c4], al
0000000141fec018  ffc2                 inc      edx
0000000141fec01a  8b05a031a901         mov      eax, dword ptr [rip + 0x1a931a0]
0000000141fec020  25ffffff00           and      eax, 0xffffff
0000000141fec025  3bd0                 cmp      edx, eax
0000000141fec027  72d9                 jb       0x141fec002
0000000141fec029  c6059331a90100       mov      byte ptr [rip + 0x1a93193], 0
0000000141fec030  4c8d058d31a901       lea      r8, [rip + 0x1a9318d]
0000000141fec037  eb5d                 jmp      0x141fec096
0000000141fec039  8bcb                 mov      ecx, ebx
0000000141fec03b  e82067ffff           call     0x141fe2760
0000000141fec040  803dac31a90100       cmp      byte ptr [rip + 0x1a931ac], 0
0000000141fec047  4c8bc8               mov      r9, rax
0000000141fec04a  7443                 je       0x141fec08f
0000000141fec04c  33d2                 xor      edx, edx
0000000141fec04e  f7059831a901ffffff00 test     dword ptr [rip + 0x1a93198], 0xffffff
0000000141fec058  762e                 jbe      0x141fec088
0000000141fec05a  4c8d059f3f01fe       lea      r8, [rip - 0x1fec061]
0000000141fec061  8bc2                 mov      eax, edx
0000000141fec063  83e007               and      eax, 7
0000000141fec066  420fb68400e8f1a703   movzx    eax, byte ptr [rax + r8 + 0x3a7f1e8]
0000000141fec06f  42308402f4f1a703     xor      byte ptr [rdx + r8 + 0x3a7f1f4], al
0000000141fec077  ffc2                 inc      edx
0000000141fec079  8b057131a901         mov      eax, dword ptr [rip + 0x1a93171]
0000000141fec07f  25ffffff00           and      eax, 0xffffff
0000000141fec084  3bd0                 cmp      edx, eax
0000000141fec086  72d9                 jb       0x141fec061
0000000141fec088  c6056431a90100       mov      byte ptr [rip + 0x1a93164], 0
0000000141fec08f  4c8d055e31a901       lea      r8, [rip + 0x1a9315e]
0000000141fec096  ba04000000           mov      edx, 4
0000000141fec09b  488bcf               mov      rcx, rdi
0000000141fec09e  e87dfbffff           call     0x141febc20
0000000141fec0a3  41b001               mov      r8b, 1
0000000141fec0a6  ba16000000           mov      edx, 0x16
0000000141fec0ab  488bcf               mov      rcx, rdi
0000000141fec0ae  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141fec0b3  4883c420             add      rsp, 0x20
0000000141fec0b7  5f                   pop      rdi
0000000141fec0b8  e90378ffff           jmp      0x141fe38c0
