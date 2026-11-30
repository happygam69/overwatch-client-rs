; 0x140caad30..0x140caaf8b linear .pdata disassembly
0000000140caad30  4053                 push     rbx
0000000140caad32  57                   push     rdi
0000000140caad33  4883ec68             sub      rsp, 0x68
0000000140caad37  488bfa               mov      rdi, rdx
0000000140caad3a  488bd9               mov      rbx, rcx
0000000140caad3d  e8fe99e800           call     0x141b34740
0000000140caad42  84c0                 test     al, al
0000000140caad44  7507                 jne      0x140caad4d
0000000140caad46  4883c468             add      rsp, 0x68
0000000140caad4a  5f                   pop      rdi
0000000140caad4b  5b                   pop      rbx
0000000140caad4c  c3                   ret      
0000000140caad4d  4889ac2480000000     mov      qword ptr [rsp + 0x80], rbp
0000000140caad55  4889b42488000000     mov      qword ptr [rsp + 0x88], rsi
0000000140caad5d  488b7738             mov      rsi, qword ptr [rdi + 0x38]
0000000140caad61  4c89b42490000000     mov      qword ptr [rsp + 0x90], r14
0000000140caad69  4c8d7738             lea      r14, [rdi + 0x38]
0000000140caad6d  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000140caad72  4533ff               xor      r15d, r15d
0000000140caad75  49837e0801           cmp      qword ptr [r14 + 8], 1
0000000140caad7a  418bef               mov      ebp, r15d
0000000140caad7d  4889742428           mov      qword ptr [rsp + 0x28], rsi
0000000140caad82  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000140caad87  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000140caad8c  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000140caad91  c7442438ffffffff     mov      dword ptr [rsp + 0x38], 0xffffffff
0000000140caad99  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000140caad9e  44897c2450           mov      dword ptr [rsp + 0x50], r15d
0000000140caada3  756a                 jne      0x140caae0f
0000000140caada5  8b5610               mov      edx, dword ptr [rsi + 0x10]
0000000140caada8  418bcf               mov      ecx, r15d
0000000140caadab  894c2438             mov      dword ptr [rsp + 0x38], ecx
0000000140caadaf  85d2                 test     edx, edx
0000000140caadb1  7e23                 jle      0x140caadd6
0000000140caadb3  4c8b4618             mov      r8, qword ptr [rsi + 0x18]
0000000140caadb7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140caadc0  4863c1               movsxd   rax, ecx
0000000140caadc3  498b3cc0             mov      rdi, qword ptr [r8 + rax*8]
0000000140caadc7  4885ff               test     rdi, rdi
0000000140caadca  7530                 jne      0x140caadfc
0000000140caadcc  ffc1                 inc      ecx
0000000140caadce  894c2438             mov      dword ptr [rsp + 0x38], ecx
0000000140caadd2  3bca                 cmp      ecx, edx
0000000140caadd4  7cea                 jl       0x140caadc0
0000000140caadd6  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000140caaddb  b001                 mov      al, 1
0000000140caaddd  4c8bb42490000000     mov      r14, qword ptr [rsp + 0x90]
0000000140caade5  488bb42488000000     mov      rsi, qword ptr [rsp + 0x88]
0000000140caaded  488bac2480000000     mov      rbp, qword ptr [rsp + 0x80]
0000000140caadf5  4883c468             add      rsp, 0x68
0000000140caadf9  5f                   pop      rdi
0000000140caadfa  5b                   pop      rbx
0000000140caadfb  c3                   ret      
0000000140caadfc  488b07               mov      rax, qword ptr [rdi]
0000000140caadff  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000140caae04  488b7f08             mov      rdi, qword ptr [rdi + 8]
0000000140caae08  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000140caae0d  eb25                 jmp      0x140caae34
0000000140caae0f  486306               movsxd   rax, dword ptr [rsi]
0000000140caae12  85c0                 test     eax, eax
0000000140caae14  74c0                 je       0x140caadd6
0000000140caae16  488bc8               mov      rcx, rax
0000000140caae19  488b4608             mov      rax, qword ptr [rsi + 8]
0000000140caae1d  396c88fc             cmp      dword ptr [rax + rcx*4 - 4], ebp
0000000140caae21  7eb3                 jle      0x140caadd6
0000000140caae23  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000140caae27  bd01000000           mov      ebp, 1
0000000140caae2c  896c2450             mov      dword ptr [rsp + 0x50], ebp
0000000140caae30  488b7808             mov      rdi, qword ptr [rax + 8]
0000000140caae34  488b07               mov      rax, qword ptr [rdi]
0000000140caae37  488bcf               mov      rcx, rdi
0000000140caae3a  ff5028               call     qword ptr [rax + 0x28]
0000000140caae3d  488bc8               mov      rcx, rax
0000000140caae40  488d15a9471a03       lea      rdx, [rip + 0x31a47a9]
0000000140caae47  e804335201           call     0x1421ce150
0000000140caae4c  84c0                 test     al, al
0000000140caae4e  7420                 je       0x140caae70
0000000140caae50  0fb60549d34d03       movzx    eax, byte ptr [rip + 0x34dd349]
0000000140caae57  388308030000         cmp      byte ptr [rbx + 0x308], al
0000000140caae5d  7511                 jne      0x140caae70
0000000140caae5f  b218                 mov      dl, 0x18
0000000140caae61  c6830803000018       mov      byte ptr [rbx + 0x308], 0x18
0000000140caae68  488bcb               mov      rcx, rbx
0000000140caae6b  e8106cfb00           call     0x141c61a80
0000000140caae70  488b07               mov      rax, qword ptr [rdi]
0000000140caae73  488bcf               mov      rcx, rdi
0000000140caae76  ff5028               call     qword ptr [rax + 0x28]
0000000140caae79  488bc8               mov      rcx, rax
0000000140caae7c  488d158daf1903       lea      rdx, [rip + 0x319af8d]
0000000140caae83  e8c8325201           call     0x1421ce150
0000000140caae88  84c0                 test     al, al
0000000140caae8a  741e                 je       0x140caaeaa
0000000140caae8c  0fb6050dd34d03       movzx    eax, byte ptr [rip + 0x34dd30d]
0000000140caae93  388368080000         cmp      byte ptr [rbx + 0x868], al
0000000140caae99  0f8582000000         jne      0x140caaf21
0000000140caae9f  c6836808000043       mov      byte ptr [rbx + 0x868], 0x43
0000000140caaea6  b243                 mov      dl, 0x43
0000000140caaea8  eb6f                 jmp      0x140caaf19
0000000140caaeaa  488b07               mov      rax, qword ptr [rdi]
0000000140caaead  488bcf               mov      rcx, rdi
0000000140caaeb0  ff5028               call     qword ptr [rax + 0x28]
0000000140caaeb3  488bc8               mov      rcx, rax
0000000140caaeb6  488d1513c81a03       lea      rdx, [rip + 0x31ac813]
0000000140caaebd  e88e325201           call     0x1421ce150
0000000140caaec2  84c0                 test     al, al
0000000140caaec4  75c6                 jne      0x140caae8c
0000000140caaec6  488b07               mov      rax, qword ptr [rdi]
0000000140caaec9  488bcf               mov      rcx, rdi
0000000140caaecc  ff5028               call     qword ptr [rax + 0x28]
0000000140caaecf  488bc8               mov      rcx, rax
0000000140caaed2  488d15f74b1a03       lea      rdx, [rip + 0x31a4bf7]
0000000140caaed9  e872325201           call     0x1421ce150
0000000140caaede  84c0                 test     al, al
0000000140caaee0  743f                 je       0x140caaf21
0000000140caaee2  488b07               mov      rax, qword ptr [rdi]
0000000140caaee5  488d15444b1a03       lea      rdx, [rip + 0x31a4b44]
0000000140caaeec  488bcf               mov      rcx, rdi
0000000140caaeef  ff5010               call     qword ptr [rax + 0x10]
0000000140caaef2  84c0                 test     al, al
0000000140caaef4  490f44ff             cmove    rdi, r15
0000000140caaef8  4438bf6a010000       cmp      byte ptr [rdi + 0x16a], r15b
0000000140caaeff  7420                 je       0x140caaf21
0000000140caaf01  0fb60598d24d03       movzx    eax, byte ptr [rip + 0x34dd298]
0000000140caaf08  388368040000         cmp      byte ptr [rbx + 0x468], al
0000000140caaf0e  7511                 jne      0x140caaf21
0000000140caaf10  c6836804000023       mov      byte ptr [rbx + 0x468], 0x23
0000000140caaf17  b223                 mov      dl, 0x23
0000000140caaf19  488bcb               mov      rcx, rbx
0000000140caaf1c  e85f6bfb00           call     0x141c61a80
0000000140caaf21  49837e0801           cmp      qword ptr [r14 + 8], 1
0000000140caaf26  7526                 jne      0x140caaf4e
0000000140caaf28  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140caaf2d  e88efdffff           call     0x140caacc0
0000000140caaf32  4885c0               test     rax, rax
0000000140caaf35  0f849bfeffff         je       0x140caadd6
0000000140caaf3b  8b6c2450             mov      ebp, dword ptr [rsp + 0x50]
0000000140caaf3f  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140caaf44  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000140caaf49  e9e2feffff           jmp      0x140caae30
0000000140caaf4e  486306               movsxd   rax, dword ptr [rsi]
0000000140caaf51  85c0                 test     eax, eax
0000000140caaf53  7505                 jne      0x140caaf5a
0000000140caaf55  418bcf               mov      ecx, r15d
0000000140caaf58  eb0b                 jmp      0x140caaf65
0000000140caaf5a  488bc8               mov      rcx, rax
0000000140caaf5d  488b4608             mov      rax, qword ptr [rsi + 8]
0000000140caaf61  8b4c88fc             mov      ecx, dword ptr [rax + rcx*4 - 4]
0000000140caaf65  4863c5               movsxd   rax, ebp
0000000140caaf68  3bc1                 cmp      eax, ecx
0000000140caaf6a  0f8d66feffff         jge      0x140caadd6
0000000140caaf70  488bc8               mov      rcx, rax
0000000140caaf73  8d6801               lea      ebp, [rax + 1]
0000000140caaf76  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000140caaf7a  4803c9               add      rcx, rcx
0000000140caaf7d  896c2450             mov      dword ptr [rsp + 0x50], ebp
0000000140caaf81  488b7cc808           mov      rdi, qword ptr [rax + rcx*8 + 8]
0000000140caaf86  e9a9feffff           jmp      0x140caae34
