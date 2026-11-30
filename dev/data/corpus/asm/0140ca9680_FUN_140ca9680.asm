; 0x140ca9680..0x140ca9725 linear .pdata disassembly
0000000140ca9680  4053                 push     rbx
0000000140ca9682  4883ec20             sub      rsp, 0x20
0000000140ca9686  80b9771a000000       cmp      byte ptr [rcx + 0x1a77], 0
0000000140ca968d  488bd9               mov      rbx, rcx
0000000140ca9690  7523                 jne      0x140ca96b5
0000000140ca9692  80b97c1a000000       cmp      byte ptr [rcx + 0x1a7c], 0
0000000140ca9699  741a                 je       0x140ca96b5
0000000140ca969b  4881c1d0100000       add      rcx, 0x10d0
0000000140ca96a2  e85959ffff           call     0x140c9f000
0000000140ca96a7  488983b0190000       mov      qword ptr [rbx + 0x19b0], rax
0000000140ca96ae  c683771a000001       mov      byte ptr [rbx + 0x1a77], 1
0000000140ca96b5  488b03               mov      rax, qword ptr [rbx]
0000000140ca96b8  488bcb               mov      rcx, rbx
0000000140ca96bb  ff90a8000000         call     qword ptr [rax + 0xa8]
0000000140ca96c1  83f802               cmp      eax, 2
0000000140ca96c4  7459                 je       0x140ca971f
0000000140ca96c6  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140ca96cd  48897c2430           mov      qword ptr [rsp + 0x30], rdi
0000000140ca96d2  488d93901a0000       lea      rdx, [rbx + 0x1a90]
0000000140ca96d9  e86250ffff           call     0x140c9e740
0000000140ca96de  84c0                 test     al, al
0000000140ca96e0  7538                 jne      0x140ca971a
0000000140ca96e2  0f2805d7365e02       movaps   xmm0, xmmword ptr [rip + 0x25e36d7]
0000000140ca96e9  0f1183901a0000       movups   xmmword ptr [rbx + 0x1a90], xmm0
0000000140ca96f0  0f280dd9365e02       movaps   xmm1, xmmword ptr [rip + 0x25e36d9]
0000000140ca96f7  0f118ba01a0000       movups   xmmword ptr [rbx + 0x1aa0], xmm1
0000000140ca96fe  0f2805db365e02       movaps   xmm0, xmmword ptr [rip + 0x25e36db]
0000000140ca9705  0f1183b01a0000       movups   xmmword ptr [rbx + 0x1ab0], xmm0
0000000140ca970c  0f280ddd365e02       movaps   xmm1, xmmword ptr [rip + 0x25e36dd]
0000000140ca9713  0f118bc01a0000       movups   xmmword ptr [rbx + 0x1ac0], xmm1
0000000140ca971a  488b7c2430           mov      rdi, qword ptr [rsp + 0x30]
0000000140ca971f  4883c420             add      rsp, 0x20
0000000140ca9723  5b                   pop      rbx
0000000140ca9724  c3                   ret      
