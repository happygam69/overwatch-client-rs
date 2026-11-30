; 0x1420538f0..0x14205391b linear .pdata disassembly
00000001420538f0  4053                 push     rbx
00000001420538f2  4883ec20             sub      rsp, 0x20
00000001420538f6  488d05bba0f300       lea      rax, [rip + 0xf3a0bb]
00000001420538fd  488bd9               mov      rbx, rcx
0000000142053900  488901               mov      qword ptr [rcx], rax
0000000142053903  f6c201               test     dl, 1
0000000142053906  740a                 je       0x142053912
0000000142053908  bac0000000           mov      edx, 0xc0
000000014205390d  e87ec6b5ff           call     0x141baff90
0000000142053912  488bc3               mov      rax, rbx
0000000142053915  4883c420             add      rsp, 0x20
0000000142053919  5b                   pop      rbx
000000014205391a  c3                   ret      
