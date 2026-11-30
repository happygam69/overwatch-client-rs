; 0x140651630..0x140651685 linear .pdata disassembly
0000000140651630  4053                 push     rbx
0000000140651632  4883ec20             sub      rsp, 0x20
0000000140651636  488bd9               mov      rbx, rcx
0000000140651639  e8d2b05b00           call     0x140c0c710
000000014065163e  488d05cb619302       lea      rax, [rip + 0x29361cb]
0000000140651645  66c783e80200000101   mov      word ptr [rbx + 0x2e8], 0x101
000000014065164e  488903               mov      qword ptr [rbx], rax
0000000140651651  488d05f0629302       lea      rax, [rip + 0x29362f0]
0000000140651658  48894310             mov      qword ptr [rbx + 0x10], rax
000000014065165c  488d05f5629302       lea      rax, [rip + 0x29362f5]
0000000140651663  488983e0020000       mov      qword ptr [rbx + 0x2e0], rax
000000014065166a  488bc3               mov      rax, rbx
000000014065166d  c683ea02000000       mov      byte ptr [rbx + 0x2ea], 0
0000000140651674  48c783f002000000000000 mov      qword ptr [rbx + 0x2f0], 0
000000014065167f  4883c420             add      rsp, 0x20
0000000140651683  5b                   pop      rbx
0000000140651684  c3                   ret      
