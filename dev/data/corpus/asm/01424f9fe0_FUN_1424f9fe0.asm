; 0x1424f9fe0..0x1424fa0f8 linear .pdata disassembly
00000001424f9fe0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001424f9fe5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001424f9fea  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424f9fef  57                   push     rdi
00000001424f9ff0  4883ec40             sub      rsp, 0x40
00000001424f9ff4  488b4130             mov      rax, qword ptr [rcx + 0x30]
00000001424f9ff8  418bf9               mov      edi, r9d
00000001424f9ffb  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
00000001424fa000  498bf0               mov      rsi, r8
00000001424fa003  488bda               mov      rbx, rdx
00000001424fa006  4c8bd1               mov      r10, rcx
00000001424fa009  4885c0               test     rax, rax
00000001424fa00c  7463                 je       0x1424fa071
00000001424fa00e  0fb64030             movzx    eax, byte ptr [rax + 0x30]
00000001424fa012  84c0                 test     al, al
00000001424fa014  755b                 jne      0x1424fa071
00000001424fa016  488b4130             mov      rax, qword ptr [rcx + 0x30]
00000001424fa01a  8b480c               mov      ecx, dword ptr [rax + 0xc]
00000001424fa01d  488d41ff             lea      rax, [rcx - 1]
00000001424fa021  48f7d0               not      rax
00000001424fa024  4923c0               and      rax, r8
00000001424fa027  493bc0               cmp      rax, r8
00000001424fa02a  750a                 jne      0x1424fa036
00000001424fa02c  f7d9                 neg      ecx
00000001424fa02e  4123c9               and      ecx, r9d
00000001424fa031  413bc9               cmp      ecx, r9d
00000001424fa034  743b                 je       0x1424fa071
00000001424fa036  4c8b442470           mov      r8, qword ptr [rsp + 0x70]
00000001424fa03b  488d442450           lea      rax, [rsp + 0x50]
00000001424fa040  488b12               mov      rdx, qword ptr [rdx]
00000001424fa043  4c8bce               mov      r9, rsi
00000001424fa046  48896c2430           mov      qword ptr [rsp + 0x30], rbp
00000001424fa04b  498bca               mov      rcx, r10
00000001424fa04e  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001424fa053  897c2420             mov      dword ptr [rsp + 0x20], edi
00000001424fa057  c644245000           mov      byte ptr [rsp + 0x50], 0
00000001424fa05c  e85f110000           call     0x1424fb1c0
00000001424fa061  807c245000           cmp      byte ptr [rsp + 0x50], 0
00000001424fa066  7509                 jne      0x1424fa071
00000001424fa068  488b0b               mov      rcx, qword ptr [rbx]
00000001424fa06b  84c0                 test     al, al
00000001424fa06d  7432                 je       0x1424fa0a1
00000001424fa06f  eb55                 jmp      0x1424fa0c6
00000001424fa071  488b0b               mov      rcx, qword ptr [rbx]
00000001424fa074  4c8bce               mov      r9, rsi
00000001424fa077  488b542470           mov      rdx, qword ptr [rsp + 0x70]
00000001424fa07c  4883c130             add      rcx, 0x30
00000001424fa080  448bc7               mov      r8d, edi
00000001424fa083  48896c2420           mov      qword ptr [rsp + 0x20], rbp
00000001424fa088  e8e3431a00           call     0x14269e470
00000001424fa08d  85c0                 test     eax, eax
00000001424fa08f  7432                 je       0x1424fa0c3
00000001424fa091  448bc0               mov      r8d, eax
00000001424fa094  488bd6               mov      rdx, rsi
00000001424fa097  8bcf                 mov      ecx, edi
00000001424fa099  e8221e0000           call     0x1424fbec0
00000001424fa09e  488b0b               mov      rcx, qword ptr [rbx]
00000001424fa0a1  4885c9               test     rcx, rcx
00000001424fa0a4  7416                 je       0x1424fa0bc
00000001424fa0a6  b8ffffffff           mov      eax, 0xffffffff
00000001424fa0ab  f00fc14108           lock xadd dword ptr [rcx + 8], eax
00000001424fa0b0  83f801               cmp      eax, 1
00000001424fa0b3  7507                 jne      0x1424fa0bc
00000001424fa0b5  90                   nop      
00000001424fa0b6  488b01               mov      rax, qword ptr [rcx]
00000001424fa0b9  ff5008               call     qword ptr [rax + 8]
00000001424fa0bc  b808000000           mov      eax, 8
00000001424fa0c1  eb20                 jmp      0x1424fa0e3
00000001424fa0c3  488b0b               mov      rcx, qword ptr [rbx]
00000001424fa0c6  4885c9               test     rcx, rcx
00000001424fa0c9  7416                 je       0x1424fa0e1
00000001424fa0cb  b8ffffffff           mov      eax, 0xffffffff
00000001424fa0d0  f00fc14108           lock xadd dword ptr [rcx + 8], eax
00000001424fa0d5  83f801               cmp      eax, 1
00000001424fa0d8  7507                 jne      0x1424fa0e1
00000001424fa0da  90                   nop      
00000001424fa0db  488b01               mov      rax, qword ptr [rcx]
00000001424fa0de  ff5008               call     qword ptr [rax + 8]
00000001424fa0e1  33c0                 xor      eax, eax
00000001424fa0e3  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
00000001424fa0e8  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
00000001424fa0ed  488b742468           mov      rsi, qword ptr [rsp + 0x68]
00000001424fa0f2  4883c440             add      rsp, 0x40
00000001424fa0f6  5f                   pop      rdi
00000001424fa0f7  c3                   ret      
