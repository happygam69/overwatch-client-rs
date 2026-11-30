; 0x1424d9a40..0x1424d9aeb linear .pdata disassembly
00000001424d9a40  4053                 push     rbx
00000001424d9a42  56                   push     rsi
00000001424d9a43  57                   push     rdi
00000001424d9a44  4881ec50040000       sub      rsp, 0x450
00000001424d9a4b  488b05eec45e01       mov      rax, qword ptr [rip + 0x15ec4ee]
00000001424d9a52  4833c4               xor      rax, rsp
00000001424d9a55  4889842440040000     mov      qword ptr [rsp + 0x440], rax
00000001424d9a5d  488bb42490040000     mov      rsi, qword ptr [rsp + 0x490]
00000001424d9a65  410fb6f9             movzx    edi, r9b
00000001424d9a69  4c8bca               mov      r9, rdx
00000001424d9a6c  488bd9               mov      rbx, rcx
00000001424d9a6f  ba0c030000           mov      edx, 0x30c
00000001424d9a74  488d8c2430010000     lea      rcx, [rsp + 0x130]
00000001424d9a7c  e8fffeffff           call     0x1424d9980
00000001424d9a81  3d0c030000           cmp      eax, 0x30c
00000001424d9a86  7204                 jb       0x1424d9a8c
00000001424d9a88  b003                 mov      al, 3
00000001424d9a8a  eb44                 jmp      0x1424d9ad0
00000001424d9a8c  440fb6cf             movzx    r9d, dil
00000001424d9a90  c744242000000000     mov      dword ptr [rsp + 0x20], 0
00000001424d9a98  4c8d842430010000     lea      r8, [rsp + 0x130]
00000001424d9aa0  488bd6               mov      rdx, rsi
00000001424d9aa3  488bcb               mov      rcx, rbx
00000001424d9aa6  e8158c0400           call     0x1425226c0
00000001424d9aab  84c0                 test     al, al
00000001424d9aad  741f                 je       0x1424d9ace
00000001424d9aaf  3c04                 cmp      al, 4
00000001424d9ab1  7504                 jne      0x1424d9ab7
00000001424d9ab3  b007                 mov      al, 7
00000001424d9ab5  eb19                 jmp      0x1424d9ad0
00000001424d9ab7  440fb6c0             movzx    r8d, al
00000001424d9abb  488d4c2430           lea      rcx, [rsp + 0x30]
00000001424d9ac0  ba00010000           mov      edx, 0x100
00000001424d9ac5  e886980400           call     0x142523350
00000001424d9aca  b001                 mov      al, 1
00000001424d9acc  eb02                 jmp      0x1424d9ad0
00000001424d9ace  32c0                 xor      al, al
00000001424d9ad0  488b8c2440040000     mov      rcx, qword ptr [rsp + 0x440]
00000001424d9ad8  4833cc               xor      rcx, rsp
00000001424d9adb  e860a21e00           call     0x1426c3d40
00000001424d9ae0  4881c450040000       add      rsp, 0x450
00000001424d9ae7  5f                   pop      rdi
00000001424d9ae8  5e                   pop      rsi
00000001424d9ae9  5b                   pop      rbx
00000001424d9aea  c3                   ret      
