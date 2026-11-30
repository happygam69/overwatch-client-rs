; 0x1424face0..0x1424fade1 linear .pdata disassembly
00000001424face0  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001424face5  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424facea  57                   push     rdi
00000001424faceb  4156                 push     r14
00000001424faced  4157                 push     r15
00000001424facef  4883ec30             sub      rsp, 0x30
00000001424facf3  498b01               mov      rax, qword ptr [r9]
00000001424facf6  4c8d5230             lea      r10, [rdx + 0x30]
00000001424facfa  4885c0               test     rax, rax
00000001424facfd  488be9               mov      rbp, rcx
00000001424fad00  b980000000           mov      ecx, 0x80
00000001424fad05  4c8bda               mov      r11, rdx
00000001424fad08  4c0f45d8             cmovne   r11, rax
00000001424fad0c  498bf1               mov      rsi, r9
00000001424fad0f  4d3bc2               cmp      r8, r10
00000001424fad12  498b4310             mov      rax, qword ptr [r11 + 0x10]
00000001424fad16  4c8b7018             mov      r14, qword ptr [rax + 0x18]
00000001424fad1a  b838000000           mov      eax, 0x38
00000001424fad1f  0f45c1               cmovne   eax, ecx
00000001424fad22  b990000000           mov      ecx, 0x90
00000001424fad27  4e8b3c18             mov      r15, qword ptr [rax + r11]
00000001424fad2b  b848000000           mov      eax, 0x48
00000001424fad30  0f45c1               cmovne   eax, ecx
00000001424fad33  4a8b3c18             mov      rdi, qword ptr [rax + r11]
00000001424fad37  4885ff               test     rdi, rdi
00000001424fad3a  0f848b000000         je       0x1424fadcb
00000001424fad40  49833b00             cmp      qword ptr [r11], 0
00000001424fad44  754a                 jne      0x1424fad90
00000001424fad46  488b442470           mov      rax, qword ptr [rsp + 0x70]
00000001424fad4b  48895c2450           mov      qword ptr [rsp + 0x50], rbx
00000001424fad50  488b08               mov      rcx, qword ptr [rax]
00000001424fad53  48890a               mov      qword ptr [rdx], rcx
00000001424fad56  488d4d78             lea      rcx, [rbp + 0x78]
00000001424fad5a  e831d9ffff           call     0x1424f8690
00000001424fad5f  488d4d38             lea      rcx, [rbp + 0x38]
00000001424fad63  488906               mov      qword ptr [rsi], rax
00000001424fad66  e8b59e1900           call     0x142694c20
00000001424fad6b  4c8b06               mov      r8, qword ptr [rsi]
00000001424fad6e  488d4d48             lea      rcx, [rbp + 0x48]
00000001424fad72  4c8bce               mov      r9, rsi
00000001424fad75  488d542420           lea      rdx, [rsp + 0x20]
00000001424fad7a  e8f1d7ffff           call     0x1424f8570
00000001424fad7f  488d4d38             lea      rcx, [rbp + 0x38]
00000001424fad83  e8c89e1900           call     0x142694c50
00000001424fad88  4c8b1e               mov      r11, qword ptr [rsi]
00000001424fad8b  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
00000001424fad90  488d4f38             lea      rcx, [rdi + 0x38]
00000001424fad94  4d8bc3               mov      r8, r11
00000001424fad97  488d542420           lea      rdx, [rsp + 0x20]
00000001424fad9c  e8ef83e8ff           call     0x142383190
00000001424fada1  807f2e00             cmp      byte ptr [rdi + 0x2e], 0
00000001424fada5  7524                 jne      0x1424fadcb
00000001424fada7  488d4f68             lea      rcx, [rdi + 0x68]
00000001424fadab  4c897708             mov      qword ptr [rdi + 8], r14
00000001424fadaf  4c897f10             mov      qword ptr [rdi + 0x10], r15
00000001424fadb3  c7472800000000       mov      dword ptr [rdi + 0x28], 0
00000001424fadba  c6472c01             mov      byte ptr [rdi + 0x2c], 1
00000001424fadbe  c6472e01             mov      byte ptr [rdi + 0x2e], 1
00000001424fadc2  e8093d1a00           call     0x14269ead0
00000001424fadc7  b001                 mov      al, 1
00000001424fadc9  eb02                 jmp      0x1424fadcd
00000001424fadcb  32c0                 xor      al, al
00000001424fadcd  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
00000001424fadd2  488b742460           mov      rsi, qword ptr [rsp + 0x60]
00000001424fadd7  4883c430             add      rsp, 0x30
00000001424faddb  415f                 pop      r15
00000001424faddd  415e                 pop      r14
00000001424faddf  5f                   pop      rdi
00000001424fade0  c3                   ret      
