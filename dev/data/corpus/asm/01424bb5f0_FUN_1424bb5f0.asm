; 0x1424bb5f0..0x1424bb64d linear .pdata disassembly
00000001424bb5f0  4053                 push     rbx
00000001424bb5f2  4883ec20             sub      rsp, 0x20
00000001424bb5f6  4d8b08               mov      r9, qword ptr [r8]
00000001424bb5f9  488bda               mov      rbx, rdx
00000001424bb5fc  4d85c9               test     r9, r9
00000001424bb5ff  752e                 jne      0x1424bb62f
00000001424bb601  8b8a94000000         mov      ecx, dword ptr [rdx + 0x94]
00000001424bb607  b801000000           mov      eax, 1
00000001424bb60c  d3e0                 shl      eax, cl
00000001424bb60e  4c69c800ca9a3b       imul     r9, rax, 0x3b9aca00
00000001424bb615  8d4101               lea      eax, [rcx + 1]
00000001424bb618  898294000000         mov      dword ptr [rdx + 0x94], eax
00000001424bb61e  48b8005847f80d000000 movabs   rax, 0xdf8475800
00000001424bb628  4c3bc8               cmp      r9, rax
00000001424bb62b  4c0f43c8             cmovae   r9, rax
00000001424bb62f  4c898a88000000       mov      qword ptr [rdx + 0x88], r9
00000001424bb636  e8653979ff           call     0x141c4efa0
00000001424bb63b  488bc8               mov      rcx, rax
00000001424bb63e  e89d931d00           call     0x1426949e0
00000001424bb643  48894378             mov      qword ptr [rbx + 0x78], rax
00000001424bb647  4883c420             add      rsp, 0x20
00000001424bb64b  5b                   pop      rbx
00000001424bb64c  c3                   ret      
