; 0x1424cedc0..0x1424cef67 linear .pdata disassembly
00000001424cedc0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424cedc5  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424cedca  4c894c2420           mov      qword ptr [rsp + 0x20], r9
00000001424cedcf  57                   push     rdi
00000001424cedd0  4883ec20             sub      rsp, 0x20
00000001424cedd4  803a70               cmp      byte ptr [rdx], 0x70
00000001424cedd7  4d8bd1               mov      r10, r9
00000001424cedda  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
00000001424ceddf  4c8bda               mov      r11, rdx
00000001424cede2  488bf1               mov      rsi, rcx
00000001424cede5  0f85f6000000         jne      0x1424ceee1
00000001424cedeb  452bc3               sub      r8d, r11d
00000001424cedee  488d05971ee900       lea      rax, [rip + 0xe91e97]
00000001424cedf5  458bc8               mov      r9d, r8d
00000001424cedf8  741d                 je       0x1424cee17
00000001424cedfa  488bfa               mov      rdi, rdx
00000001424cedfd  482bf8               sub      rdi, rax
00000001424cee00  0fb60c07             movzx    ecx, byte ptr [rdi + rax]
00000001424cee04  49ffc9               dec      r9
00000001424cee07  3a08                 cmp      cl, byte ptr [rax]
00000001424cee09  7545                 jne      0x1424cee50
00000001424cee0b  84c9                 test     cl, cl
00000001424cee0d  7408                 je       0x1424cee17
00000001424cee0f  48ffc0               inc      rax
00000001424cee12  4d85c9               test     r9, r9
00000001424cee15  75e9                 jne      0x1424cee00
00000001424cee17  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424cee1b  4983c018             add      r8, 0x18
00000001424cee1f  4c3bd3               cmp      r10, rbx
00000001424cee22  731a                 jae      0x1424cee3e
00000001424cee24  410fb602             movzx    eax, byte ptr [r10]
00000001424cee28  3c20                 cmp      al, 0x20
00000001424cee2a  740a                 je       0x1424cee36
00000001424cee2c  2c09                 sub      al, 9
00000001424cee2e  3c04                 cmp      al, 4
00000001424cee30  0f870b010000         ja       0x1424cef41
00000001424cee36  49ffc2               inc      r10
00000001424cee39  4c3bd3               cmp      r10, rbx
00000001424cee3c  72e6                 jb       0x1424cee24
00000001424cee3e  32c0                 xor      al, al
00000001424cee40  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424cee45  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001424cee4a  4883c420             add      rsp, 0x20
00000001424cee4e  5f                   pop      rdi
00000001424cee4f  c3                   ret      
00000001424cee50  488d052136fa00       lea      rax, [rip + 0xfa3621]
00000001424cee57  498bfb               mov      rdi, r11
00000001424cee5a  482bf8               sub      rdi, rax
00000001424cee5d  498bd0               mov      rdx, r8
00000001424cee60  0fb60c07             movzx    ecx, byte ptr [rdi + rax]
00000001424cee64  48ffca               dec      rdx
00000001424cee67  3a08                 cmp      cl, byte ptr [rax]
00000001424cee69  0f8584000000         jne      0x1424ceef3
00000001424cee6f  84c9                 test     cl, cl
00000001424cee71  7408                 je       0x1424cee7b
00000001424cee73  48ffc0               inc      rax
00000001424cee76  4885d2               test     rdx, rdx
00000001424cee79  75e5                 jne      0x1424cee60
00000001424cee7b  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424cee7f  4983c028             add      r8, 0x28
00000001424cee83  4c3bd3               cmp      r10, rbx
00000001424cee86  73b6                 jae      0x1424cee3e
00000001424cee88  410fb602             movzx    eax, byte ptr [r10]
00000001424cee8c  3c20                 cmp      al, 0x20
00000001424cee8e  7406                 je       0x1424cee96
00000001424cee90  2c09                 sub      al, 9
00000001424cee92  3c04                 cmp      al, 4
00000001424cee94  771a                 ja       0x1424ceeb0
00000001424cee96  49ffc2               inc      r10
00000001424cee99  4c3bd3               cmp      r10, rbx
00000001424cee9c  72ea                 jb       0x1424cee88
00000001424cee9e  32c0                 xor      al, al
00000001424ceea0  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424ceea5  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001424ceeaa  4883c420             add      rsp, 0x20
00000001424ceeae  5f                   pop      rdi
00000001424ceeaf  c3                   ret      
00000001424ceeb0  4c3bd3               cmp      r10, rbx
00000001424ceeb3  7389                 jae      0x1424cee3e
00000001424ceeb5  492bda               sub      rbx, r10
00000001424ceeb8  c644243800           mov      byte ptr [rsp + 0x38], 0
00000001424ceebd  488bd3               mov      rdx, rbx
00000001424ceec0  4c8d4c2438           lea      r9, [rsp + 0x38]
00000001424ceec5  498bca               mov      rcx, r10
00000001424ceec8  e8431e1d00           call     0x1426a0d10
00000001424ceecd  807c243800           cmp      byte ptr [rsp + 0x38], 0
00000001424ceed2  0f8566ffffff         jne      0x1424cee3e
00000001424ceed8  4885c0               test     rax, rax
00000001424ceedb  0f845dffffff         je       0x1424cee3e
00000001424ceee1  b001                 mov      al, 1
00000001424ceee3  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424ceee8  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001424ceeed  4883c420             add      rsp, 0x20
00000001424ceef1  5f                   pop      rdi
00000001424ceef2  c3                   ret      
00000001424ceef3  488d05a637fa00       lea      rax, [rip + 0xfa37a6]
00000001424ceefa  4c2bd8               sub      r11, rax
00000001424ceefd  0f1f00               nop      dword ptr [rax]
00000001424cef00  410fb60c03           movzx    ecx, byte ptr [r11 + rax]
00000001424cef05  49ffc8               dec      r8
00000001424cef08  3a08                 cmp      cl, byte ptr [rax]
00000001424cef0a  75d5                 jne      0x1424ceee1
00000001424cef0c  84c9                 test     cl, cl
00000001424cef0e  7408                 je       0x1424cef18
00000001424cef10  48ffc0               inc      rax
00000001424cef13  4d85c0               test     r8, r8
00000001424cef16  75e8                 jne      0x1424cef00
00000001424cef18  488b4e08             mov      rcx, qword ptr [rsi + 8]
00000001424cef1c  e83fd3ffff           call     0x1424cc260
00000001424cef21  4c8bc0               mov      r8, rax
00000001424cef24  488d4c2448           lea      rcx, [rsp + 0x48]
00000001424cef29  488bd3               mov      rdx, rbx
00000001424cef2c  e8bf020000           call     0x1424cf1f0
00000001424cef31  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424cef36  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001424cef3b  4883c420             add      rsp, 0x20
00000001424cef3f  5f                   pop      rdi
00000001424cef40  c3                   ret      
00000001424cef41  4c3bd3               cmp      r10, rbx
00000001424cef44  0f83f4feffff         jae      0x1424cee3e
00000001424cef4a  492bda               sub      rbx, r10
00000001424cef4d  c644243800           mov      byte ptr [rsp + 0x38], 0
00000001424cef52  488bd3               mov      rdx, rbx
00000001424cef55  4c8d4c2438           lea      r9, [rsp + 0x38]
00000001424cef5a  498bca               mov      rcx, r10
00000001424cef5d  e86e00fcff           call     0x14248efd0
00000001424cef62  e966ffffff           jmp      0x1424ceecd
