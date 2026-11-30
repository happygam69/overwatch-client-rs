; 0x140cc2c40..0x140cc2ea4 linear .pdata disassembly
0000000140cc2c40  4c8bdc               mov      r11, rsp
0000000140cc2c43  55                   push     rbp
0000000140cc2c44  4155                 push     r13
0000000140cc2c46  4157                 push     r15
0000000140cc2c48  4883ec60             sub      rsp, 0x60
0000000140cc2c4c  488b4108             mov      rax, qword ptr [rcx + 8]
0000000140cc2c50  4c8be9               mov      r13, rcx
0000000140cc2c53  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000140cc2c5d  4803c1               add      rax, rcx
0000000140cc2c60  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000140cc2c6a  48c1c822             ror      rax, 0x22
0000000140cc2c6e  4963ada8000000       movsxd   rbp, dword ptr [r13 + 0xa8]
0000000140cc2c75  4833c1               xor      rax, rcx
0000000140cc2c78  48c1c82b             ror      rax, 0x2b
0000000140cc2c7c  4c8b7828             mov      r15, qword ptr [rax + 0x28]
0000000140cc2c80  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cc2c8a  4c2bf8               sub      r15, rax
0000000140cc2c8d  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cc2c97  4c33f8               xor      r15, rax
0000000140cc2c9a  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cc2ca4  4c2bf8               sub      r15, rax
0000000140cc2ca7  4885ed               test     rbp, rbp
0000000140cc2caa  0f8ee1010000         jle      0x140cc2e91
0000000140cc2cb0  49895b10             mov      qword ptr [r11 + 0x10], rbx
0000000140cc2cb4  498d4f0c             lea      rcx, [r15 + 0xc]
0000000140cc2cb8  49897318             mov      qword ptr [r11 + 0x18], rsi
0000000140cc2cbc  48bb72c09b0b3501cc73 movabs   rbx, 0x73cc01350b9bc072
0000000140cc2cc6  49897b20             mov      qword ptr [r11 + 0x20], rdi
0000000140cc2cca  48be0c6c111d537a3118 movabs   rsi, 0x18317a531d116c0c
0000000140cc2cd4  4d8963e0             mov      qword ptr [r11 - 0x20], r12
0000000140cc2cd8  48bfd35b4c36bd4d4e70 movabs   rdi, 0x704e4dbd364c5bd3
0000000140cc2ce2  4d8973d8             mov      qword ptr [r11 - 0x28], r14
0000000140cc2ce6  4533f6               xor      r14d, r14d
0000000140cc2ce9  0f1f8000000000       nop      dword ptr [rax]
0000000140cc2cf0  4d8ba5a0000000       mov      r12, qword ptr [r13 + 0xa0]
0000000140cc2cf7  4c8bc1               mov      r8, rcx
0000000140cc2cfa  410fb65708           movzx    edx, byte ptr [r15 + 8]
0000000140cc2cff  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cc2d04  4d03e6               add      r12, r14
0000000140cc2d07  e884488aff           call     0x140567590
0000000140cc2d0c  458b442418           mov      r8d, dword ptr [r12 + 0x18]
0000000140cc2d11  418bc0               mov      eax, r8d
0000000140cc2d14  498b4f18             mov      rcx, qword ptr [r15 + 0x18]
0000000140cc2d18  25ff0f0000           and      eax, 0xfff
0000000140cc2d1d  4833cb               xor      rcx, rbx
0000000140cc2d20  48c1e004             shl      rax, 4
0000000140cc2d24  4803cf               add      rcx, rdi
0000000140cc2d27  4803c6               add      rax, rsi
0000000140cc2d2a  48c1c926             ror      rcx, 0x26
0000000140cc2d2e  8b540808             mov      edx, dword ptr [rax + rcx + 8]
0000000140cc2d32  85d2                 test     edx, edx
0000000140cc2d34  742c                 je       0x140cc2d62
0000000140cc2d36  488b0408             mov      rax, qword ptr [rax + rcx]
0000000140cc2d3a  ffca                 dec      edx
0000000140cc2d3c  48c1e204             shl      rdx, 4
0000000140cc2d40  4803d0               add      rdx, rax
0000000140cc2d43  483bc2               cmp      rax, rdx
0000000140cc2d46  771a                 ja       0x140cc2d62
0000000140cc2d48  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cc2d50  443900               cmp      dword ptr [rax], r8d
0000000140cc2d53  0f8442010000         je       0x140cc2e9b
0000000140cc2d59  4883c010             add      rax, 0x10
0000000140cc2d5d  483bc2               cmp      rax, rdx
0000000140cc2d60  76ee                 jbe      0x140cc2d50
0000000140cc2d62  33ff                 xor      edi, edi
0000000140cc2d64  807c243000           cmp      byte ptr [rsp + 0x30], 0
0000000140cc2d69  741c                 je       0x140cc2d87
0000000140cc2d6b  488b542438           mov      rdx, qword ptr [rsp + 0x38]
0000000140cc2d70  b900000000           mov      ecx, 0
0000000140cc2d75  8b02                 mov      eax, dword ptr [rdx]
0000000140cc2d77  90                   nop      
0000000140cc2d78  0500f0ffff           add      eax, 0xfffff000
0000000140cc2d7d  a900f0ffff           test     eax, 0xfffff000
0000000140cc2d82  0f45c8               cmovne   ecx, eax
0000000140cc2d85  870a                 xchg     dword ptr [rdx], ecx
0000000140cc2d87  4885ff               test     rdi, rdi
0000000140cc2d8a  0f84c3000000         je       0x140cc2e53
0000000140cc2d90  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc2d95  498d8dd0100000       lea      rcx, [r13 + 0x10d0]
0000000140cc2d9c  e8cfb8fdff           call     0x140c9e670
0000000140cc2da1  4d8d85d0100000       lea      r8, [r13 + 0x10d0]
0000000140cc2da8  498bcd               mov      rcx, r13
0000000140cc2dab  488d542440           lea      rdx, [rsp + 0x40]
0000000140cc2db0  e8fb47feff           call     0x140ca75b0
0000000140cc2db5  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140cc2dba  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cc2dbf  0f58442440           addps    xmm0, xmmword ptr [rsp + 0x40]
0000000140cc2dc4  488bd7               mov      rdx, rdi
0000000140cc2dc7  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cc2dcc  e8cfdd0c00           call     0x140d90ba0
0000000140cc2dd1  0fb6f0               movzx    esi, al
0000000140cc2dd4  413a74241c           cmp      sil, byte ptr [r12 + 0x1c]
0000000140cc2dd9  7464                 je       0x140cc2e3f
0000000140cc2ddb  498bcc               mov      rcx, r12
0000000140cc2dde  e8dd0c0b00           call     0x140d73ac0
0000000140cc2de3  488bf8               mov      rdi, rax
0000000140cc2de6  488b4838             mov      rcx, qword ptr [rax + 0x38]
0000000140cc2dea  488b11               mov      rdx, qword ptr [rcx]
0000000140cc2ded  4c8b82b0000000       mov      r8, qword ptr [rdx + 0xb0]
0000000140cc2df4  b201                 mov      dl, 1
0000000140cc2df6  41ffd0               call     r8
0000000140cc2df9  488d942480000000     lea      rdx, [rsp + 0x80]
0000000140cc2e01  488bcf               mov      rcx, rdi
0000000140cc2e04  488bd8               mov      rbx, rax
0000000140cc2e07  e884024801           call     0x142143090
0000000140cc2e0c  488bd3               mov      rdx, rbx
0000000140cc2e0f  488b08               mov      rcx, qword ptr [rax]
0000000140cc2e12  48894b18             mov      qword ptr [rbx + 0x18], rcx
0000000140cc2e16  0fb74f40             movzx    ecx, word ptr [rdi + 0x40]
0000000140cc2e1a  66894b20             mov      word ptr [rbx + 0x20], cx
0000000140cc2e1e  8bce                 mov      ecx, esi
0000000140cc2e20  83f101               xor      ecx, 1
0000000140cc2e23  ffc1                 inc      ecx
0000000140cc2e25  894b30               mov      dword ptr [rbx + 0x30], ecx
0000000140cc2e28  410fb74c240a         movzx    ecx, word ptr [r12 + 0xa]
0000000140cc2e2e  66894b34             mov      word ptr [rbx + 0x34], cx
0000000140cc2e32  488bcf               mov      rcx, rdi
0000000140cc2e35  e8f6f74701           call     0x142142630
0000000140cc2e3a  418874241c           mov      byte ptr [r12 + 0x1c], sil
0000000140cc2e3f  48be0c6c111d537a3118 movabs   rsi, 0x18317a531d116c0c
0000000140cc2e49  48bb72c09b0b3501cc73 movabs   rbx, 0x73cc01350b9bc072
0000000140cc2e53  4983c620             add      r14, 0x20
0000000140cc2e57  498d4f0c             lea      rcx, [r15 + 0xc]
0000000140cc2e5b  48bfd35b4c36bd4d4e70 movabs   rdi, 0x704e4dbd364c5bd3
0000000140cc2e65  4883ed01             sub      rbp, 1
0000000140cc2e69  0f8581feffff         jne      0x140cc2cf0
0000000140cc2e6f  4c8b742450           mov      r14, qword ptr [rsp + 0x50]
0000000140cc2e74  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000140cc2e79  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000140cc2e81  488bb42490000000     mov      rsi, qword ptr [rsp + 0x90]
0000000140cc2e89  488b9c2488000000     mov      rbx, qword ptr [rsp + 0x88]
0000000140cc2e91  4883c460             add      rsp, 0x60
0000000140cc2e95  415f                 pop      r15
0000000140cc2e97  415d                 pop      r13
0000000140cc2e99  5d                   pop      rbp
0000000140cc2e9a  c3                   ret      
0000000140cc2e9b  488b7808             mov      rdi, qword ptr [rax + 8]
0000000140cc2e9f  e9c0feffff           jmp      0x140cc2d64
