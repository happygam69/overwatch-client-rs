; 0x140650680..0x1406506fa linear .pdata disassembly
0000000140650680  4053                 push     rbx
0000000140650682  4883ec20             sub      rsp, 0x20
0000000140650686  488b0d83ed5203       mov      rcx, qword ptr [rip + 0x352ed83]
000000014065068d  48ba3901000000004002 movabs   rdx, 0x240000000000139
0000000140650697  e8b43df3ff           call     0x140584450
000000014065069c  488b1d6ded5203       mov      rbx, qword ptr [rip + 0x352ed6d]
00000001406506a3  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406506a8  e8030b1600           call     0x1407b11b0
00000001406506ad  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
00000001406506b4  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
00000001406506be  4803ca               add      rcx, rdx
00000001406506c1  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
00000001406506cb  48c1c91f             ror      rcx, 0x1f
00000001406506cf  0fb600               movzx    eax, byte ptr [rax]
00000001406506d2  4833ca               xor      rcx, rdx
00000001406506d5  48c1c929             ror      rcx, 0x29
00000001406506d9  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
00000001406506e3  4803ca               add      rcx, rdx
00000001406506e6  ba07000000           mov      edx, 7
00000001406506eb  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
00000001406506ef  e82c035a00           call     0x140bf0a20
00000001406506f4  4883c420             add      rsp, 0x20
00000001406506f8  5b                   pop      rbx
00000001406506f9  c3                   ret      
