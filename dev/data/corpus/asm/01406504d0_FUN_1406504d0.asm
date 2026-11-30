; 0x1406504d0..0x140650539 linear .pdata disassembly
00000001406504d0  4883ec48             sub      rsp, 0x48
00000001406504d4  48634144             movsxd   rax, dword ptr [rcx + 0x44]
00000001406504d8  488d1440             lea      rdx, [rax + rax*2]
00000001406504dc  488d052d202003       lea      rax, [rip + 0x320202d]
00000001406504e3  f20f1044d010         movsd    xmm0, qword ptr [rax + rdx*8 + 0x10]
00000001406504e9  0f100cd0             movups   xmm1, xmmword ptr [rax + rdx*8]
00000001406504ed  f20f11442430         movsd    qword ptr [rsp + 0x30], xmm0
00000001406504f3  807c243000           cmp      byte ptr [rsp + 0x30], 0
00000001406504f8  7413                 je       0x14065050d
00000001406504fa  488b01               mov      rax, qword ptr [rcx]
00000001406504fd  660f73d908           psrldq   xmm1, 8
0000000140650502  66480f7eca           movq     rdx, xmm1
0000000140650507  ff90c0010000         call     qword ptr [rax + 0x1c0]
000000014065050d  488b0dfcee5203       mov      rcx, qword ptr [rip + 0x352eefc]
0000000140650514  e897895d00           call     0x140c28eb0
0000000140650519  4885c0               test     rax, rax
000000014065051c  7416                 je       0x140650534
000000014065051e  488b08               mov      rcx, qword ptr [rax]
0000000140650521  ba5e000000           mov      edx, 0x5e
0000000140650526  4c8b4118             mov      r8, qword ptr [rcx + 0x18]
000000014065052a  488bc8               mov      rcx, rax
000000014065052d  4883c448             add      rsp, 0x48
0000000140650531  49ffe0               jmp      r8
0000000140650534  4883c448             add      rsp, 0x48
0000000140650538  c3                   ret      
