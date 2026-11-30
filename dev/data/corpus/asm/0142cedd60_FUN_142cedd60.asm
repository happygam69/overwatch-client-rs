; 0x142cedd60..0x142cedddb linear .pdata disassembly
0000000142cedd60  4053                 push     rbx
0000000142cedd62  4883ec30             sub      rsp, 0x30
0000000142cedd66  488bd9               mov      rbx, rcx
0000000142cedd69  c7410c80000000       mov      dword ptr [rcx + 0xc], 0x80
0000000142cedd70  c7410800000000       mov      dword ptr [rcx + 8], 0
0000000142cedd77  4c8d0582cc2800       lea      r8, [rip + 0x28cc82]
0000000142cedd7e  b900080000           mov      ecx, 0x800
0000000142cedd83  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cedd88  4533c9               xor      r9d, r9d
0000000142cedd8b  ba10000000           mov      edx, 0x10
0000000142cedd90  e84b01fcff           call     0x142cadee0
0000000142cedd95  4c63430c             movsxd   r8, dword ptr [rbx + 0xc]
0000000142cedd99  33d2                 xor      edx, edx
0000000142cedd9b  49c1e004             shl      r8, 4
0000000142cedd9f  488bc8               mov      rcx, rax
0000000142cedda2  488903               mov      qword ptr [rbx], rax
0000000142cedda5  e8a60b2100           call     0x142efe950
0000000142ceddaa  0f57c0               xorps    xmm0, xmm0
0000000142ceddad  33c0                 xor      eax, eax
0000000142ceddaf  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142ceddb3  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000142ceddb7  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
0000000142ceddbb  0f114340             movups   xmmword ptr [rbx + 0x40], xmm0
0000000142ceddbf  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
0000000142ceddc3  0f114360             movups   xmmword ptr [rbx + 0x60], xmm0
0000000142ceddc7  0f114370             movups   xmmword ptr [rbx + 0x70], xmm0
0000000142ceddcb  48898380000000       mov      qword ptr [rbx + 0x80], rax
0000000142ceddd2  488bc3               mov      rax, rbx
0000000142ceddd5  4883c430             add      rsp, 0x30
0000000142ceddd9  5b                   pop      rbx
0000000142ceddda  c3                   ret      
