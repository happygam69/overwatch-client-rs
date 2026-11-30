; 0x142050090..0x14205011d linear .pdata disassembly
0000000142050090  4883ec38             sub      rsp, 0x38
0000000142050094  803dc807a50100       cmp      byte ptr [rip + 0x1a507c8], 0
000000014205009b  744c                 je       0x1420500e9
000000014205009d  33d2                 xor      edx, edx
000000014205009f  f705b707a501ffffff00 test     dword ptr [rip + 0x1a507b7], 0xffffff
00000001420500a9  7637                 jbe      0x1420500e2
00000001420500ab  4c8d05a607a501       lea      r8, [rip + 0x1a507a6]
00000001420500b2  0f1f4000             nop      dword ptr [rax]
00000001420500b6  66660f1f840000000000 nop      word ptr [rax + rax]
00000001420500c0  8bc2                 mov      eax, edx
00000001420500c2  4a8d0c02             lea      rcx, [rdx + r8]
00000001420500c6  83e007               and      eax, 7
00000001420500c9  ffc2                 inc      edx
00000001420500cb  420fb60400           movzx    eax, byte ptr [rax + r8]
00000001420500d0  30410c               xor      byte ptr [rcx + 0xc], al
00000001420500d3  8b058707a501         mov      eax, dword ptr [rip + 0x1a50787]
00000001420500d9  25ffffff00           and      eax, 0xffffff
00000001420500de  3bd0                 cmp      edx, eax
00000001420500e0  72de                 jb       0x1420500c0
00000001420500e2  c6057a07a50100       mov      byte ptr [rip + 0x1a5077a], 0
00000001420500e9  c744242880000000     mov      dword ptr [rsp + 0x28], 0x80
00000001420500f1  488d156c07a501       lea      rdx, [rip + 0x1a5076c]
00000001420500f8  41b9c0040000         mov      r9d, 0x4c0
00000001420500fe  c744242000000000     mov      dword ptr [rsp + 0x20], 0
0000000142050106  41b821000000         mov      r8d, 0x21
000000014205010c  488d0d95a71602       lea      rcx, [rip + 0x216a795]
0000000142050113  e838afbfff           call     0x141c4b050
0000000142050118  4883c438             add      rsp, 0x38
000000014205011c  c3                   ret      
