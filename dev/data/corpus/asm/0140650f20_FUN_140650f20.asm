; 0x140650f20..0x140650f9a linear .pdata disassembly
0000000140650f20  4053                 push     rbx
0000000140650f22  4883ec20             sub      rsp, 0x20
0000000140650f26  488b0de3e45203       mov      rcx, qword ptr [rip + 0x352e4e3]
0000000140650f2d  48ba3601000000004002 movabs   rdx, 0x240000000000136
0000000140650f37  e81435f3ff           call     0x140584450
0000000140650f3c  488b1dcde45203       mov      rbx, qword ptr [rip + 0x352e4cd]
0000000140650f43  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140650f48  e863021600           call     0x1407b11b0
0000000140650f4d  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000140650f54  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
0000000140650f5e  4803ca               add      rcx, rdx
0000000140650f61  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
0000000140650f6b  48c1c91f             ror      rcx, 0x1f
0000000140650f6f  0fb600               movzx    eax, byte ptr [rax]
0000000140650f72  4833ca               xor      rcx, rdx
0000000140650f75  48c1c929             ror      rcx, 0x29
0000000140650f79  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
0000000140650f83  4803ca               add      rcx, rdx
0000000140650f86  ba05000000           mov      edx, 5
0000000140650f8b  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
0000000140650f8f  e88cfa5900           call     0x140bf0a20
0000000140650f94  4883c420             add      rsp, 0x20
0000000140650f98  5b                   pop      rbx
0000000140650f99  c3                   ret      
