; 0x140652200..0x14065227a linear .pdata disassembly
0000000140652200  4053                 push     rbx
0000000140652202  4883ec20             sub      rsp, 0x20
0000000140652206  488b0d03d25203       mov      rcx, qword ptr [rip + 0x352d203]
000000014065220d  48ba4906000000004002 movabs   rdx, 0x240000000000649
0000000140652217  e83422f3ff           call     0x140584450
000000014065221c  488b1dedd15203       mov      rbx, qword ptr [rip + 0x352d1ed]
0000000140652223  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140652228  e883ef1500           call     0x1407b11b0
000000014065222d  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000140652234  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
000000014065223e  4803ca               add      rcx, rdx
0000000140652241  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
000000014065224b  48c1c91f             ror      rcx, 0x1f
000000014065224f  0fb600               movzx    eax, byte ptr [rax]
0000000140652252  4833ca               xor      rcx, rdx
0000000140652255  48c1c929             ror      rcx, 0x29
0000000140652259  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
0000000140652263  4803ca               add      rcx, rdx
0000000140652266  ba04000000           mov      edx, 4
000000014065226b  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
000000014065226f  e82ce65900           call     0x140bf08a0
0000000140652274  4883c420             add      rsp, 0x20
0000000140652278  5b                   pop      rbx
0000000140652279  c3                   ret      
