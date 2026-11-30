; 0x142044060..0x1420441e8 linear .pdata disassembly
0000000142044060  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142044065  48896c2410           mov      qword ptr [rsp + 0x10], rbp
000000014204406a  4889742418           mov      qword ptr [rsp + 0x18], rsi
000000014204406f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142044074  4156                 push     r14
0000000142044076  4883ec20             sub      rsp, 0x20
000000014204407a  8bea                 mov      ebp, edx
000000014204407c  488bf1               mov      rsi, rcx
000000014204407f  488b4918             mov      rcx, qword ptr [rcx + 0x18]
0000000142044083  ba08000000           mov      edx, 8
0000000142044088  4d8bf1               mov      r14, r9
000000014204408b  498bf8               mov      rdi, r8
000000014204408e  e81dbdfbff           call     0x141fffdb0
0000000142044093  440fb696f8020000     movzx    r10d, byte ptr [rsi + 0x2f8]
000000014204409b  4532c0               xor      r8b, r8b
000000014204409e  4584d2               test     r10b, r10b
00000001420440a1  0f8487000000         je       0x14204412e
00000001420440a7  4c8b9ef0020000       mov      r11, qword ptr [rsi + 0x2f0]
00000001420440ae  6690                 nop      
00000001420440b0  410fb6c0             movzx    eax, r8b
00000001420440b4  498b0cc3             mov      rcx, qword ptr [r11 + rax*8]
00000001420440b8  488b81a8000000       mov      rax, qword ptr [rcx + 0xa8]
00000001420440bf  4885c0               test     rax, rax
00000001420440c2  7416                 je       0x1420440da
00000001420440c4  483bc7               cmp      rax, rdi
00000001420440c7  7532                 jne      0x1420440fb
00000001420440c9  0fb681b1000000       movzx    eax, byte ptr [rcx + 0xb1]
00000001420440d0  3881b0000000         cmp      byte ptr [rcx + 0xb0], al
00000001420440d6  7534                 jne      0x14204410c
00000001420440d8  eb21                 jmp      0x1420440fb
00000001420440da  0fb691b0000000       movzx    edx, byte ptr [rcx + 0xb0]
00000001420440e1  84d2                 test     dl, dl
00000001420440e3  7509                 jne      0x1420440ee
00000001420440e5  80b9b100000008       cmp      byte ptr [rcx + 0xb1], 8
00000001420440ec  7405                 je       0x1420440f3
00000001420440ee  4885ff               test     rdi, rdi
00000001420440f1  7508                 jne      0x1420440fb
00000001420440f3  3a91b1000000         cmp      dl, byte ptr [rcx + 0xb1]
00000001420440f9  750a                 jne      0x142044105
00000001420440fb  41fec0               inc      r8b
00000001420440fe  453ac2               cmp      r8b, r10b
0000000142044101  72ad                 jb       0x1420440b0
0000000142044103  eb29                 jmp      0x14204412e
0000000142044105  4889b9a8000000       mov      qword ptr [rcx + 0xa8], rdi
000000014204410c  488b86f0020000       mov      rax, qword ptr [rsi + 0x2f0]
0000000142044113  8bd5                 mov      edx, ebp
0000000142044115  410fb6c8             movzx    ecx, r8b
0000000142044119  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
000000014204411d  488d8e10030000       lea      rcx, [rsi + 0x310]
0000000142044124  e887d3ffff           call     0x1420414b0
0000000142044129  4885db               test     rbx, rbx
000000014204412c  7559                 jne      0x142044187
000000014204412e  440fb686f8020000     movzx    r8d, byte ptr [rsi + 0x2f8]
0000000142044136  488d8e10030000       lea      rcx, [rsi + 0x310]
000000014204413d  8bd5                 mov      edx, ebp
000000014204413f  e86cd3ffff           call     0x1420414b0
0000000142044144  33d2                 xor      edx, edx
0000000142044146  b9c0000000           mov      ecx, 0xc0
000000014204414b  e8e0bdb6ff           call     0x141baff30
0000000142044150  488bd8               mov      rbx, rax
0000000142044153  4885c0               test     rax, rax
0000000142044156  7417                 je       0x14204416f
0000000142044158  48c780a800000000000000 mov      qword ptr [rax + 0xa8], 0
0000000142044163  c780b000000000080000 mov      dword ptr [rax + 0xb0], 0x800
000000014204416d  eb02                 jmp      0x142044171
000000014204416f  33db                 xor      ebx, ebx
0000000142044171  488d8ef0020000       lea      rcx, [rsi + 0x2f0]
0000000142044178  e8f3d659fe           call     0x1405e1870
000000014204417d  488918               mov      qword ptr [rax], rbx
0000000142044180  4889bba8000000       mov      qword ptr [rbx + 0xa8], rdi
0000000142044187  8b542450             mov      edx, dword ptr [rsp + 0x50]
000000014204418b  83fa01               cmp      edx, 1
000000014204418e  7512                 jne      0x1420441a2
0000000142044190  0fb68bb0000000       movzx    ecx, byte ptr [rbx + 0xb0]
0000000142044197  8d4101               lea      eax, [rcx + 1]
000000014204419a  8883b0000000         mov      byte ptr [rbx + 0xb0], al
00000001420441a0  eb0d                 jmp      0x1420441af
00000001420441a2  fe8bb1000000         dec      byte ptr [rbx + 0xb1]
00000001420441a8  0fb68bb1000000       movzx    ecx, byte ptr [rbx + 0xb1]
00000001420441af  410f2806             movaps   xmm0, xmmword ptr [r14]
00000001420441b3  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001420441b8  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
00000001420441bd  0fb6c9               movzx    ecx, cl
00000001420441c0  8bc1                 mov      eax, ecx
00000001420441c2  4803c0               add      rax, rax
00000001420441c5  0f1104c3             movups   xmmword ptr [rbx + rax*8], xmm0
00000001420441c9  89ac8b80000000       mov      dword ptr [rbx + rcx*4 + 0x80], ebp
00000001420441d0  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
00000001420441d5  889419a0000000       mov      byte ptr [rcx + rbx + 0xa0], dl
00000001420441dc  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420441e1  4883c420             add      rsp, 0x20
00000001420441e5  415e                 pop      r14
00000001420441e7  c3                   ret      
