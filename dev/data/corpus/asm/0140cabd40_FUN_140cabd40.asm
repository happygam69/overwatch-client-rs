; 0x140cabd40..0x140cabe5c linear .pdata disassembly
0000000140cabd40  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cabd45  48897c2410           mov      qword ptr [rsp + 0x10], rdi
0000000140cabd4a  448b99542c0100       mov      r11d, dword ptr [rcx + 0x12c54]
0000000140cabd51  33ff                 xor      edi, edi
0000000140cabd53  0f28d1               movaps   xmm2, xmm1
0000000140cabd56  4c8bd1               mov      r10, rcx
0000000140cabd59  8bd7                 mov      edx, edi
0000000140cabd5b  4585db               test     r11d, r11d
0000000140cabd5e  0f84e0000000         je       0x140cabe44
0000000140cabd64  448bcf               mov      r9d, edi
0000000140cabd67  0f8ed7000000         jle      0x140cabe44
0000000140cabd6d  0f1f00               nop      dword ptr [rax]
0000000140cabd70  4585db               test     r11d, r11d
0000000140cabd73  7505                 jne      0x140cabd7a
0000000140cabd75  488bcf               mov      rcx, rdi
0000000140cabd78  eb33                 jmp      0x140cabdad
0000000140cabd7a  418b82502c0100       mov      eax, dword ptr [r10 + 0x12c50]
0000000140cabd81  412bc1               sub      eax, r9d
0000000140cabd84  7913                 jns      0x140cabd99
0000000140cabd86  418b8a402c0100       mov      ecx, dword ptr [r10 + 0x12c40]
0000000140cabd8d  443bd9               cmp      r11d, ecx
0000000140cabd90  7d05                 jge      0x140cabd97
0000000140cabd92  488bcf               mov      rcx, rdi
0000000140cabd95  eb16                 jmp      0x140cabdad
0000000140cabd97  03c1                 add      eax, ecx
0000000140cabd99  4898                 cdqe     
0000000140cabd9b  488d0c40             lea      rcx, [rax + rax*2]
0000000140cabd9f  48c1e104             shl      rcx, 4
0000000140cabda3  4881c140200100       add      rcx, 0x12040
0000000140cabdaa  4903ca               add      rcx, r10
0000000140cabdad  f20f104120           movsd    xmm0, qword ptr [rcx + 0x20]
0000000140cabdb2  660f2fc2             comisd   xmm0, xmm2
0000000140cabdb6  480f43d1             cmovae   rdx, rcx
0000000140cabdba  7612                 jbe      0x140cabdce
0000000140cabdbc  41ffc1               inc      r9d
0000000140cabdbf  453bcb               cmp      r9d, r11d
0000000140cabdc2  7cac                 jl       0x140cabd70
0000000140cabdc4  4885d2               test     rdx, rdx
0000000140cabdc7  747b                 je       0x140cabe44
0000000140cabdc9  488bca               mov      rcx, rdx
0000000140cabdcc  eb16                 jmp      0x140cabde4
0000000140cabdce  4885d2               test     rdx, rdx
0000000140cabdd1  740d                 je       0x140cabde0
0000000140cabdd3  8b4228               mov      eax, dword ptr [rdx + 0x28]
0000000140cabdd6  394128               cmp      dword ptr [rcx + 0x28], eax
0000000140cabdd9  480f45d7             cmovne   rdx, rdi
0000000140cabddd  4885d2               test     rdx, rdx
0000000140cabde0  480f44d1             cmove    rdx, rcx
0000000140cabde4  f20f105920           movsd    xmm3, qword ptr [rcx + 0x20]
0000000140cabde9  f20f104a20           movsd    xmm1, qword ptr [rdx + 0x20]
0000000140cabdee  0f28c3               movaps   xmm0, xmm3
0000000140cabdf1  f20f5cc1             subsd    xmm0, xmm1
0000000140cabdf5  0f5405d4a22d02       andps    xmm0, xmmword ptr [rip + 0x22da2d4]
0000000140cabdfc  660f2f0504a03902     comisd   xmm0, xmmword ptr [rip + 0x239a004]
0000000140cabe04  770a                 ja       0x140cabe10
0000000140cabe06  f30f1005d6ec2c02     movss    xmm0, dword ptr [rip + 0x22cecd6]
0000000140cabe0e  eb13                 jmp      0x140cabe23
0000000140cabe10  f20f5cd3             subsd    xmm2, xmm3
0000000140cabe14  0f57c0               xorps    xmm0, xmm0
0000000140cabe17  f20f5ccb             subsd    xmm1, xmm3
0000000140cabe1b  f20f5ed1             divsd    xmm2, xmm1
0000000140cabe1f  f20f5ac2             cvtsd2ss xmm0, xmm2
0000000140cabe23  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000140cabe26  b001                 mov      al, 1
0000000140cabe28  0f5c11               subps    xmm2, xmmword ptr [rcx]
0000000140cabe2b  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cabe2f  0f59d0               mulps    xmm2, xmm0
0000000140cabe32  0f5811               addps    xmm2, xmmword ptr [rcx]
0000000140cabe35  410f1110             movups   xmmword ptr [r8], xmm2
0000000140cabe39  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cabe3e  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000140cabe43  c3                   ret      
0000000140cabe44  0f2805f50e5e02       movaps   xmm0, xmmword ptr [rip + 0x25e0ef5]
0000000140cabe4b  32c0                 xor      al, al
0000000140cabe4d  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cabe52  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000140cabe57  410f1100             movups   xmmword ptr [r8], xmm0
0000000140cabe5b  c3                   ret      
