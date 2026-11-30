; 0x140cabbb0..0x140cabd3a linear .pdata disassembly
0000000140cabbb0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cabbb5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cabbba  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000140cabbbf  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000140cabbc4  488b742428           mov      rsi, qword ptr [rsp + 0x28]
0000000140cabbc9  4533db               xor      r11d, r11d
0000000140cabbcc  f20f104c2430         movsd    xmm1, qword ptr [rsp + 0x30]
0000000140cabbd2  4d8bf0               mov      r14, r8
0000000140cabbd5  4c891a               mov      qword ptr [rdx], r11
0000000140cabbd8  488bfa               mov      rdi, rdx
0000000140cabbdb  4d8918               mov      qword ptr [r8], r11
0000000140cabbde  4c8bd1               mov      r10, rcx
0000000140cabbe1  4d8919               mov      qword ptr [r9], r11
0000000140cabbe4  4c891e               mov      qword ptr [rsi], r11
0000000140cabbe7  8b9914040000         mov      ebx, dword ptr [rcx + 0x414]
0000000140cabbed  85db                 test     ebx, ebx
0000000140cabbef  0f8e30010000         jle      0x140cabd25
0000000140cabbf5  41b8ffffffff         mov      r8d, 0xffffffff
0000000140cabbfb  418bcb               mov      ecx, r11d
0000000140cabbfe  6690                 nop      
0000000140cabc00  418b8210040000       mov      eax, dword ptr [r10 + 0x410]
0000000140cabc07  2bc1                 sub      eax, ecx
0000000140cabc09  7912                 jns      0x140cabc1d
0000000140cabc0b  418b9200040000       mov      edx, dword ptr [r10 + 0x400]
0000000140cabc12  3bda                 cmp      ebx, edx
0000000140cabc14  7d05                 jge      0x140cabc1b
0000000140cabc16  498bc3               mov      rax, r11
0000000140cabc19  eb0b                 jmp      0x140cabc26
0000000140cabc1b  03c2                 add      eax, edx
0000000140cabc1d  4898                 cdqe     
0000000140cabc1f  48c1e004             shl      rax, 4
0000000140cabc23  4903c2               add      rax, r10
0000000140cabc26  f20f1000             movsd    xmm0, qword ptr [rax]
0000000140cabc2a  8bc1                 mov      eax, ecx
0000000140cabc2c  660f2fc1             comisd   xmm0, xmm1
0000000140cabc30  410f42c0             cmovb    eax, r8d
0000000140cabc34  448bc0               mov      r8d, eax
0000000140cabc37  7608                 jbe      0x140cabc41
0000000140cabc39  ffc1                 inc      ecx
0000000140cabc3b  3bcb                 cmp      ecx, ebx
0000000140cabc3d  7cc1                 jl       0x140cabc00
0000000140cabc3f  eb6b                 jmp      0x140cabcac
0000000140cabc41  418b8210040000       mov      eax, dword ptr [r10 + 0x410]
0000000140cabc48  2bc1                 sub      eax, ecx
0000000140cabc4a  7912                 jns      0x140cabc5e
0000000140cabc4c  418b9200040000       mov      edx, dword ptr [r10 + 0x400]
0000000140cabc53  3bda                 cmp      ebx, edx
0000000140cabc55  7d05                 jge      0x140cabc5c
0000000140cabc57  498bc3               mov      rax, r11
0000000140cabc5a  eb0b                 jmp      0x140cabc67
0000000140cabc5c  03c2                 add      eax, edx
0000000140cabc5e  4898                 cdqe     
0000000140cabc60  48c1e004             shl      rax, 4
0000000140cabc64  4903c2               add      rax, r10
0000000140cabc67  488907               mov      qword ptr [rdi], rax
0000000140cabc6a  418b9234200100       mov      edx, dword ptr [r10 + 0x12034]
0000000140cabc71  85d2                 test     edx, edx
0000000140cabc73  7505                 jne      0x140cabc7a
0000000140cabc75  498bc3               mov      rax, r11
0000000140cabc78  eb2f                 jmp      0x140cabca9
0000000140cabc7a  418b8230200100       mov      eax, dword ptr [r10 + 0x12030]
0000000140cabc81  2bc1                 sub      eax, ecx
0000000140cabc83  7912                 jns      0x140cabc97
0000000140cabc85  418b8a20200100       mov      ecx, dword ptr [r10 + 0x12020]
0000000140cabc8c  3bd1                 cmp      edx, ecx
0000000140cabc8e  7d05                 jge      0x140cabc95
0000000140cabc90  498bc3               mov      rax, r11
0000000140cabc93  eb14                 jmp      0x140cabca9
0000000140cabc95  03c1                 add      eax, ecx
0000000140cabc97  4898                 cdqe     
0000000140cabc99  4869c070040000       imul     rax, rax, 0x470
0000000140cabca0  480520040000         add      rax, 0x420
0000000140cabca6  4903c2               add      rax, r10
0000000140cabca9  498901               mov      qword ptr [r9], rax
0000000140cabcac  4585c0               test     r8d, r8d
0000000140cabcaf  7874                 js       0x140cabd25
0000000140cabcb1  418b8a14040000       mov      ecx, dword ptr [r10 + 0x414]
0000000140cabcb8  85c9                 test     ecx, ecx
0000000140cabcba  7505                 jne      0x140cabcc1
0000000140cabcbc  498bc3               mov      rax, r11
0000000140cabcbf  eb27                 jmp      0x140cabce8
0000000140cabcc1  418b8210040000       mov      eax, dword ptr [r10 + 0x410]
0000000140cabcc8  412bc0               sub      eax, r8d
0000000140cabccb  7912                 jns      0x140cabcdf
0000000140cabccd  418b9200040000       mov      edx, dword ptr [r10 + 0x400]
0000000140cabcd4  3bca                 cmp      ecx, edx
0000000140cabcd6  7d05                 jge      0x140cabcdd
0000000140cabcd8  498bc3               mov      rax, r11
0000000140cabcdb  eb0b                 jmp      0x140cabce8
0000000140cabcdd  03c2                 add      eax, edx
0000000140cabcdf  4898                 cdqe     
0000000140cabce1  48c1e004             shl      rax, 4
0000000140cabce5  4903c2               add      rax, r10
0000000140cabce8  498906               mov      qword ptr [r14], rax
0000000140cabceb  418b9234200100       mov      edx, dword ptr [r10 + 0x12034]
0000000140cabcf2  85d2                 test     edx, edx
0000000140cabcf4  742c                 je       0x140cabd22
0000000140cabcf6  418b8230200100       mov      eax, dword ptr [r10 + 0x12030]
0000000140cabcfd  412bc0               sub      eax, r8d
0000000140cabd00  790d                 jns      0x140cabd0f
0000000140cabd02  418b8a20200100       mov      ecx, dword ptr [r10 + 0x12020]
0000000140cabd09  3bd1                 cmp      edx, ecx
0000000140cabd0b  7c15                 jl       0x140cabd22
0000000140cabd0d  03c1                 add      eax, ecx
0000000140cabd0f  4898                 cdqe     
0000000140cabd11  4c69d870040000       imul     r11, rax, 0x470
0000000140cabd18  4981c320040000       add      r11, 0x420
0000000140cabd1f  4d03da               add      r11, r10
0000000140cabd22  4c891e               mov      qword ptr [rsi], r11
0000000140cabd25  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cabd2a  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000140cabd2f  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000140cabd34  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000140cabd39  c3                   ret      
