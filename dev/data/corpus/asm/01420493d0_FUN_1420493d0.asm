; 0x1420493d0..0x14204944f linear .pdata disassembly
00000001420493d0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420493d5  57                   push     rdi
00000001420493d6  4883ec20             sub      rsp, 0x20
00000001420493da  488bda               mov      rbx, rdx
00000001420493dd  488bf9               mov      rdi, rcx
00000001420493e0  8b91b4000000         mov      edx, dword ptr [rcx + 0xb4]
00000001420493e6  85d2                 test     edx, edx
00000001420493e8  7517                 jne      0x142049401
00000001420493ea  ba02000000           mov      edx, 2
00000001420493ef  488bcb               mov      rcx, rbx
00000001420493f2  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420493f7  4883c420             add      rsp, 0x20
00000001420493fb  5f                   pop      rdi
00000001420493fc  e9efb1faff           jmp      0x141ff45f0
0000000142049401  8b8bd8020000         mov      ecx, dword ptr [rbx + 0x2d8]
0000000142049407  440fb68bee020000     movzx    r9d, byte ptr [rbx + 0x2ee]
000000014204940f  85c9                 test     ecx, ecx
0000000142049411  7414                 je       0x142049427
0000000142049413  413bd1               cmp      edx, r9d
0000000142049416  742c                 je       0x142049444
0000000142049418  41b802000000         mov      r8d, 2
000000014204941e  410fb6d1             movzx    edx, r9b
0000000142049422  e8a9b1faff           call     0x141ff45d0
0000000142049427  0fb697b4000000       movzx    edx, byte ptr [rdi + 0xb4]
000000014204942e  41b802000000         mov      r8d, 2
0000000142049434  488bcb               mov      rcx, rbx
0000000142049437  e864b4faff           call     0x141ff48a0
000000014204943c  488bcb               mov      rcx, rbx
000000014204943f  e80c8dfbff           call     0x142002150
0000000142049444  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142049449  4883c420             add      rsp, 0x20
000000014204944d  5f                   pop      rdi
000000014204944e  c3                   ret      
