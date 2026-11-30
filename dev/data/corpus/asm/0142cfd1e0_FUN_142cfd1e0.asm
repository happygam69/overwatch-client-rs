; 0x142cfd1e0..0x142cfd213 linear .pdata disassembly
0000000142cfd1e0  4053                 push     rbx
0000000142cfd1e2  4883ec20             sub      rsp, 0x20
0000000142cfd1e6  488b19               mov      rbx, qword ptr [rcx]
0000000142cfd1e9  e8b21df5fe           call     0x141c4efa0
0000000142cfd1ee  482bc3               sub      rax, rbx
0000000142cfd1f1  488bc8               mov      rcx, rax
0000000142cfd1f4  e8e77799ff           call     0x1426949e0
0000000142cfd1f9  0f57c0               xorps    xmm0, xmm0
0000000142cfd1fc  f2480f2ac0           cvtsi2sd xmm0, rax
0000000142cfd201  f20f59051fad2800     mulsd    xmm0, qword ptr [rip + 0x28ad1f]
0000000142cfd209  660f5ac0             cvtpd2ps xmm0, xmm0
0000000142cfd20d  4883c420             add      rsp, 0x20
0000000142cfd211  5b                   pop      rbx
0000000142cfd212  c3                   ret      
