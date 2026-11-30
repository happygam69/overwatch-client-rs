; 0x142cee2b0..0x142cee2f6 linear .pdata disassembly
0000000142cee2b0  4053                 push     rbx
0000000142cee2b2  4883ec30             sub      rsp, 0x30
0000000142cee2b6  8b4114               mov      eax, dword ptr [rcx + 0x14]
0000000142cee2b9  488bd9               mov      rbx, rcx
0000000142cee2bc  394110               cmp      dword ptr [rcx + 0x10], eax
0000000142cee2bf  7e2f                 jle      0x142cee2f0
0000000142cee2c1  488b09               mov      rcx, qword ptr [rcx]
0000000142cee2c4  e837fcfbff           call     0x142cadf00
0000000142cee2c9  8b4b10               mov      ecx, dword ptr [rbx + 0x10]
0000000142cee2cc  4c8d052dc72800       lea      r8, [rip + 0x28c72d]
0000000142cee2d3  d1f9                 sar      ecx, 1
0000000142cee2d5  4533c9               xor      r9d, r9d
0000000142cee2d8  034b10               add      ecx, dword ptr [rbx + 0x10]
0000000142cee2db  ba10000000           mov      edx, 0x10
0000000142cee2e0  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cee2e3  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cee2e8  e8f3fbfbff           call     0x142cadee0
0000000142cee2ed  488903               mov      qword ptr [rbx], rax
0000000142cee2f0  4883c430             add      rsp, 0x30
0000000142cee2f4  5b                   pop      rbx
0000000142cee2f5  c3                   ret      
