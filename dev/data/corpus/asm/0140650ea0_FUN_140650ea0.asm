; 0x140650ea0..0x140650f1a linear .pdata disassembly
0000000140650ea0  4053                 push     rbx
0000000140650ea2  4883ec20             sub      rsp, 0x20
0000000140650ea6  488b0d63e55203       mov      rcx, qword ptr [rip + 0x352e563]
0000000140650ead  48ba3c01000000004002 movabs   rdx, 0x24000000000013c
0000000140650eb7  e89435f3ff           call     0x140584450
0000000140650ebc  488b1d4de55203       mov      rbx, qword ptr [rip + 0x352e54d]
0000000140650ec3  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140650ec8  e8e3021600           call     0x1407b11b0
0000000140650ecd  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000140650ed4  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
0000000140650ede  4803ca               add      rcx, rdx
0000000140650ee1  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
0000000140650eeb  48c1c91f             ror      rcx, 0x1f
0000000140650eef  0fb600               movzx    eax, byte ptr [rax]
0000000140650ef2  4833ca               xor      rcx, rdx
0000000140650ef5  48c1c929             ror      rcx, 0x29
0000000140650ef9  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
0000000140650f03  4803ca               add      rcx, rdx
0000000140650f06  ba0a000000           mov      edx, 0xa
0000000140650f0b  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
0000000140650f0f  e80cfb5900           call     0x140bf0a20
0000000140650f14  4883c420             add      rsp, 0x20
0000000140650f18  5b                   pop      rbx
0000000140650f19  c3                   ret      
