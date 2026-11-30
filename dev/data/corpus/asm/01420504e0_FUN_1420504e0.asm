; 0x1420504e0..0x1420505f5 linear .pdata disassembly
00000001420504e0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420504e5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001420504ea  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001420504ef  57                   push     rdi
00000001420504f0  4156                 push     r14
00000001420504f2  4157                 push     r15
00000001420504f4  4883ec20             sub      rsp, 0x20
00000001420504f8  488bea               mov      rbp, rdx
00000001420504fb  498db8d8000000       lea      rdi, [r8 + 0xd8]
0000000142050502  33d2                 xor      edx, edx
0000000142050504  498bd8               mov      rbx, r8
0000000142050507  4c8bf9               mov      r15, rcx
000000014205050a  4584c9               test     r9b, r9b
000000014205050d  7431                 je       0x142050540
000000014205050f  498990d0000000       mov      qword ptr [r8 + 0xd0], rdx
0000000142050516  b8f4ff0000           mov      eax, 0xfff4
000000014205051b  66412180c4000000     and      word ptr [r8 + 0xc4], ax
0000000142050523  66418388c400000004   or       word ptr [r8 + 0xc4], 4
000000014205052c  c747080000803f       mov      dword ptr [rdi + 8], 0x3f800000
0000000142050533  c747040000803f       mov      dword ptr [rdi + 4], 0x3f800000
000000014205053a  c7070000803f         mov      dword ptr [rdi], 0x3f800000
0000000142050540  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000142050544  4885c9               test     rcx, rcx
0000000142050547  750c                 jne      0x142050555
0000000142050549  498990d0000000       mov      qword ptr [r8 + 0xd0], rdx
0000000142050550  e987000000           jmp      0x1420505dc
0000000142050555  f6411c60             test     byte ptr [rcx + 0x1c], 0x60
0000000142050559  751b                 jne      0x142050576
000000014205055b  488b01               mov      rax, qword ptr [rcx]
000000014205055e  ff5008               call     qword ptr [rax + 8]
0000000142050561  488b8d58020000       mov      rcx, qword ptr [rbp + 0x258]
0000000142050568  488bd5               mov      rdx, rbp
000000014205056b  ff85e4010000         inc      dword ptr [rbp + 0x1e4]
0000000142050571  e84a9fe2ff           call     0x141e7a4c0
0000000142050576  498b4708             mov      rax, qword ptr [r15 + 8]
000000014205057a  488983d0000000       mov      qword ptr [rbx + 0xd0], rax
0000000142050581  418b4710             mov      eax, dword ptr [r15 + 0x10]
0000000142050585  f3410f104714         movss    xmm0, dword ptr [r15 + 0x14]
000000014205058b  f3410f104f18         movss    xmm1, dword ptr [r15 + 0x18]
0000000142050591  f30f114704           movss    dword ptr [rdi + 4], xmm0
0000000142050596  f30f114f08           movss    dword ptr [rdi + 8], xmm1
000000014205059b  8907                 mov      dword ptr [rdi], eax
000000014205059d  498b4708             mov      rax, qword ptr [r15 + 8]
00000001420505a1  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
00000001420505a7  0fb6c9               movzx    ecx, cl
00000001420505aa  83f901               cmp      ecx, 1
00000001420505ad  7515                 jne      0x1420505c4
00000001420505af  4c8d83f0000000       lea      r8, [rbx + 0xf0]
00000001420505b6  488bd5               mov      rdx, rbp
00000001420505b9  498d4fe8             lea      rcx, [r15 - 0x18]
00000001420505bd  e83e000000           call     0x142050600
00000001420505c2  eb18                 jmp      0x1420505dc
00000001420505c4  83f902               cmp      ecx, 2
00000001420505c7  7513                 jne      0x1420505dc
00000001420505c9  4c8d83f0000000       lea      r8, [rbx + 0xf0]
00000001420505d0  488bd5               mov      rdx, rbp
00000001420505d3  498d4fe8             lea      rcx, [r15 - 0x18]
00000001420505d7  e8c40e0000           call     0x1420514a0
00000001420505dc  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001420505e1  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
00000001420505e6  488b742450           mov      rsi, qword ptr [rsp + 0x50]
00000001420505eb  4883c420             add      rsp, 0x20
00000001420505ef  415f                 pop      r15
00000001420505f1  415e                 pop      r14
00000001420505f3  5f                   pop      rdi
00000001420505f4  c3                   ret      
