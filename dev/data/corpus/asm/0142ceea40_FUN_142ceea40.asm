; 0x142ceea40..0x142ceeb3f linear .pdata disassembly
0000000142ceea40  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142ceea45  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142ceea4a  57                   push     rdi
0000000142ceea4b  4154                 push     r12
0000000142ceea4d  4155                 push     r13
0000000142ceea4f  4156                 push     r14
0000000142ceea51  4157                 push     r15
0000000142ceea53  4883ec20             sub      rsp, 0x20
0000000142ceea57  4c8b6c2470           mov      r13, qword ptr [rsp + 0x70]
0000000142ceea5c  488bf1               mov      rsi, rcx
0000000142ceea5f  488bca               mov      rcx, rdx
0000000142ceea62  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000142ceea67  488bda               mov      rbx, rdx
0000000142ceea6a  4c8be2               mov      r12, rdx
0000000142ceea6d  498d50ff             lea      rdx, [r8 - 1]
0000000142ceea71  4d8bf9               mov      r15, r9
0000000142ceea74  488bea               mov      rbp, rdx
0000000142ceea77  4d8bf0               mov      r14, r8
0000000142ceea7a  48d1fd               sar      rbp, 1
0000000142ceea7d  483bcd               cmp      rcx, rbp
0000000142ceea80  7d41                 jge      0x142ceeac3
0000000142ceea82  0f1f4000             nop      dword ptr [rax]
0000000142ceea86  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142ceea90  488d3c09             lea      rdi, [rcx + rcx]
0000000142ceea94  488d4e10             lea      rcx, [rsi + 0x10]
0000000142ceea98  488d0cf9             lea      rcx, [rcx + rdi*8]
0000000142ceea9c  488d51f8             lea      rdx, [rcx - 8]
0000000142ceeaa0  41ffd5               call     r13
0000000142ceeaa3  f6d8                 neg      al
0000000142ceeaa5  481bc9               sbb      rcx, rcx
0000000142ceeaa8  4883c102             add      rcx, 2
0000000142ceeaac  4803cf               add      rcx, rdi
0000000142ceeaaf  488b04ce             mov      rax, qword ptr [rsi + rcx*8]
0000000142ceeab3  488904de             mov      qword ptr [rsi + rbx*8], rax
0000000142ceeab7  488bd9               mov      rbx, rcx
0000000142ceeaba  483bcd               cmp      rcx, rbp
0000000142ceeabd  7cd1                 jl       0x142ceea90
0000000142ceeabf  498d56ff             lea      rdx, [r14 - 1]
0000000142ceeac3  483bcd               cmp      rcx, rbp
0000000142ceeac6  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000142ceeacb  7512                 jne      0x142ceeadf
0000000142ceeacd  41f6c601             test     r14b, 1
0000000142ceead1  750c                 jne      0x142ceeadf
0000000142ceead3  4a8b44f6f8           mov      rax, qword ptr [rsi + r14*8 - 8]
0000000142ceead8  488904de             mov      qword ptr [rsi + rbx*8], rax
0000000142ceeadc  488bda               mov      rbx, rdx
0000000142ceeadf  4c3be3               cmp      r12, rbx
0000000142ceeae2  7d3c                 jge      0x142ceeb20
0000000142ceeae4  0f1f4000             nop      dword ptr [rax]
0000000142ceeae8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ceeaf0  488d7bff             lea      rdi, [rbx - 1]
0000000142ceeaf4  498bd7               mov      rdx, r15
0000000142ceeaf7  48d1ff               sar      rdi, 1
0000000142ceeafa  4c8d34fe             lea      r14, [rsi + rdi*8]
0000000142ceeafe  498bce               mov      rcx, r14
0000000142ceeb01  41ffd5               call     r13
0000000142ceeb04  84c0                 test     al, al
0000000142ceeb06  7418                 je       0x142ceeb20
0000000142ceeb08  498b06               mov      rax, qword ptr [r14]
0000000142ceeb0b  488904de             mov      qword ptr [rsi + rbx*8], rax
0000000142ceeb0f  488bdf               mov      rbx, rdi
0000000142ceeb12  4c3be7               cmp      r12, rdi
0000000142ceeb15  7cd9                 jl       0x142ceeaf0
0000000142ceeb17  498b07               mov      rax, qword ptr [r15]
0000000142ceeb1a  488904fe             mov      qword ptr [rsi + rdi*8], rax
0000000142ceeb1e  eb07                 jmp      0x142ceeb27
0000000142ceeb20  498b07               mov      rax, qword ptr [r15]
0000000142ceeb23  488904de             mov      qword ptr [rsi + rbx*8], rax
0000000142ceeb27  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000142ceeb2c  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142ceeb31  4883c420             add      rsp, 0x20
0000000142ceeb35  415f                 pop      r15
0000000142ceeb37  415e                 pop      r14
0000000142ceeb39  415d                 pop      r13
0000000142ceeb3b  415c                 pop      r12
0000000142ceeb3d  5f                   pop      rdi
0000000142ceeb3e  c3                   ret      
