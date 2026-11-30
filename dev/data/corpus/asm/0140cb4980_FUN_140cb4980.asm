; 0x140cb4980..0x140cb4b56 linear .pdata disassembly
0000000140cb4980  4056                 push     rsi
0000000140cb4982  4881ecc0000000       sub      rsp, 0xc0
0000000140cb4989  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb4991  498bf0               mov      rsi, r8
0000000140cb4994  0f29b42490000000     movaps   xmmword ptr [rsp + 0x90], xmm6
0000000140cb499c  0f28f3               movaps   xmm6, xmm3
0000000140cb499f  7527                 jne      0x140cb49c8
0000000140cb49a1  4d85c0               test     r8, r8
0000000140cb49a4  0f849b010000         je       0x140cb4b45
0000000140cb49aa  498b00               mov      rax, qword ptr [r8]
0000000140cb49ad  ba05000000           mov      edx, 5
0000000140cb49b2  498bc8               mov      rcx, r8
0000000140cb49b5  0f28b42490000000     movaps   xmm6, xmmword ptr [rsp + 0x90]
0000000140cb49bd  4881c4c0000000       add      rsp, 0xc0
0000000140cb49c4  5e                   pop      rsi
0000000140cb49c5  48ff20               jmp      qword ptr [rax]
0000000140cb49c8  48899c24d8000000     mov      qword ptr [rsp + 0xd8], rbx
0000000140cb49d0  488d0539b74502       lea      rax, [rip + 0x245b739]
0000000140cb49d7  4889ac24e0000000     mov      qword ptr [rsp + 0xe0], rbp
0000000140cb49df  8b2a                 mov      ebp, dword ptr [rdx]
0000000140cb49e1  4889bc24e8000000     mov      qword ptr [rsp + 0xe8], rdi
0000000140cb49e9  4c89a424b8000000     mov      qword ptr [rsp + 0xb8], r12
0000000140cb49f1  4533e4               xor      r12d, r12d
0000000140cb49f4  4c89ac24b0000000     mov      qword ptr [rsp + 0xb0], r13
0000000140cb49fc  448b6a10             mov      r13d, dword ptr [rdx + 0x10]
0000000140cb4a00  4c89b424a8000000     mov      qword ptr [rsp + 0xa8], r14
0000000140cb4a08  4c8db190060000       lea      r14, [rcx + 0x690]
0000000140cb4a0f  418b7e08             mov      edi, dword ptr [r14 + 8]
0000000140cb4a13  83ef01               sub      edi, 1
0000000140cb4a16  4c89bc24a0000000     mov      qword ptr [rsp + 0xa0], r15
0000000140cb4a1e  4c8b7a08             mov      r15, qword ptr [rdx + 8]
0000000140cb4a22  f30f11742448         movss    dword ptr [rsp + 0x48], xmm6
0000000140cb4a28  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000140cb4a2d  896c2438             mov      dword ptr [rsp + 0x38], ebp
0000000140cb4a31  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000140cb4a36  44896c244c           mov      dword ptr [rsp + 0x4c], r13d
0000000140cb4a3b  4889742458           mov      qword ptr [rsp + 0x58], rsi
0000000140cb4a40  c7442450ffffffff     mov      dword ptr [rsp + 0x50], 0xffffffff
0000000140cb4a48  7876                 js       0x140cb4ac0
0000000140cb4a4a  4863c7               movsxd   rax, edi
0000000140cb4a4d  488d1c40             lea      rbx, [rax + rax*2]
0000000140cb4a51  48c1e304             shl      rbx, 4
0000000140cb4a55  49031e               add      rbx, qword ptr [r14]
0000000140cb4a58  396b08               cmp      dword ptr [rbx + 8], ebp
0000000140cb4a5b  7506                 jne      0x140cb4a63
0000000140cb4a5d  4c397b10             cmp      qword ptr [rbx + 0x10], r15
0000000140cb4a61  740e                 je       0x140cb4a71
0000000140cb4a63  ffcf                 dec      edi
0000000140cb4a65  4883eb30             sub      rbx, 0x30
0000000140cb4a69  4883e801             sub      rax, 1
0000000140cb4a6d  79e9                 jns      0x140cb4a58
0000000140cb4a6f  eb4f                 jmp      0x140cb4ac0
0000000140cb4a71  488b4b28             mov      rcx, qword ptr [rbx + 0x28]
0000000140cb4a75  44396b1c             cmp      dword ptr [rbx + 0x1c], r13d
0000000140cb4a79  7527                 jne      0x140cb4aa2
0000000140cb4a7b  4885c9               test     rcx, rcx
0000000140cb4a7e  7405                 je       0x140cb4a85
0000000140cb4a80  e81bad8cff           call     0x14057f7a0
0000000140cb4a85  f30f117318           movss    dword ptr [rbx + 0x18], xmm6
0000000140cb4a8a  896b08               mov      dword ptr [rbx + 8], ebp
0000000140cb4a8d  4c897b10             mov      qword ptr [rbx + 0x10], r15
0000000140cb4a91  44896b1c             mov      dword ptr [rbx + 0x1c], r13d
0000000140cb4a95  c74320ffffffff       mov      dword ptr [rbx + 0x20], 0xffffffff
0000000140cb4a9c  48897328             mov      qword ptr [rbx + 0x28], rsi
0000000140cb4aa0  eb6b                 jmp      0x140cb4b0d
0000000140cb4aa2  4885c9               test     rcx, rcx
0000000140cb4aa5  7409                 je       0x140cb4ab0
0000000140cb4aa7  e8f4ac8cff           call     0x14057f7a0
0000000140cb4aac  4c896328             mov      qword ptr [rbx + 0x28], r12
0000000140cb4ab0  448bc7               mov      r8d, edi
0000000140cb4ab3  488d542460           lea      rdx, [rsp + 0x60]
0000000140cb4ab8  498bce               mov      rcx, r14
0000000140cb4abb  e88041ffff           call     0x140ca8c40
0000000140cb4ac0  49634608             movsxd   rax, dword ptr [r14 + 8]
0000000140cb4ac4  85c0                 test     eax, eax
0000000140cb4ac6  7435                 je       0x140cb4afd
0000000140cb4ac8  498b16               mov      rdx, qword ptr [r14]
0000000140cb4acb  4c8d0440             lea      r8, [rax + rax*2]
0000000140cb4acf  49c1e004             shl      r8, 4
0000000140cb4ad3  488d8424d0000000     lea      rax, [rsp + 0xd0]
0000000140cb4adb  4c03c2               add      r8, rdx
0000000140cb4ade  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb4ae3  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000140cb4ae8  488d8c24d0000000     lea      rcx, [rsp + 0xd0]
0000000140cb4af0  e8abecacff           call     0x1407837a0
0000000140cb4af5  448ba424d0000000     mov      r12d, dword ptr [rsp + 0xd0]
0000000140cb4afd  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cb4b02  418bd4               mov      edx, r12d
0000000140cb4b05  498bce               mov      rcx, r14
0000000140cb4b08  e893a4ffff           call     0x140caefa0
0000000140cb4b0d  4c8bb424a8000000     mov      r14, qword ptr [rsp + 0xa8]
0000000140cb4b15  4c8bac24b0000000     mov      r13, qword ptr [rsp + 0xb0]
0000000140cb4b1d  4c8ba424b8000000     mov      r12, qword ptr [rsp + 0xb8]
0000000140cb4b25  488bbc24e8000000     mov      rdi, qword ptr [rsp + 0xe8]
0000000140cb4b2d  488bac24e0000000     mov      rbp, qword ptr [rsp + 0xe0]
0000000140cb4b35  488b9c24d8000000     mov      rbx, qword ptr [rsp + 0xd8]
0000000140cb4b3d  4c8bbc24a0000000     mov      r15, qword ptr [rsp + 0xa0]
0000000140cb4b45  0f28b42490000000     movaps   xmm6, xmmword ptr [rsp + 0x90]
0000000140cb4b4d  4881c4c0000000       add      rsp, 0xc0
0000000140cb4b54  5e                   pop      rsi
0000000140cb4b55  c3                   ret      
