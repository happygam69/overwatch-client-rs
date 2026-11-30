; 0x142cc45a0..0x142cc47ce linear .pdata disassembly
0000000142cc45a0  4c8bdc               mov      r11, rsp
0000000142cc45a3  53                   push     rbx
0000000142cc45a4  4881ecd0000000       sub      rsp, 0xd0
0000000142cc45ab  b8ff3f0000           mov      eax, 0x3fff
0000000142cc45b0  498bd8               mov      rbx, r8
0000000142cc45b3  663bc1               cmp      ax, cx
0000000142cc45b6  0f8609020000         jbe      0x142cc47c5
0000000142cc45bc  488b05fdc55d01       mov      rax, qword ptr [rip + 0x15dc5fd]
0000000142cc45c3  440fb7c9             movzx    r9d, cx
0000000142cc45c7  4a8b0cc8             mov      rcx, qword ptr [rax + r9*8]
0000000142cc45cb  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc45d5  483bc8               cmp      rcx, rax
0000000142cc45d8  0f84e7010000         je       0x142cc47c5
0000000142cc45de  49897b18             mov      qword ptr [r11 + 0x18], rdi
0000000142cc45e2  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc45ec  48bfb25f4dd4889b26b3 movabs   rdi, 0xb3269b88d44d5fb2
0000000142cc45f6  48c744244800000000   mov      qword ptr [rsp + 0x48], 0
0000000142cc45ff  4803f9               add      rdi, rcx
0000000142cc4602  48c744244000000000   mov      qword ptr [rsp + 0x40], 0
0000000142cc460b  4833f8               xor      rdi, rax
0000000142cc460e  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142cc4613  4180787100           cmp      byte ptr [r8 + 0x71], 0
0000000142cc4618  498b4058             mov      rax, qword ptr [r8 + 0x58]
0000000142cc461c  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cc4621  498b4060             mov      rax, qword ptr [r8 + 0x60]
0000000142cc4625  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cc462a  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cc462f  0f84f3000000         je       0x142cc4728
0000000142cc4635  8b87a8040000         mov      eax, dword ptr [rdi + 0x4a8]
0000000142cc463b  85c0                 test     eax, eax
0000000142cc463d  0f8ee5000000         jle      0x142cc4728
0000000142cc4643  448b87ac040000       mov      r8d, dword ptr [rdi + 0x4ac]
0000000142cc464a  4c8b8fa0040000       mov      r9, qword ptr [rdi + 0x4a0]
0000000142cc4651  49896b08             mov      qword ptr [r11 + 8], rbp
0000000142cc4655  49897310             mov      qword ptr [r11 + 0x10], rsi
0000000142cc4659  443bc0               cmp      r8d, eax
0000000142cc465c  7d0c                 jge      0x142cc466a
0000000142cc465e  418d4001             lea      eax, [r8 + 1]
0000000142cc4662  8987ac040000         mov      dword ptr [rdi + 0x4ac], eax
0000000142cc4668  eb1e                 jmp      0x142cc4688
0000000142cc466a  8b8fb0040000         mov      ecx, dword ptr [rdi + 0x4b0]
0000000142cc4670  8d4101               lea      eax, [rcx + 1]
0000000142cc4673  99                   cdq      
0000000142cc4674  41f7f8               idiv     r8d
0000000142cc4677  428d0401             lea      eax, [rcx + r8]
0000000142cc467b  8997b0040000         mov      dword ptr [rdi + 0x4b0], edx
0000000142cc4681  99                   cdq      
0000000142cc4682  41f7f8               idiv     r8d
0000000142cc4685  448bc2               mov      r8d, edx
0000000142cc4688  4963c0               movsxd   rax, r8d
0000000142cc468b  4869e8a00a0000       imul     rbp, rax, 0xaa0
0000000142cc4692  4903e9               add      rbp, r9
0000000142cc4695  488b8d800a0000       mov      rcx, qword ptr [rbp + 0xa80]
0000000142cc469c  488db580000000       lea      rsi, [rbp + 0x80]
0000000142cc46a3  483bce               cmp      rcx, rsi
0000000142cc46a6  740c                 je       0x142cc46b4
0000000142cc46a8  e85398feff           call     0x142cadf00
0000000142cc46ad  4889b6000a0000       mov      qword ptr [rsi + 0xa00], rsi
0000000142cc46b4  48c786080a000020000000 mov      qword ptr [rsi + 0xa08], 0x20
0000000142cc46bf  8b8fb4040000         mov      ecx, dword ptr [rdi + 0x4b4]
0000000142cc46c5  488bb424e8000000     mov      rsi, qword ptr [rsp + 0xe8]
0000000142cc46cd  8d4101               lea      eax, [rcx + 1]
0000000142cc46d0  8987b4040000         mov      dword ptr [rdi + 0x4b4], eax
0000000142cc46d6  898d900a0000         mov      dword ptr [rbp + 0xa90], ecx
0000000142cc46dc  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cc46df  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142cc46e4  0f114500             movups   xmmword ptr [rbp], xmm0
0000000142cc46e8  0f104b10             movups   xmm1, xmmword ptr [rbx + 0x10]
0000000142cc46ec  0f114d10             movups   xmmword ptr [rbp + 0x10], xmm1
0000000142cc46f0  0f104320             movups   xmm0, xmmword ptr [rbx + 0x20]
0000000142cc46f4  0f114520             movups   xmmword ptr [rbp + 0x20], xmm0
0000000142cc46f8  0f104b30             movups   xmm1, xmmword ptr [rbx + 0x30]
0000000142cc46fc  0f114d30             movups   xmmword ptr [rbp + 0x30], xmm1
0000000142cc4700  0f104340             movups   xmm0, xmmword ptr [rbx + 0x40]
0000000142cc4704  0f114540             movups   xmmword ptr [rbp + 0x40], xmm0
0000000142cc4708  0f104b50             movups   xmm1, xmmword ptr [rbx + 0x50]
0000000142cc470c  0f114d50             movups   xmmword ptr [rbp + 0x50], xmm1
0000000142cc4710  0f104360             movups   xmm0, xmmword ptr [rbx + 0x60]
0000000142cc4714  0f114560             movups   xmmword ptr [rbp + 0x60], xmm0
0000000142cc4718  0f104b70             movups   xmm1, xmmword ptr [rbx + 0x70]
0000000142cc471c  0f114d70             movups   xmmword ptr [rbp + 0x70], xmm1
0000000142cc4720  488bac24e0000000     mov      rbp, qword ptr [rsp + 0xe0]
0000000142cc4728  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cc472b  488d8fb0010000       lea      rcx, [rdi + 0x1b0]
0000000142cc4732  488b4328             mov      rax, qword ptr [rbx + 0x28]
0000000142cc4736  4c8d442450           lea      r8, [rsp + 0x50]
0000000142cc473b  0f104b10             movups   xmm1, xmmword ptr [rbx + 0x10]
0000000142cc473f  488d542420           lea      rdx, [rsp + 0x20]
0000000142cc4744  440fb64b5e           movzx    r9d, byte ptr [rbx + 0x5e]
0000000142cc4749  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cc474e  f30f104320           movss    xmm0, dword ptr [rbx + 0x20]
0000000142cc4753  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc4757  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cc475c  0f104340             movups   xmm0, xmmword ptr [rbx + 0x40]
0000000142cc4760  4889842480000000     mov      qword ptr [rsp + 0x80], rax
0000000142cc4768  8b4330               mov      eax, dword ptr [rbx + 0x30]
0000000142cc476b  89842488000000       mov      dword ptr [rsp + 0x88], eax
0000000142cc4772  0fb74358             movzx    eax, word ptr [rbx + 0x58]
0000000142cc4776  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000142cc477e  f30f104350           movss    xmm0, dword ptr [rbx + 0x50]
0000000142cc4783  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cc4788  f30f104b54           movss    xmm1, dword ptr [rbx + 0x54]
0000000142cc478d  66898424c0000000     mov      word ptr [rsp + 0xc0], ax
0000000142cc4795  0fb64370             movzx    eax, byte ptr [rbx + 0x70]
0000000142cc4799  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc479d  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc47a1  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000142cc47a9  0f298c24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm1
0000000142cc47b1  888424c2000000       mov      byte ptr [rsp + 0xc2], al
0000000142cc47b8  e8538dffff           call     0x142cbd510
0000000142cc47bd  488bbc24f0000000     mov      rdi, qword ptr [rsp + 0xf0]
0000000142cc47c5  4881c4d0000000       add      rsp, 0xd0
0000000142cc47cc  5b                   pop      rbx
0000000142cc47cd  c3                   ret      
