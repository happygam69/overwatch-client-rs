; 0x141fe8ab0..0x141fe8eb7 linear .pdata disassembly
0000000141fe8ab0  4057                 push     rdi
0000000141fe8ab2  4155                 push     r13
0000000141fe8ab4  4157                 push     r15
0000000141fe8ab6  4883ec50             sub      rsp, 0x50
0000000141fe8aba  4c8bf9               mov      r15, rcx
0000000141fe8abd  ba18000000           mov      edx, 0x18
0000000141fe8ac2  4883c128             add      rcx, 0x28
0000000141fe8ac6  e865a9c3ff           call     0x141c23430
0000000141fe8acb  498b3f               mov      rdi, qword ptr [r15]
0000000141fe8ace  498d5720             lea      rdx, [r15 + 0x20]
0000000141fe8ad2  4533ed               xor      r13d, r13d
0000000141fe8ad5  4589af58020000       mov      dword ptr [r15 + 0x258], r13d
0000000141fe8adc  4589af60020000       mov      dword ptr [r15 + 0x260], r13d
0000000141fe8ae3  488d4f78             lea      rcx, [rdi + 0x78]
0000000141fe8ae7  e8940062fe           call     0x140608b80
0000000141fe8aec  4885c0               test     rax, rax
0000000141fe8aef  0f844c030000         je       0x141fe8e41
0000000141fe8af5  48895c2478           mov      qword ptr [rsp + 0x78], rbx
0000000141fe8afa  4889ac2480000000     mov      qword ptr [rsp + 0x80], rbp
0000000141fe8b02  4889b42488000000     mov      qword ptr [rsp + 0x88], rsi
0000000141fe8b0a  4c89642448           mov      qword ptr [rsp + 0x48], r12
0000000141fe8b0f  4c89742440           mov      qword ptr [rsp + 0x40], r14
0000000141fe8b14  4c8d7010             lea      r14, [rax + 0x10]
0000000141fe8b18  498bde               mov      rbx, r14
0000000141fe8b1b  0f1f440000           nop      dword ptr [rax + rax]
0000000141fe8b20  8b03                 mov      eax, dword ptr [rbx]
0000000141fe8b22  8bd8                 mov      ebx, eax
0000000141fe8b24  8b4f50               mov      ecx, dword ptr [rdi + 0x50]
0000000141fe8b27  25ffffff03           and      eax, 0x3ffffff
0000000141fe8b2c  3bc1                 cmp      eax, ecx
0000000141fe8b2e  730c                 jae      0x141fe8b3c
0000000141fe8b30  81e3ffffff03         and      ebx, 0x3ffffff
0000000141fe8b36  48035f58             add      rbx, qword ptr [rdi + 0x58]
0000000141fe8b3a  eb17                 jmp      0x141fe8b53
0000000141fe8b3c  2bc1                 sub      eax, ecx
0000000141fe8b3e  488d542470           lea      rdx, [rsp + 0x70]
0000000141fe8b43  488d4f10             lea      rcx, [rdi + 0x10]
0000000141fe8b47  89442470             mov      dword ptr [rsp + 0x70], eax
0000000141fe8b4b  e810eeffff           call     0x141fe7960
0000000141fe8b50  488bd8               mov      rbx, rax
0000000141fe8b53  0fb74308             movzx    eax, word ptr [rbx + 8]
0000000141fe8b57  a810                 test     al, 0x10
0000000141fe8b59  75c5                 jne      0x141fe8b20
0000000141fe8b5b  8b35c7092402         mov      esi, dword ptr [rip + 0x22409c7]
0000000141fe8b61  48bd000000000000104f movabs   rbp, 0x4f10000000000000
0000000141fe8b6b  ba50000000           mov      edx, 0x50
0000000141fe8b70  49bc000000000080ffff movabs   r12, 0xffff800000000000
0000000141fe8b7a  41b800010000         mov      r8d, 0x100
0000000141fe8b80  a808                 test     al, 8
0000000141fe8b82  0f84a2000000         je       0x141fe8c2a
0000000141fe8b88  65488b042558000000   mov      rax, qword ptr gs:[0x58]
0000000141fe8b91  488d7b0a             lea      rdi, [rbx + 0xa]
0000000141fe8b95  488b04f0             mov      rax, qword ptr [rax + rsi*8]
0000000141fe8b99  8b0402               mov      eax, dword ptr [rdx + rax]
0000000141fe8b9c  3905c60b1d02         cmp      dword ptr [rip + 0x21d0bc6], eax
0000000141fe8ba2  0f8fa3020000         jg       0x141fe8e4b
0000000141fe8ba8  eb06                 jmp      0x141fe8bb0
0000000141fe8baa  41b800010000         mov      r8d, 0x100
0000000141fe8bb0  488b03               mov      rax, qword ptr [rbx]
0000000141fe8bb3  4923c4               and      rax, r12
0000000141fe8bb6  483b05a30b1d02       cmp      rax, qword ptr [rip + 0x21d0ba3]
0000000141fe8bbd  7506                 jne      0x141fe8bc5
0000000141fe8bbf  4883c708             add      rdi, 8
0000000141fe8bc3  eb12                 jmp      0x141fe8bd7
0000000141fe8bc5  6644854308           test     word ptr [rbx + 8], r8w
0000000141fe8bca  740b                 je       0x141fe8bd7
0000000141fe8bcc  486307               movsxd   rax, dword ptr [rdi]
0000000141fe8bcf  488d3cc7             lea      rdi, [rdi + rax*8]
0000000141fe8bd3  4883c704             add      rdi, 4
0000000141fe8bd7  418b5748             mov      edx, dword ptr [r15 + 0x48]
0000000141fe8bdb  498d4f40             lea      rcx, [r15 + 0x40]
0000000141fe8bdf  418b06               mov      eax, dword ptr [r14]
0000000141fe8be2  ffc2                 inc      edx
0000000141fe8be4  80642431e0           and      byte ptr [rsp + 0x31], 0xe0
0000000141fe8be9  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141fe8bee  89442428             mov      dword ptr [rsp + 0x28], eax
0000000141fe8bf2  44896c242c           mov      dword ptr [rsp + 0x2c], r13d
0000000141fe8bf7  44886c2430           mov      byte ptr [rsp + 0x30], r13b
0000000141fe8bfc  e80ff285fe           call     0x140847e10
0000000141fe8c01  84c0                 test     al, al
0000000141fe8c03  7425                 je       0x141fe8c2a
0000000141fe8c05  49634748             movsxd   rax, dword ptr [r15 + 0x48]
0000000141fe8c09  0f10442420           movups   xmm0, xmmword ptr [rsp + 0x20]
0000000141fe8c0e  f20f104c2430         movsd    xmm1, qword ptr [rsp + 0x30]
0000000141fe8c14  488d0c40             lea      rcx, [rax + rax*2]
0000000141fe8c18  498b4740             mov      rax, qword ptr [r15 + 0x40]
0000000141fe8c1c  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000141fe8c20  f20f114cc810         movsd    qword ptr [rax + rcx*8 + 0x10], xmm1
0000000141fe8c26  41ff4748             inc      dword ptr [r15 + 0x48]
0000000141fe8c2a  498b5708             mov      rdx, qword ptr [r15 + 8]
0000000141fe8c2e  4885d2               test     rdx, rdx
0000000141fe8c31  0f84da010000         je       0x141fe8e11
0000000141fe8c37  418bed               mov      ebp, r13d
0000000141fe8c3a  44396a08             cmp      dword ptr [rdx + 8], r13d
0000000141fe8c3e  0f8ecd010000         jle      0x141fe8e11
0000000141fe8c44  65488b042558000000   mov      rax, qword ptr gs:[0x58]
0000000141fe8c4d  4d8bf5               mov      r14, r13
0000000141fe8c50  4c8d24f0             lea      r12, [rax + rsi*8]
0000000141fe8c54  0f1f4000             nop      dword ptr [rax]
0000000141fe8c58  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141fe8c60  498b3f               mov      rdi, qword ptr [r15]
0000000141fe8c63  4439af74010000       cmp      dword ptr [rdi + 0x174], r13d
0000000141fe8c6a  0f848e010000         je       0x141fe8dfe
0000000141fe8c70  488b02               mov      rax, qword ptr [rdx]
0000000141fe8c73  4d8b0406             mov      r8, qword ptr [r14 + rax]
0000000141fe8c77  498bd0               mov      rdx, r8
0000000141fe8c7a  498bc0               mov      rax, r8
0000000141fe8c7d  48f7d0               not      rax
0000000141fe8c80  48c1e215             shl      rdx, 0x15
0000000141fe8c84  4803d0               add      rdx, rax
0000000141fe8c87  488bc2               mov      rax, rdx
0000000141fe8c8a  48c1e818             shr      rax, 0x18
0000000141fe8c8e  4833c2               xor      rax, rdx
0000000141fe8c91  4869c809010000       imul     rcx, rax, 0x109
0000000141fe8c98  488bc1               mov      rax, rcx
0000000141fe8c9b  48c1e80e             shr      rax, 0xe
0000000141fe8c9f  4833c1               xor      rax, rcx
0000000141fe8ca2  486bc815             imul     rcx, rax, 0x15
0000000141fe8ca6  488bc1               mov      rax, rcx
0000000141fe8ca9  48c1e81c             shr      rax, 0x1c
0000000141fe8cad  4833c1               xor      rax, rcx
0000000141fe8cb0  8b8f70010000         mov      ecx, dword ptr [rdi + 0x170]
0000000141fe8cb6  85c9                 test     ecx, ecx
0000000141fe8cb8  740c                 je       0x141fe8cc6
0000000141fe8cba  69c001000080         imul     eax, eax, 0x80000001
0000000141fe8cc0  ffc9                 dec      ecx
0000000141fe8cc2  23c8                 and      ecx, eax
0000000141fe8cc4  eb03                 jmp      0x141fe8cc9
0000000141fe8cc6  418bcd               mov      ecx, r13d
0000000141fe8cc9  488b8778010000       mov      rax, qword ptr [rdi + 0x178]
0000000141fe8cd0  4d8bcd               mov      r9, r13
0000000141fe8cd3  4863c9               movsxd   rcx, ecx
0000000141fe8cd6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000141fe8cda  4885d2               test     rdx, rdx
0000000141fe8cdd  7415                 je       0x141fe8cf4
0000000141fe8cdf  90                   nop      
0000000141fe8ce0  4c394218             cmp      qword ptr [rdx + 0x18], r8
0000000141fe8ce4  740a                 je       0x141fe8cf0
0000000141fe8ce6  488b12               mov      rdx, qword ptr [rdx]
0000000141fe8ce9  4885d2               test     rdx, rdx
0000000141fe8cec  75f2                 jne      0x141fe8ce0
0000000141fe8cee  eb04                 jmp      0x141fe8cf4
0000000141fe8cf0  4c8b4a08             mov      r9, qword ptr [rdx + 8]
0000000141fe8cf4  4d85c9               test     r9, r9
0000000141fe8cf7  0f8401010000         je       0x141fe8dfe
0000000141fe8cfd  498d7118             lea      rsi, [r9 + 0x18]
0000000141fe8d01  488bde               mov      rbx, rsi
0000000141fe8d04  0f1f4000             nop      dword ptr [rax]
0000000141fe8d08  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141fe8d10  8b03                 mov      eax, dword ptr [rbx]
0000000141fe8d12  8bd8                 mov      ebx, eax
0000000141fe8d14  8b4f50               mov      ecx, dword ptr [rdi + 0x50]
0000000141fe8d17  25ffffff03           and      eax, 0x3ffffff
0000000141fe8d1c  3bc1                 cmp      eax, ecx
0000000141fe8d1e  730c                 jae      0x141fe8d2c
0000000141fe8d20  81e3ffffff03         and      ebx, 0x3ffffff
0000000141fe8d26  48035f58             add      rbx, qword ptr [rdi + 0x58]
0000000141fe8d2a  eb17                 jmp      0x141fe8d43
0000000141fe8d2c  2bc1                 sub      eax, ecx
0000000141fe8d2e  488d542470           lea      rdx, [rsp + 0x70]
0000000141fe8d33  488d4f10             lea      rcx, [rdi + 0x10]
0000000141fe8d37  89442470             mov      dword ptr [rsp + 0x70], eax
0000000141fe8d3b  e820ecffff           call     0x141fe7960
0000000141fe8d40  488bd8               mov      rbx, rax
0000000141fe8d43  0fb74308             movzx    eax, word ptr [rbx + 8]
0000000141fe8d47  a810                 test     al, 0x10
0000000141fe8d49  75c5                 jne      0x141fe8d10
0000000141fe8d4b  a808                 test     al, 8
0000000141fe8d4d  0f84ab000000         je       0x141fe8dfe
0000000141fe8d53  498b0424             mov      rax, qword ptr [r12]
0000000141fe8d57  488d7b0a             lea      rdi, [rbx + 0xa]
0000000141fe8d5b  b950000000           mov      ecx, 0x50
0000000141fe8d60  8b0401               mov      eax, dword ptr [rcx + rax]
0000000141fe8d63  3905ff091d02         cmp      dword ptr [rip + 0x21d09ff], eax
0000000141fe8d69  0f8f0d010000         jg       0x141fe8e7c
0000000141fe8d6f  488b03               mov      rax, qword ptr [rbx]
0000000141fe8d72  48b9000000000080ffff movabs   rcx, 0xffff800000000000
0000000141fe8d7c  4823c1               and      rax, rcx
0000000141fe8d7f  483b05da091d02       cmp      rax, qword ptr [rip + 0x21d09da]
0000000141fe8d86  7506                 jne      0x141fe8d8e
0000000141fe8d88  4883c708             add      rdi, 8
0000000141fe8d8c  eb16                 jmp      0x141fe8da4
0000000141fe8d8e  b800010000           mov      eax, 0x100
0000000141fe8d93  66854308             test     word ptr [rbx + 8], ax
0000000141fe8d97  740b                 je       0x141fe8da4
0000000141fe8d99  486307               movsxd   rax, dword ptr [rdi]
0000000141fe8d9c  488d3cc7             lea      rdi, [rdi + rax*8]
0000000141fe8da0  4883c704             add      rdi, 4
0000000141fe8da4  8b06                 mov      eax, dword ptr [rsi]
0000000141fe8da6  498d4f40             lea      rcx, [r15 + 0x40]
0000000141fe8daa  418b5748             mov      edx, dword ptr [r15 + 0x48]
0000000141fe8dae  89442428             mov      dword ptr [rsp + 0x28], eax
0000000141fe8db2  ffc2                 inc      edx
0000000141fe8db4  0fb6442431           movzx    eax, byte ptr [rsp + 0x31]
0000000141fe8db9  24f0                 and      al, 0xf0
0000000141fe8dbb  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141fe8dc0  0c10                 or       al, 0x10
0000000141fe8dc2  44896c242c           mov      dword ptr [rsp + 0x2c], r13d
0000000141fe8dc7  88442431             mov      byte ptr [rsp + 0x31], al
0000000141fe8dcb  44886c2430           mov      byte ptr [rsp + 0x30], r13b
0000000141fe8dd0  e83bf085fe           call     0x140847e10
0000000141fe8dd5  84c0                 test     al, al
0000000141fe8dd7  7425                 je       0x141fe8dfe
0000000141fe8dd9  49634748             movsxd   rax, dword ptr [r15 + 0x48]
0000000141fe8ddd  0f10442420           movups   xmm0, xmmword ptr [rsp + 0x20]
0000000141fe8de2  f20f104c2430         movsd    xmm1, qword ptr [rsp + 0x30]
0000000141fe8de8  488d0c40             lea      rcx, [rax + rax*2]
0000000141fe8dec  498b4740             mov      rax, qword ptr [r15 + 0x40]
0000000141fe8df0  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000141fe8df4  f20f114cc810         movsd    qword ptr [rax + rcx*8 + 0x10], xmm1
0000000141fe8dfa  41ff4748             inc      dword ptr [r15 + 0x48]
0000000141fe8dfe  498b5708             mov      rdx, qword ptr [r15 + 8]
0000000141fe8e02  ffc5                 inc      ebp
0000000141fe8e04  4983c608             add      r14, 8
0000000141fe8e08  3b6a08               cmp      ebp, dword ptr [rdx + 8]
0000000141fe8e0b  0f8c4ffeffff         jl       0x141fe8c60
0000000141fe8e11  498bcf               mov      rcx, r15
0000000141fe8e14  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000141fe8e19  4c8b642448           mov      r12, qword ptr [rsp + 0x48]
0000000141fe8e1e  488bb42488000000     mov      rsi, qword ptr [rsp + 0x88]
0000000141fe8e26  488bac2480000000     mov      rbp, qword ptr [rsp + 0x80]
0000000141fe8e2e  488b5c2478           mov      rbx, qword ptr [rsp + 0x78]
0000000141fe8e33  4883c450             add      rsp, 0x50
0000000141fe8e37  415f                 pop      r15
0000000141fe8e39  415d                 pop      r13
0000000141fe8e3b  5f                   pop      rdi
0000000141fe8e3c  e92f060000           jmp      0x141fe9470
0000000141fe8e41  4883c450             add      rsp, 0x50
0000000141fe8e45  415f                 pop      r15
0000000141fe8e47  415d                 pop      r13
0000000141fe8e49  5f                   pop      rdi
0000000141fe8e4a  c3                   ret      
0000000141fe8e4b  488d0d16091d02       lea      rcx, [rip + 0x21d0916]
0000000141fe8e52  e875ad6d00           call     0x1426c3bcc
0000000141fe8e57  833d0a091d02ff       cmp      dword ptr [rip + 0x21d090a], -1
0000000141fe8e5e  0f8546fdffff         jne      0x141fe8baa
0000000141fe8e64  488d0dfd081d02       lea      rcx, [rip + 0x21d08fd]
0000000141fe8e6b  48892dee081d02       mov      qword ptr [rip + 0x21d08ee], rbp
0000000141fe8e72  e8e9ac6d00           call     0x1426c3b60
0000000141fe8e77  e92efdffff           jmp      0x141fe8baa
0000000141fe8e7c  488d0de5081d02       lea      rcx, [rip + 0x21d08e5]
0000000141fe8e83  e844ad6d00           call     0x1426c3bcc
0000000141fe8e88  833dd9081d02ff       cmp      dword ptr [rip + 0x21d08d9], -1
0000000141fe8e8f  0f85dafeffff         jne      0x141fe8d6f
0000000141fe8e95  48b8000000000000104f movabs   rax, 0x4f10000000000000
0000000141fe8e9f  488d0dc2081d02       lea      rcx, [rip + 0x21d08c2]
0000000141fe8ea6  488905b3081d02       mov      qword ptr [rip + 0x21d08b3], rax
0000000141fe8ead  e8aeac6d00           call     0x1426c3b60
0000000141fe8eb2  e9b8feffff           jmp      0x141fe8d6f
