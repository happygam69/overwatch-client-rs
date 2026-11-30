; 0x141c57970..0x141c57b3f linear .pdata disassembly
0000000141c57970  4057                 push     rdi
0000000141c57972  4883ec30             sub      rsp, 0x30
0000000141c57976  488bf9               mov      rdi, rcx
0000000141c57979  488b4940             mov      rcx, qword ptr [rcx + 0x40]
0000000141c5797d  4885c9               test     rcx, rcx
0000000141c57980  7405                 je       0x141c57987
0000000141c57982  e8e9ffffff           call     0x141c57970
0000000141c57987  8b5738               mov      edx, dword ptr [rdi + 0x38]
0000000141c5798a  8d4201               lea      eax, [rdx + 1]
0000000141c5798d  894738               mov      dword ptr [rdi + 0x38], eax
0000000141c57990  85d2                 test     edx, edx
0000000141c57992  0f8fa1010000         jg       0x141c57b39
0000000141c57998  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000141c5799d  b808000000           mov      eax, 8
0000000141c579a2  48896c2448           mov      qword ptr [rsp + 0x48], rbp
0000000141c579a7  4c89742428           mov      qword ptr [rsp + 0x28], r14
0000000141c579ac  41be01000000         mov      r14d, 1
0000000141c579b2  418bde               mov      ebx, r14d
0000000141c579b5  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000141c579ba  395f30               cmp      dword ptr [rdi + 0x30], ebx
0000000141c579bd  49c7c7ffffffff       mov      r15, 0xffffffffffffffff
0000000141c579c4  0f4f5f30             cmovg    ebx, dword ptr [rdi + 0x30]
0000000141c579c8  4863eb               movsxd   rbp, ebx
0000000141c579cb  48f7e5               mul      rbp
0000000141c579ce  490f42c7             cmovb    rax, r15
0000000141c579d2  33d2                 xor      edx, edx
0000000141c579d4  488bc8               mov      rcx, rax
0000000141c579d7  e85485f5ff           call     0x141baff30
0000000141c579dc  8d14dd00000000       lea      edx, [rbx*8]
0000000141c579e3  48894710             mov      qword ptr [rdi + 0x10], rax
0000000141c579e7  488bc8               mov      rcx, rax
0000000141c579ea  e841bafcff           call     0x141c23430
0000000141c579ef  4c8b057a075302       mov      r8, qword ptr [rip + 0x253077a]
0000000141c579f6  4d85c0               test     r8, r8
0000000141c579f9  7435                 je       0x141c57a30
0000000141c579fb  0f1f440000           nop      dword ptr [rax + rax]
0000000141c57a00  498b4818             mov      rcx, qword ptr [r8 + 0x18]
0000000141c57a04  488bc7               mov      rax, rdi
0000000141c57a07  483bc1               cmp      rax, rcx
0000000141c57a0a  740b                 je       0x141c57a17
0000000141c57a0c  488b4040             mov      rax, qword ptr [rax + 0x40]
0000000141c57a10  4885c0               test     rax, rax
0000000141c57a13  75f2                 jne      0x141c57a07
0000000141c57a15  eb11                 jmp      0x141c57a28
0000000141c57a17  410fb75008           movzx    edx, word ptr [r8 + 8]
0000000141c57a1c  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000141c57a20  498b4010             mov      rax, qword ptr [r8 + 0x10]
0000000141c57a24  488904d1             mov      qword ptr [rcx + rdx*8], rax
0000000141c57a28  4d8b00               mov      r8, qword ptr [r8]
0000000141c57a2b  4d85c0               test     r8, r8
0000000141c57a2e  75d0                 jne      0x141c57a00
0000000141c57a30  48837f2000           cmp      qword ptr [rdi + 0x20], 0
0000000141c57a35  7477                 je       0x141c57aae
0000000141c57a37  b820000000           mov      eax, 0x20
0000000141c57a3c  4889742450           mov      qword ptr [rsp + 0x50], rsi
0000000141c57a41  48f7e5               mul      rbp
0000000141c57a44  490f42c7             cmovb    rax, r15
0000000141c57a48  33d2                 xor      edx, edx
0000000141c57a4a  488bc8               mov      rcx, rax
0000000141c57a4d  e8de84f5ff           call     0x141baff30
0000000141c57a52  33db                 xor      ebx, ebx
0000000141c57a54  488bf0               mov      rsi, rax
0000000141c57a57  4885c0               test     rax, rax
0000000141c57a5a  7418                 je       0x141c57a74
0000000141c57a5c  4885ed               test     rbp, rbp
0000000141c57a5f  7416                 je       0x141c57a77
0000000141c57a61  48c1e505             shl      rbp, 5
0000000141c57a65  33d2                 xor      edx, edx
0000000141c57a67  4c8bc5               mov      r8, rbp
0000000141c57a6a  488bc8               mov      rcx, rax
0000000141c57a6d  e8de6e2a01           call     0x142efe950
0000000141c57a72  eb03                 jmp      0x141c57a77
0000000141c57a74  488bf3               mov      rsi, rbx
0000000141c57a77  48897728             mov      qword ptr [rdi + 0x28], rsi
0000000141c57a7b  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000141c57a80  395f30               cmp      dword ptr [rdi + 0x30], ebx
0000000141c57a83  7e29                 jle      0x141c57aae
0000000141c57a85  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000141c57a90  488b5720             mov      rdx, qword ptr [rdi + 0x20]
0000000141c57a94  448bc3               mov      r8d, ebx
0000000141c57a97  4863cb               movsxd   rcx, ebx
0000000141c57a9a  48c1e105             shl      rcx, 5
0000000141c57a9e  48034f28             add      rcx, qword ptr [rdi + 0x28]
0000000141c57aa2  e8f9000000           call     0x141c57ba0
0000000141c57aa7  ffc3                 inc      ebx
0000000141c57aa9  3b5f30               cmp      ebx, dword ptr [rdi + 0x30]
0000000141c57aac  7ce2                 jl       0x141c57a90
0000000141c57aae  44397734             cmp      dword ptr [rdi + 0x34], r14d
0000000141c57ab2  b808000000           mov      eax, 8
0000000141c57ab7  440f4f7734           cmovg    r14d, dword ptr [rdi + 0x34]
0000000141c57abc  4963ce               movsxd   rcx, r14d
0000000141c57abf  48f7e1               mul      rcx
0000000141c57ac2  490f42c7             cmovb    rax, r15
0000000141c57ac6  33d2                 xor      edx, edx
0000000141c57ac8  488bc8               mov      rcx, rax
0000000141c57acb  e86084f5ff           call     0x141baff30
0000000141c57ad0  428d14f500000000     lea      edx, [r14*8]
0000000141c57ad8  48894718             mov      qword ptr [rdi + 0x18], rax
0000000141c57adc  488bc8               mov      rcx, rax
0000000141c57adf  e84cb9fcff           call     0x141c23430
0000000141c57ae4  4c8b058d065302       mov      r8, qword ptr [rip + 0x253068d]
0000000141c57aeb  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000141c57af0  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000141c57af5  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000141c57afa  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000141c57aff  4d85c0               test     r8, r8
0000000141c57b02  7435                 je       0x141c57b39
0000000141c57b04  498b4818             mov      rcx, qword ptr [r8 + 0x18]
0000000141c57b08  488bc7               mov      rax, rdi
0000000141c57b0b  0f1f440000           nop      dword ptr [rax + rax]
0000000141c57b10  483bc1               cmp      rax, rcx
0000000141c57b13  740b                 je       0x141c57b20
0000000141c57b15  488b4040             mov      rax, qword ptr [rax + 0x40]
0000000141c57b19  4885c0               test     rax, rax
0000000141c57b1c  75f2                 jne      0x141c57b10
0000000141c57b1e  eb11                 jmp      0x141c57b31
0000000141c57b20  410fb75008           movzx    edx, word ptr [r8 + 8]
0000000141c57b25  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
0000000141c57b29  498b4010             mov      rax, qword ptr [r8 + 0x10]
0000000141c57b2d  488904d1             mov      qword ptr [rcx + rdx*8], rax
0000000141c57b31  4d8b00               mov      r8, qword ptr [r8]
0000000141c57b34  4d85c0               test     r8, r8
0000000141c57b37  75cb                 jne      0x141c57b04
0000000141c57b39  4883c430             add      rsp, 0x30
0000000141c57b3d  5f                   pop      rdi
0000000141c57b3e  c3                   ret      
