; 0x1424cefe0..0x1424cf1e3 linear .pdata disassembly
00000001424cefe0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424cefe5  55                   push     rbp
00000001424cefe6  56                   push     rsi
00000001424cefe7  57                   push     rdi
00000001424cefe8  4154                 push     r12
00000001424cefea  4155                 push     r13
00000001424cefec  4156                 push     r14
00000001424cefee  4157                 push     r15
00000001424ceff0  4883ec30             sub      rsp, 0x30
00000001424ceff4  488b02               mov      rax, qword ptr [rdx]
00000001424ceff7  498bf1               mov      rsi, r9
00000001424ceffa  498be8               mov      rbp, r8
00000001424ceffd  488bfa               mov      rdi, rdx
00000001424cf000  493bc0               cmp      rax, r8
00000001424cf003  732e                 jae      0x1424cf033
00000001424cf005  41bd08000000         mov      r13d, 8
00000001424cf00b  49bccdcccccccccccccc movabs   r12, 0xcccccccccccccccd
00000001424cf015  4533ff               xor      r15d, r15d
00000001424cf018  0fb608               movzx    ecx, byte ptr [rax]
00000001424cf01b  80f920               cmp      cl, 0x20
00000001424cf01e  7408                 je       0x1424cf028
00000001424cf020  80e909               sub      cl, 9
00000001424cf023  80f904               cmp      cl, 4
00000001424cf026  7722                 ja       0x1424cf04a
00000001424cf028  48ffc0               inc      rax
00000001424cf02b  488907               mov      qword ptr [rdi], rax
00000001424cf02e  483bc5               cmp      rax, rbp
00000001424cf031  72e5                 jb       0x1424cf018
00000001424cf033  b001                 mov      al, 1
00000001424cf035  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
00000001424cf03a  4883c430             add      rsp, 0x30
00000001424cf03e  415f                 pop      r15
00000001424cf040  415e                 pop      r14
00000001424cf042  415d                 pop      r13
00000001424cf044  415c                 pop      r12
00000001424cf046  5f                   pop      rdi
00000001424cf047  5e                   pop      rsi
00000001424cf048  5d                   pop      rbp
00000001424cf049  c3                   ret      
00000001424cf04a  8b4e14               mov      ecx, dword ptr [rsi + 0x14]
00000001424cf04d  8b4610               mov      eax, dword ptr [rsi + 0x10]
00000001424cf050  3bc1                 cmp      eax, ecx
00000001424cf052  7577                 jne      0x1424cf0cb
00000001424cf054  448d4001             lea      r8d, [rax + 1]
00000001424cf058  443bc1               cmp      r8d, ecx
00000001424cf05b  766e                 jbe      0x1424cf0cb
00000001424cf05d  8bd1                 mov      edx, ecx
00000001424cf05f  41b904000000         mov      r9d, 4
00000001424cf065  d1ea                 shr      edx, 1
00000001424cf067  03d1                 add      edx, ecx
00000001424cf069  488b0e               mov      rcx, qword ptr [rsi]
00000001424cf06c  443bc2               cmp      r8d, edx
00000001424cf06f  410f47d0             cmova    edx, r8d
00000001424cf073  488b01               mov      rax, qword ptr [rcx]
00000001424cf076  413bd5               cmp      edx, r13d
00000001424cf079  410f42d5             cmovb    edx, r13d
00000001424cf07d  4c8d0492             lea      r8, [rdx + rdx*4]
00000001424cf081  49c1e002             shl      r8, 2
00000001424cf085  488d542420           lea      rdx, [rsp + 0x20]
00000001424cf08a  ff5010               call     qword ptr [rax + 0x10]
00000001424cf08d  8b4e10               mov      ecx, dword ptr [rsi + 0x10]
00000001424cf090  488b5608             mov      rdx, qword ptr [rsi + 8]
00000001424cf094  4c8d0489             lea      r8, [rcx + rcx*4]
00000001424cf098  488bc8               mov      rcx, rax
00000001424cf09b  49c1e002             shl      r8, 2
00000001424cf09f  e80cf2a200           call     0x142efe2b0
00000001424cf0a4  488b0e               mov      rcx, qword ptr [rsi]
00000001424cf0a7  488bd8               mov      rbx, rax
00000001424cf0aa  488b11               mov      rdx, qword ptr [rcx]
00000001424cf0ad  4c8b4230             mov      r8, qword ptr [rdx + 0x30]
00000001424cf0b1  488b5608             mov      rdx, qword ptr [rsi + 8]
00000001424cf0b5  41ffd0               call     r8
00000001424cf0b8  498bc4               mov      rax, r12
00000001424cf0bb  48895e08             mov      qword ptr [rsi + 8], rbx
00000001424cf0bf  48f7642420           mul      qword ptr [rsp + 0x20]
00000001424cf0c4  48c1ea04             shr      rdx, 4
00000001424cf0c8  895614               mov      dword ptr [rsi + 0x14], edx
00000001424cf0cb  8b4610               mov      eax, dword ptr [rsi + 0x10]
00000001424cf0ce  0f57c0               xorps    xmm0, xmm0
00000001424cf0d1  488d0c80             lea      rcx, [rax + rax*4]
00000001424cf0d5  488b4608             mov      rax, qword ptr [rsi + 8]
00000001424cf0d9  0f110488             movups   xmmword ptr [rax + rcx*4], xmm0
00000001424cf0dd  4c8d0488             lea      r8, [rax + rcx*4]
00000001424cf0e1  45897810             mov      dword ptr [r8 + 0x10], r15d
00000001424cf0e5  4d8d7010             lea      r14, [r8 + 0x10]
00000001424cf0e9  ff4610               inc      dword ptr [rsi + 0x10]
00000001424cf0ec  488b0f               mov      rcx, qword ptr [rdi]
00000001424cf0ef  488bd9               mov      rbx, rcx
00000001424cf0f2  0fb601               movzx    eax, byte ptr [rcx]
00000001424cf0f5  84c0                 test     al, al
00000001424cf0f7  7416                 je       0x1424cf10f
00000001424cf0f9  0f1f8000000000       nop      dword ptr [rax]
00000001424cf100  3c3a                 cmp      al, 0x3a
00000001424cf102  7412                 je       0x1424cf116
00000001424cf104  0fb64301             movzx    eax, byte ptr [rbx + 1]
00000001424cf108  48ffc3               inc      rbx
00000001424cf10b  84c0                 test     al, al
00000001424cf10d  75f1                 jne      0x1424cf100
00000001424cf10f  32c0                 xor      al, al
00000001424cf111  e91fffffff           jmp      0x1424cf035
00000001424cf116  4885db               test     rbx, rbx
00000001424cf119  74f4                 je       0x1424cf10f
00000001424cf11b  483bcb               cmp      rcx, rbx
00000001424cf11e  731c                 jae      0x1424cf13c
00000001424cf120  488b0f               mov      rcx, qword ptr [rdi]
00000001424cf123  0fb601               movzx    eax, byte ptr [rcx]
00000001424cf126  3c20                 cmp      al, 0x20
00000001424cf128  7406                 je       0x1424cf130
00000001424cf12a  2c09                 sub      al, 9
00000001424cf12c  3c04                 cmp      al, 4
00000001424cf12e  770c                 ja       0x1424cf13c
00000001424cf130  488d4101             lea      rax, [rcx + 1]
00000001424cf134  488907               mov      qword ptr [rdi], rax
00000001424cf137  483bc3               cmp      rax, rbx
00000001424cf13a  72e4                 jb       0x1424cf120
00000001424cf13c  488b0f               mov      rcx, qword ptr [rdi]
00000001424cf13f  483bcb               cmp      rcx, rbx
00000001424cf142  73cb                 jae      0x1424cf10f
00000001424cf144  488bd3               mov      rdx, rbx
00000001424cf147  44887c2478           mov      byte ptr [rsp + 0x78], r15b
00000001424cf14c  482bd1               sub      rdx, rcx
00000001424cf14f  4c8d4c2478           lea      r9, [rsp + 0x78]
00000001424cf154  e877fefbff           call     0x14248efd0
00000001424cf159  44387c2478           cmp      byte ptr [rsp + 0x78], r15b
00000001424cf15e  75af                 jne      0x1424cf10f
00000001424cf160  4885c0               test     rax, rax
00000001424cf163  74aa                 je       0x1424cf10f
00000001424cf165  48ffc0               inc      rax
00000001424cf168  488d5301             lea      rdx, [rbx + 1]
00000001424cf16c  480107               add      qword ptr [rdi], rax
00000001424cf16f  488b0f               mov      rcx, qword ptr [rdi]
00000001424cf172  0fb602               movzx    eax, byte ptr [rdx]
00000001424cf175  2c30                 sub      al, 0x30
00000001424cf177  3c09                 cmp      al, 9
00000001424cf179  7705                 ja       0x1424cf180
00000001424cf17b  48ffc2               inc      rdx
00000001424cf17e  ebf2                 jmp      0x1424cf172
00000001424cf180  483bca               cmp      rcx, rdx
00000001424cf183  738a                 jae      0x1424cf10f
00000001424cf185  0fb601               movzx    eax, byte ptr [rcx]
00000001424cf188  3c20                 cmp      al, 0x20
00000001424cf18a  7406                 je       0x1424cf192
00000001424cf18c  2c09                 sub      al, 9
00000001424cf18e  3c04                 cmp      al, 4
00000001424cf190  770b                 ja       0x1424cf19d
00000001424cf192  48ffc1               inc      rcx
00000001424cf195  48890f               mov      qword ptr [rdi], rcx
00000001424cf198  483bca               cmp      rcx, rdx
00000001424cf19b  72e8                 jb       0x1424cf185
00000001424cf19d  483bca               cmp      rcx, rdx
00000001424cf1a0  0f8369ffffff         jae      0x1424cf10f
00000001424cf1a6  482bd1               sub      rdx, rcx
00000001424cf1a9  4488bc2480000000     mov      byte ptr [rsp + 0x80], r15b
00000001424cf1b1  4c8d8c2480000000     lea      r9, [rsp + 0x80]
00000001424cf1b9  4d8bc6               mov      r8, r14
00000001424cf1bc  e84f1b1d00           call     0x1426a0d10
00000001424cf1c1  4438bc2480000000     cmp      byte ptr [rsp + 0x80], r15b
00000001424cf1c9  0f8540ffffff         jne      0x1424cf10f
00000001424cf1cf  4885c0               test     rax, rax
00000001424cf1d2  0f8437ffffff         je       0x1424cf10f
00000001424cf1d8  480107               add      qword ptr [rdi], rax
00000001424cf1db  488b07               mov      rax, qword ptr [rdi]
00000001424cf1de  e94bfeffff           jmp      0x1424cf02e
