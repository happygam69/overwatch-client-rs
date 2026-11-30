; 0x140651cd0..0x140651f1c linear .pdata disassembly
0000000140651cd0  4053                 push     rbx
0000000140651cd2  4881ec80000000       sub      rsp, 0x80
0000000140651cd9  83797003             cmp      dword ptr [rcx + 0x70], 3
0000000140651cdd  488bda               mov      rbx, rdx
0000000140651ce0  0f852d020000         jne      0x140651f13
0000000140651ce6  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000140651cf0  4889bc2498000000     mov      qword ptr [rsp + 0x98], rdi
0000000140651cf8  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
0000000140651d02  48030d6fd23503       add      rcx, qword ptr [rip + 0x335d26f]
0000000140651d09  4833c8               xor      rcx, rax
0000000140651d0c  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
0000000140651d16  4803c8               add      rcx, rax
0000000140651d19  0f84da000000         je       0x140651df9
0000000140651d1f  488b01               mov      rax, qword ptr [rcx]
0000000140651d22  ff5068               call     qword ptr [rax + 0x68]
0000000140651d25  84c0                 test     al, al
0000000140651d27  0f85cc000000         jne      0x140651df9
0000000140651d2d  448b03               mov      r8d, dword ptr [rbx]
0000000140651d30  488d1599f29202       lea      rdx, [rip + 0x292f299]
0000000140651d37  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651d3c  e8cf785601           call     0x141bb9610
0000000140651d41  41b901000000         mov      r9d, 1
0000000140651d47  4c8d442440           lea      r8, [rsp + 0x40]
0000000140651d4c  48ba514400000000e00d movabs   rdx, 0xde0000000004451
0000000140651d56  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140651d5b  e820a54c01           call     0x141b1c280
0000000140651d60  837c243410           cmp      dword ptr [rsp + 0x34], 0x10
0000000140651d65  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000140651d6a  488b0d9fd65203       mov      rcx, qword ptr [rip + 0x352d69f]
0000000140651d71  48bac005000000004002 movabs   rdx, 0x2400000000005c0
0000000140651d7b  4c0f474c2420         cmova    r9, qword ptr [rsp + 0x20]
0000000140651d81  49b8350300000000400a movabs   r8, 0xa40000000000335
0000000140651d8b  e88029f3ff           call     0x140584710
0000000140651d90  488b0d79d65203       mov      rcx, qword ptr [rip + 0x352d679]
0000000140651d97  e804d2ffff           call     0x14064efa0
0000000140651d9c  488d542420           lea      rdx, [rsp + 0x20]
0000000140651da1  488bf8               mov      rdi, rax
0000000140651da4  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140651da9  e8226e5601           call     0x141bb8bd0
0000000140651dae  488d8fc0010000       lea      rcx, [rdi + 0x1c0]
0000000140651db5  488bd0               mov      rdx, rax
0000000140651db8  488bd8               mov      rbx, rax
0000000140651dbb  e800885601           call     0x141bba5c0
0000000140651dc0  488b0f               mov      rcx, qword ptr [rdi]
0000000140651dc3  488b5120             mov      rdx, qword ptr [rcx + 0x20]
0000000140651dc7  488bcf               mov      rcx, rdi
0000000140651dca  ffd2                 call     rdx
0000000140651dcc  488bcb               mov      rcx, rbx
0000000140651dcf  e8cc705601           call     0x141bb8ea0
0000000140651dd4  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140651dd9  e8c2705601           call     0x141bb8ea0
0000000140651dde  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651de3  e8b8705601           call     0x141bb8ea0
0000000140651de8  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000140651df0  4881c480000000       add      rsp, 0x80
0000000140651df7  5b                   pop      rbx
0000000140651df8  c3                   ret      
0000000140651df9  33db                 xor      ebx, ebx
0000000140651dfb  4889b42490000000     mov      qword ptr [rsp + 0x90], rsi
0000000140651e03  381d320c2003         cmp      byte ptr [rip + 0x3200c32], bl
0000000140651e09  488d35f0e19aff       lea      rsi, [rip - 0x651e10]
0000000140651e10  743c                 je       0x140651e4e
0000000140651e12  f7051c0c2003ffffff00 test     dword ptr [rip + 0x3200c1c], 0xffffff
0000000140651e1c  8bd3                 mov      edx, ebx
0000000140651e1e  7628                 jbe      0x140651e48
0000000140651e20  8bc2                 mov      eax, edx
0000000140651e22  ffc2                 inc      edx
0000000140651e24  488d883c2a8503       lea      rcx, [rax + 0x3852a3c]
0000000140651e2b  83e007               and      eax, 7
0000000140651e2e  0fb68430302a8503     movzx    eax, byte ptr [rax + rsi + 0x3852a30]
0000000140651e36  300431               xor      byte ptr [rcx + rsi], al
0000000140651e39  8b05f90b2003         mov      eax, dword ptr [rip + 0x3200bf9]
0000000140651e3f  25ffffff00           and      eax, 0xffffff
0000000140651e44  3bd0                 cmp      edx, eax
0000000140651e46  72d8                 jb       0x140651e20
0000000140651e48  881ded0b2003         mov      byte ptr [rip + 0x3200bed], bl
0000000140651e4e  488b0dbbd55203       mov      rcx, qword ptr [rip + 0x352d5bb]
0000000140651e55  4c8d0de00b2003       lea      r9, [rip + 0x3200be0]
0000000140651e5c  48bac005000000004002 movabs   rdx, 0x2400000000005c0
0000000140651e66  49b8350300000000400a movabs   r8, 0xa40000000000335
0000000140651e70  e89b28f3ff           call     0x140584710
0000000140651e75  488b0d94d55203       mov      rcx, qword ptr [rip + 0x352d594]
0000000140651e7c  e81fd1ffff           call     0x14064efa0
0000000140651e81  381dc40b2003         cmp      byte ptr [rip + 0x3200bc4], bl
0000000140651e87  488bf8               mov      rdi, rax
0000000140651e8a  7440                 je       0x140651ecc
0000000140651e8c  f705b20b2003ffffff00 test     dword ptr [rip + 0x3200bb2], 0xffffff
0000000140651e96  762d                 jbe      0x140651ec5
0000000140651e98  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140651ea0  8bc3                 mov      eax, ebx
0000000140651ea2  83e007               and      eax, 7
0000000140651ea5  0fb68430402a8503     movzx    eax, byte ptr [rax + rsi + 0x3852a40]
0000000140651ead  3084334c2a8503       xor      byte ptr [rbx + rsi + 0x3852a4c], al
0000000140651eb4  ffc3                 inc      ebx
0000000140651eb6  8b058c0b2003         mov      eax, dword ptr [rip + 0x3200b8c]
0000000140651ebc  25ffffff00           and      eax, 0xffffff
0000000140651ec1  3bd8                 cmp      ebx, eax
0000000140651ec3  72db                 jb       0x140651ea0
0000000140651ec5  c6057f0b200300       mov      byte ptr [rip + 0x3200b7f], 0
0000000140651ecc  488d15790b2003       lea      rdx, [rip + 0x3200b79]
0000000140651ed3  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140651ed8  e8636e5601           call     0x141bb8d40
0000000140651edd  488d8fc0010000       lea      rcx, [rdi + 0x1c0]
0000000140651ee4  488bd0               mov      rdx, rax
0000000140651ee7  488bd8               mov      rbx, rax
0000000140651eea  e8d1865601           call     0x141bba5c0
0000000140651eef  488b0f               mov      rcx, qword ptr [rdi]
0000000140651ef2  488b5120             mov      rdx, qword ptr [rcx + 0x20]
0000000140651ef6  488bcf               mov      rcx, rdi
0000000140651ef9  ffd2                 call     rdx
0000000140651efb  488bcb               mov      rcx, rbx
0000000140651efe  e89d6f5601           call     0x141bb8ea0
0000000140651f03  488bb42490000000     mov      rsi, qword ptr [rsp + 0x90]
0000000140651f0b  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000140651f13  4881c480000000       add      rsp, 0x80
0000000140651f1a  5b                   pop      rbx
0000000140651f1b  c3                   ret      
