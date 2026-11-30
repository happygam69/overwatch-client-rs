; 0x142cc3c80..0x142cc3d81 linear .pdata disassembly
0000000142cc3c80  4055                 push     rbp
0000000142cc3c82  4883ec30             sub      rsp, 0x30
0000000142cc3c86  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cc3c8b  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142cc3c90  4c89742458           mov      qword ptr [rsp + 0x58], r14
0000000142cc3c95  4c8bf1               mov      r14, rcx
0000000142cc3c98  488b0d29cf5d01       mov      rcx, qword ptr [rip + 0x15dcf29]
0000000142cc3c9f  4885c9               test     rcx, rcx
0000000142cc3ca2  740c                 je       0x142cc3cb0
0000000142cc3ca4  e8770f9dff           call     0x142694c20
0000000142cc3ca9  488b0d18cf5d01       mov      rcx, qword ptr [rip + 0x15dcf18]
0000000142cc3cb0  488b1509cf5d01       mov      rdx, qword ptr [rip + 0x15dcf09]
0000000142cc3cb7  bdffff0000           mov      ebp, 0xffff
0000000142cc3cbc  33db                 xor      ebx, ebx
0000000142cc3cbe  49b8aac67ed91c7039c4 movabs   r8, 0xc439701cd97ec6aa
0000000142cc3cc8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cc3cd0  488d34dd00000000     lea      rsi, [rbx*8]
0000000142cc3cd8  4c390416             cmp      qword ptr [rsi + rdx], r8
0000000142cc3cdc  740c                 je       0x142cc3cea
0000000142cc3cde  ffc3                 inc      ebx
0000000142cc3ce0  81fbff3f0000         cmp      ebx, 0x3fff
0000000142cc3ce6  7ce8                 jl       0x142cc3cd0
0000000142cc3ce8  eb75                 jmp      0x142cc3d5f
0000000142cc3cea  4c8d050f6d2b00       lea      r8, [rip + 0x2b6d0f]
0000000142cc3cf1  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cc3cf6  4533c9               xor      r9d, r9d
0000000142cc3cf9  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc3cfe  ba10000000           mov      edx, 0x10
0000000142cc3d03  b9d0040000           mov      ecx, 0x4d0
0000000142cc3d08  e8d3a1feff           call     0x142cadee0
0000000142cc3d0d  498bd6               mov      rdx, r14
0000000142cc3d10  488bc8               mov      rcx, rax
0000000142cc3d13  488bf8               mov      rdi, rax
0000000142cc3d16  e855aeffff           call     0x142cbeb70
0000000142cc3d1b  48b95c26ccada50b6077 movabs   rcx, 0x77600ba5adcc265c
0000000142cc3d25  488bc7               mov      rax, rdi
0000000142cc3d28  4833c1               xor      rax, rcx
0000000142cc3d2b  0fb7eb               movzx    ebp, bx
0000000142cc3d2e  48b94ea0b22b7764d94c movabs   rcx, 0x4cd964772bb2a04e
0000000142cc3d38  4803c8               add      rcx, rax
0000000142cc3d3b  488b057ece5d01       mov      rax, qword ptr [rip + 0x15dce7e]
0000000142cc3d42  48890c06             mov      qword ptr [rsi + rax], rcx
0000000142cc3d46  66899f94010000       mov      word ptr [rdi + 0x194], bx
0000000142cc3d4d  ff057dce5d01         inc      dword ptr [rip + 0x15dce7d]
0000000142cc3d53  488b0d6ece5d01       mov      rcx, qword ptr [rip + 0x15dce6e]
0000000142cc3d5a  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142cc3d5f  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000142cc3d64  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cc3d69  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cc3d6e  4885c9               test     rcx, rcx
0000000142cc3d71  7405                 je       0x142cc3d78
0000000142cc3d73  e8d80e9dff           call     0x142694c50
0000000142cc3d78  0fb7c5               movzx    eax, bp
0000000142cc3d7b  4883c430             add      rsp, 0x30
0000000142cc3d7f  5d                   pop      rbp
0000000142cc3d80  c3                   ret      
