; 0x140b3e580..0x140b3e608 linear .pdata disassembly
0000000140b3e580  4883ec28             sub      rsp, 0x28
0000000140b3e584  488b0d1db10303       mov      rcx, qword ptr [rip + 0x303b11d]
0000000140b3e58b  488b4940             mov      rcx, qword ptr [rcx + 0x40]
0000000140b3e58f  e8ecb9b6ff           call     0x1406a9f80
0000000140b3e594  803de8bfd20200       cmp      byte ptr [rip + 0x2d2bfe8], 0
0000000140b3e59b  744c                 je       0x140b3e5e9
0000000140b3e59d  33d2                 xor      edx, edx
0000000140b3e59f  f705d7bfd202ffffff00 test     dword ptr [rip + 0x2d2bfd7], 0xffffff
0000000140b3e5a9  7637                 jbe      0x140b3e5e2
0000000140b3e5ab  4c8d05c6bfd202       lea      r8, [rip + 0x2d2bfc6]
0000000140b3e5b2  0f1f4000             nop      dword ptr [rax]
0000000140b3e5b6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140b3e5c0  8bc2                 mov      eax, edx
0000000140b3e5c2  4a8d0c02             lea      rcx, [rdx + r8]
0000000140b3e5c6  83e007               and      eax, 7
0000000140b3e5c9  ffc2                 inc      edx
0000000140b3e5cb  420fb60400           movzx    eax, byte ptr [rax + r8]
0000000140b3e5d0  30410c               xor      byte ptr [rcx + 0xc], al
0000000140b3e5d3  8b05a7bfd202         mov      eax, dword ptr [rip + 0x2d2bfa7]
0000000140b3e5d9  25ffffff00           and      eax, 0xffffff
0000000140b3e5de  3bd0                 cmp      edx, eax
0000000140b3e5e0  72de                 jb       0x140b3e5c0
0000000140b3e5e2  c6059abfd20200       mov      byte ptr [rip + 0x2d2bf9a], 0
0000000140b3e5e9  488b0db8b00303       mov      rcx, qword ptr [rip + 0x303b0b8]
0000000140b3e5f0  4c8d058dbfd202       lea      r8, [rip + 0x2d2bf8d]
0000000140b3e5f7  4533c9               xor      r9d, r9d
0000000140b3e5fa  b205                 mov      dl, 5
0000000140b3e5fc  e82f25a1ff           call     0x140550b30
0000000140b3e601  b001                 mov      al, 1
0000000140b3e603  4883c428             add      rsp, 0x28
0000000140b3e607  c3                   ret      
