; 0x140652280..0x140652310 linear .pdata disassembly
0000000140652280  4053                 push     rbx
0000000140652282  4883ec20             sub      rsp, 0x20
0000000140652286  837a1410             cmp      dword ptr [rdx + 0x14], 0x10
000000014065228a  7603                 jbe      0x14065228f
000000014065228c  488b12               mov      rdx, qword ptr [rdx]
000000014065228f  488b0d7ad15203       mov      rcx, qword ptr [rip + 0x352d17a]
0000000140652296  4c8bca               mov      r9, rdx
0000000140652299  48bad50a000000004002 movabs   rdx, 0x240000000000ad5
00000001406522a3  49b8ff0500000000400a movabs   r8, 0xa400000000005ff
00000001406522ad  e85e24f3ff           call     0x140584710
00000001406522b2  488b1d57d15203       mov      rbx, qword ptr [rip + 0x352d157]
00000001406522b9  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406522be  e8edee1500           call     0x1407b11b0
00000001406522c3  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
00000001406522ca  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
00000001406522d4  4803ca               add      rcx, rdx
00000001406522d7  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
00000001406522e1  48c1c91f             ror      rcx, 0x1f
00000001406522e5  0fb600               movzx    eax, byte ptr [rax]
00000001406522e8  4833ca               xor      rcx, rdx
00000001406522eb  48c1c929             ror      rcx, 0x29
00000001406522ef  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
00000001406522f9  4803ca               add      rcx, rdx
00000001406522fc  ba22000000           mov      edx, 0x22
0000000140652301  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
0000000140652305  e816e75900           call     0x140bf0a20
000000014065230a  4883c420             add      rsp, 0x20
000000014065230e  5b                   pop      rbx
000000014065230f  c3                   ret      
