; 0x140c12e20..0x140c12f30 linear .pdata disassembly
0000000140c12e20  4883ec28             sub      rsp, 0x28
0000000140c12e24  488d0d75abc302       lea      rcx, [rip + 0x2c3ab75]
0000000140c12e2b  e8b0926d01           call     0x1422ec0e0
0000000140c12e30  488b08               mov      rcx, qword ptr [rax]
0000000140c12e33  4885c9               test     rcx, rcx
0000000140c12e36  747e                 je       0x140c12eb6
0000000140c12e38  488b01               mov      rax, qword ptr [rcx]
0000000140c12e3b  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000140c12e40  48896c2438           mov      qword ptr [rsp + 0x38], rbp
0000000140c12e45  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000140c12e4a  48897c2448           mov      qword ptr [rsp + 0x48], rdi
0000000140c12e4f  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000140c12e54  ff5020               call     qword ptr [rax + 0x20]
0000000140c12e57  33f6                 xor      esi, esi
0000000140c12e59  4c8d35a0124902       lea      r14, [rip + 0x24912a0]
0000000140c12e60  8bde                 mov      ebx, esi
0000000140c12e62  488be8               mov      rbp, rax
0000000140c12e65  498bfe               mov      rdi, r14
0000000140c12e68  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140c12e70  488b0f               mov      rcx, qword ptr [rdi]
0000000140c12e73  488bd5               mov      rdx, rbp
0000000140c12e76  e8354dfa00           call     0x141bb7bb0
0000000140c12e7b  85c0                 test     eax, eax
0000000140c12e7d  740f                 je       0x140c12e8e
0000000140c12e7f  48ffc3               inc      rbx
0000000140c12e82  4883c710             add      rdi, 0x10
0000000140c12e86  4883fb46             cmp      rbx, 0x46
0000000140c12e8a  72e4                 jb       0x140c12e70
0000000140c12e8c  eb08                 jmp      0x140c12e96
0000000140c12e8e  4803db               add      rbx, rbx
0000000140c12e91  418b74de08           mov      esi, dword ptr [r14 + rbx*8 + 8]
0000000140c12e96  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000140c12e9b  8bc6                 mov      eax, esi
0000000140c12e9d  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140c12ea2  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000140c12ea7  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140c12eac  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c12eb1  4883c428             add      rsp, 0x28
0000000140c12eb5  c3                   ret      
0000000140c12eb6  486305afb35303       movsxd   rax, dword ptr [rip + 0x353b3af]
0000000140c12ebd  83f806               cmp      eax, 6
0000000140c12ec0  7745                 ja       0x140c12f07
0000000140c12ec2  488d1537d13eff       lea      rdx, [rip - 0xc12ec9]
0000000140c12ec9  8b8c82142fc100       mov      ecx, dword ptr [rdx + rax*4 + 0xc12f14]
0000000140c12ed0  4803ca               add      rcx, rdx
0000000140c12ed3  ffe1                 jmp      rcx
0000000140c12ed5  b802000000           mov      eax, 2
0000000140c12eda  4883c428             add      rsp, 0x28
0000000140c12ede  c3                   ret      
0000000140c12edf  b804000000           mov      eax, 4
0000000140c12ee4  4883c428             add      rsp, 0x28
0000000140c12ee8  c3                   ret      
0000000140c12ee9  b803000000           mov      eax, 3
0000000140c12eee  4883c428             add      rsp, 0x28
0000000140c12ef2  c3                   ret      
0000000140c12ef3  b806000000           mov      eax, 6
0000000140c12ef8  4883c428             add      rsp, 0x28
0000000140c12efc  c3                   ret      
0000000140c12efd  b805000000           mov      eax, 5
0000000140c12f02  4883c428             add      rsp, 0x28
0000000140c12f06  c3                   ret      
0000000140c12f07  b801000000           mov      eax, 1
0000000140c12f0c  4883c428             add      rsp, 0x28
0000000140c12f10  c3                   ret      
0000000140c12f11  0f1f00               nop      dword ptr [rax]
0000000140c12f14  07                   .byte    0x07
0000000140c12f15  2f                   .byte    0x2f
0000000140c12f16  c10007               rol      dword ptr [rax], 7
0000000140c12f19  2f                   .byte    0x2f
0000000140c12f1a  c100d5               rol      dword ptr [rax], 0xd5
0000000140c12f1d  2ec100df             rol      dword ptr cs:[rax], 0xdf
0000000140c12f21  2ec100e9             rol      dword ptr cs:[rax], 0xe9
0000000140c12f25  2ec100f3             rol      dword ptr cs:[rax], 0xf3
0000000140c12f29  2ec100fd             rol      dword ptr cs:[rax], 0xfd
0000000140c12f2d  2e                   .byte    0x2e
0000000140c12f2e  c1                   .byte    0xc1
0000000140c12f2f  00                   .byte    0x00
