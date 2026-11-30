; 0x140b3d290..0x140b3d366 linear .pdata disassembly
0000000140b3d290  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140b3d295  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140b3d29a  57                   push     rdi
0000000140b3d29b  4883ec20             sub      rsp, 0x20
0000000140b3d29f  488bd9               mov      rbx, rcx
0000000140b3d2a2  e8190a6101           call     0x14214dcc0
0000000140b3d2a7  488bcb               mov      rcx, rbx
0000000140b3d2aa  488bf0               mov      rsi, rax
0000000140b3d2ad  e88e066101           call     0x14214d940
0000000140b3d2b2  488b9610010000       mov      rdx, qword ptr [rsi + 0x110]
0000000140b3d2b9  41b001               mov      r8b, 1
0000000140b3d2bc  488bcb               mov      rcx, rbx
0000000140b3d2bf  8bf8                 mov      edi, eax
0000000140b3d2c1  e88acae6ff           call     0x1409a9d50
0000000140b3d2c6  84c0                 test     al, al
0000000140b3d2c8  7459                 je       0x140b3d323
0000000140b3d2ca  488bcb               mov      rcx, rbx
0000000140b3d2cd  e88e096101           call     0x14214dc60
0000000140b3d2d2  488bc8               mov      rcx, rax
0000000140b3d2d5  488b8098040000       mov      rax, qword ptr [rax + 0x498]
0000000140b3d2dc  4899                 cqo      
0000000140b3d2de  48f7b920090000       idiv     qword ptr [rcx + 0x920]
0000000140b3d2e5  8d4f02               lea      ecx, [rdi + 2]
0000000140b3d2e8  3bc8                 cmp      ecx, eax
0000000140b3d2ea  7c0f                 jl       0x140b3d2fb
0000000140b3d2ec  8b83f8010000         mov      eax, dword ptr [rbx + 0x1f8]
0000000140b3d2f2  3bf8                 cmp      edi, eax
0000000140b3d2f4  772d                 ja       0x140b3d323
0000000140b3d2f6  83f8ff               cmp      eax, -1
0000000140b3d2f9  7428                 je       0x140b3d323
0000000140b3d2fb  486383d0010000       movsxd   rax, dword ptr [rbx + 0x1d0]
0000000140b3d302  85c0                 test     eax, eax
0000000140b3d304  7e1d                 jle      0x140b3d323
0000000140b3d306  4c8b83c8010000       mov      r8, qword ptr [rbx + 0x1c8]
0000000140b3d30d  488bc8               mov      rcx, rax
0000000140b3d310  33c0                 xor      eax, eax
0000000140b3d312  413938               cmp      dword ptr [r8], edi
0000000140b3d315  743d                 je       0x140b3d354
0000000140b3d317  48ffc0               inc      rax
0000000140b3d31a  4983c008             add      r8, 8
0000000140b3d31e  483bc1               cmp      rax, rcx
0000000140b3d321  7cef                 jl       0x140b3d312
0000000140b3d323  488b03               mov      rax, qword ptr [rbx]
0000000140b3d326  488bcb               mov      rcx, rbx
0000000140b3d329  ff90b8010000         call     qword ptr [rax + 0x1b8]
0000000140b3d32f  8b83f8010000         mov      eax, dword ptr [rbx + 0x1f8]
0000000140b3d335  83f8ff               cmp      eax, -1
0000000140b3d338  7404                 je       0x140b3d33e
0000000140b3d33a  3bf8                 cmp      edi, eax
0000000140b3d33c  7606                 jbe      0x140b3d344
0000000140b3d33e  89bbf8010000         mov      dword ptr [rbx + 0x1f8], edi
0000000140b3d344  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3d349  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140b3d34e  4883c420             add      rsp, 0x20
0000000140b3d352  5f                   pop      rdi
0000000140b3d353  c3                   ret      
0000000140b3d354  450fb64004           movzx    r8d, byte ptr [r8 + 4]
0000000140b3d359  488bd6               mov      rdx, rsi
0000000140b3d35c  488bcb               mov      rcx, rbx
0000000140b3d35f  e88cc63700           call     0x140eb99f0
0000000140b3d364  ebc9                 jmp      0x140b3d32f
