; 0x142cefe30..0x142ceffc5 linear .pdata disassembly
0000000142cefe30  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cefe35  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cefe3a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cefe3f  57                   push     rdi
0000000142cefe40  4156                 push     r14
0000000142cefe42  4157                 push     r15
0000000142cefe44  4883ec20             sub      rsp, 0x20
0000000142cefe48  498bd9               mov      rbx, r9
0000000142cefe4b  498bf8               mov      rdi, r8
0000000142cefe4e  488bf2               mov      rsi, rdx
0000000142cefe51  4c8bf9               mov      r15, rcx
0000000142cefe54  837f1802             cmp      dword ptr [rdi + 0x18], 2
0000000142cefe58  752e                 jne      0x142cefe88
0000000142cefe5a  c7431802000000       mov      dword ptr [rbx + 0x18], 2
0000000142cefe61  488bd3               mov      rdx, rbx
0000000142cefe64  c7471801000000       mov      dword ptr [rdi + 0x18], 1
0000000142cefe6b  498bcf               mov      rcx, r15
0000000142cefe6e  48397308             cmp      qword ptr [rbx + 8], rsi
0000000142cefe72  750b                 jne      0x142cefe7f
0000000142cefe74  e8e7110000           call     0x142cf1060
0000000142cefe79  488b7b10             mov      rdi, qword ptr [rbx + 0x10]
0000000142cefe7d  eb09                 jmp      0x142cefe88
0000000142cefe7f  e81c120000           call     0x142cf10a0
0000000142cefe84  488b7b08             mov      rdi, qword ptr [rbx + 8]
0000000142cefe88  4c8b7708             mov      r14, qword ptr [rdi + 8]
0000000142cefe8c  b901000000           mov      ecx, 1
0000000142cefe91  488b6f10             mov      rbp, qword ptr [rdi + 0x10]
0000000142cefe95  8b5318               mov      edx, dword ptr [rbx + 0x18]
0000000142cefe98  448b4718             mov      r8d, dword ptr [rdi + 0x18]
0000000142cefe9c  4d85f6               test     r14, r14
0000000142cefe9f  7404                 je       0x142cefea5
0000000142cefea1  418b4e18             mov      ecx, dword ptr [r14 + 0x18]
0000000142cefea5  b801000000           mov      eax, 1
0000000142cefeaa  4885ed               test     rbp, rbp
0000000142cefead  7403                 je       0x142cefeb2
0000000142cefeaf  8b4518               mov      eax, dword ptr [rbp + 0x18]
0000000142cefeb2  83fa01               cmp      edx, 1
0000000142cefeb5  7539                 jne      0x142cefef0
0000000142cefeb7  443bc2               cmp      r8d, edx
0000000142cefeba  7555                 jne      0x142ceff11
0000000142cefebc  3bca                 cmp      ecx, edx
0000000142cefebe  7551                 jne      0x142ceff11
0000000142cefec0  3bc2                 cmp      eax, edx
0000000142cefec2  754d                 jne      0x142ceff11
0000000142cefec4  c7471802000000       mov      dword ptr [rdi + 0x18], 2
0000000142cefecb  488bf3               mov      rsi, rbx
0000000142cefece  488b1b               mov      rbx, qword ptr [rbx]
0000000142cefed1  4885db               test     rbx, rbx
0000000142cefed4  0f84d2000000         je       0x142ceffac
0000000142cefeda  488b7b08             mov      rdi, qword ptr [rbx + 8]
0000000142cefede  483bfe               cmp      rdi, rsi
0000000142cefee1  0f856dffffff         jne      0x142cefe54
0000000142cefee7  488b7b10             mov      rdi, qword ptr [rbx + 0x10]
0000000142cefeeb  e964ffffff           jmp      0x142cefe54
0000000142cefef0  83fa02               cmp      edx, 2
0000000142cefef3  751c                 jne      0x142ceff11
0000000142cefef5  4183f801             cmp      r8d, 1
0000000142cefef9  7516                 jne      0x142ceff11
0000000142cefefb  413bc8               cmp      ecx, r8d
0000000142cefefe  7511                 jne      0x142ceff11
0000000142ceff00  413bc0               cmp      eax, r8d
0000000142ceff03  750c                 jne      0x142ceff11
0000000142ceff05  895718               mov      dword ptr [rdi + 0x18], edx
0000000142ceff08  44894318             mov      dword ptr [rbx + 0x18], r8d
0000000142ceff0c  e99b000000           jmp      0x142ceffac
0000000142ceff11  48397308             cmp      qword ptr [rbx + 8], rsi
0000000142ceff15  7527                 jne      0x142ceff3e
0000000142ceff17  83f801               cmp      eax, 1
0000000142ceff1a  7522                 jne      0x142ceff3e
0000000142ceff1c  c7471802000000       mov      dword ptr [rdi + 0x18], 2
0000000142ceff23  488bd7               mov      rdx, rdi
0000000142ceff26  498bcf               mov      rcx, r15
0000000142ceff29  41894618             mov      dword ptr [r14 + 0x18], eax
0000000142ceff2d  e86e110000           call     0x142cf10a0
0000000142ceff32  488bef               mov      rbp, rdi
0000000142ceff35  498bfe               mov      rdi, r14
0000000142ceff38  4d8b7608             mov      r14, qword ptr [r14 + 8]
0000000142ceff3c  eb2a                 jmp      0x142ceff68
0000000142ceff3e  48397310             cmp      qword ptr [rbx + 0x10], rsi
0000000142ceff42  7524                 jne      0x142ceff68
0000000142ceff44  83f901               cmp      ecx, 1
0000000142ceff47  751f                 jne      0x142ceff68
0000000142ceff49  c7471802000000       mov      dword ptr [rdi + 0x18], 2
0000000142ceff50  488bd7               mov      rdx, rdi
0000000142ceff53  894d18               mov      dword ptr [rbp + 0x18], ecx
0000000142ceff56  498bcf               mov      rcx, r15
0000000142ceff59  e802110000           call     0x142cf1060
0000000142ceff5e  4c8bf7               mov      r14, rdi
0000000142ceff61  488bfd               mov      rdi, rbp
0000000142ceff64  488b6d10             mov      rbp, qword ptr [rbp + 0x10]
0000000142ceff68  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142ceff6b  894718               mov      dword ptr [rdi + 0x18], eax
0000000142ceff6e  c7431801000000       mov      dword ptr [rbx + 0x18], 1
0000000142ceff75  48397308             cmp      qword ptr [rbx + 8], rsi
0000000142ceff79  7519                 jne      0x142ceff94
0000000142ceff7b  4885ed               test     rbp, rbp
0000000142ceff7e  7407                 je       0x142ceff87
0000000142ceff80  c7451801000000       mov      dword ptr [rbp + 0x18], 1
0000000142ceff87  488bd3               mov      rdx, rbx
0000000142ceff8a  498bcf               mov      rcx, r15
0000000142ceff8d  e8ce100000           call     0x142cf1060
0000000142ceff92  eb18                 jmp      0x142ceffac
0000000142ceff94  4d85f6               test     r14, r14
0000000142ceff97  7408                 je       0x142ceffa1
0000000142ceff99  41c7461801000000     mov      dword ptr [r14 + 0x18], 1
0000000142ceffa1  488bd3               mov      rdx, rbx
0000000142ceffa4  498bcf               mov      rcx, r15
0000000142ceffa7  e8f4100000           call     0x142cf10a0
0000000142ceffac  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142ceffb1  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000142ceffb6  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142ceffbb  4883c420             add      rsp, 0x20
0000000142ceffbf  415f                 pop      r15
0000000142ceffc1  415e                 pop      r14
0000000142ceffc3  5f                   pop      rdi
0000000142ceffc4  c3                   ret      
