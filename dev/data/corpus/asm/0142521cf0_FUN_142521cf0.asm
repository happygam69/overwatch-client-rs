; 0x142521cf0..0x142521d6a linear .pdata disassembly
0000000142521cf0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142521cf5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142521cfa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142521cff  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142521d04  4156                 push     r14
0000000142521d06  4883ec20             sub      rsp, 0x20
0000000142521d0a  0fb67232             movzx    esi, byte ptr [rdx + 0x32]
0000000142521d0e  488be9               mov      rbp, rcx
0000000142521d11  488b7a20             mov      rdi, qword ptr [rdx + 0x20]
0000000142521d15  4c8b7228             mov      r14, qword ptr [rdx + 0x28]
0000000142521d19  488b5a38             mov      rbx, qword ptr [rdx + 0x38]
0000000142521d1d  4080fe01             cmp      sil, 1
0000000142521d21  7421                 je       0x142521d44
0000000142521d23  4084f6               test     sil, sil
0000000142521d26  7507                 jne      0x142521d2f
0000000142521d28  90                   nop      
0000000142521d29  c6423301             mov      byte ptr [rdx + 0x33], 1
0000000142521d2d  eb20                 jmp      0x142521d4f
0000000142521d2f  488b4a48             mov      rcx, qword ptr [rdx + 0x48]
0000000142521d33  ff15bfb8a000         call     qword ptr [rip + 0xa0b8bf]
0000000142521d39  4080fe03             cmp      sil, 3
0000000142521d3d  7510                 jne      0x142521d4f
0000000142521d3f  4885ff               test     rdi, rdi
0000000142521d42  740b                 je       0x142521d4f
0000000142521d44  4c8bc3               mov      r8, rbx
0000000142521d47  488bd5               mov      rdx, rbp
0000000142521d4a  498bce               mov      rcx, r14
0000000142521d4d  ffd7                 call     rdi
0000000142521d4f  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142521d54  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142521d59  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142521d5e  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000142521d63  4883c420             add      rsp, 0x20
0000000142521d67  415e                 pop      r14
0000000142521d69  c3                   ret      
