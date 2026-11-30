; 0x1420473a0..0x142047409 linear .pdata disassembly
00000001420473a0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420473a5  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001420473aa  57                   push     rdi
00000001420473ab  4883ec20             sub      rsp, 0x20
00000001420473af  498bd8               mov      rbx, r8
00000001420473b2  488bf2               mov      rsi, rdx
00000001420473b5  e8a6f5ffff           call     0x142046960
00000001420473ba  488bf8               mov      rdi, rax
00000001420473bd  48c1cb15             ror      rbx, 0x15
00000001420473c1  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
00000001420473cb  488bd6               mov      rdx, rsi
00000001420473ce  4833cb               xor      rcx, rbx
00000001420473d1  c6401005             mov      byte ptr [rax + 0x10], 5
00000001420473d5  48b8d85c67b8e5bd1dfe movabs   rax, 0xfe1dbde5b8675cd8
00000001420473df  48c1c91e             ror      rcx, 0x1e
00000001420473e3  4803c8               add      rcx, rax
00000001420473e6  48894f08             mov      qword ptr [rdi + 8], rcx
00000001420473ea  488b0f               mov      rcx, qword ptr [rdi]
00000001420473ed  488b4120             mov      rax, qword ptr [rcx + 0x20]
00000001420473f1  488bcf               mov      rcx, rdi
00000001420473f4  ffd0                 call     rax
00000001420473f6  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420473fb  488bc7               mov      rax, rdi
00000001420473fe  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142047403  4883c420             add      rsp, 0x20
0000000142047407  5f                   pop      rdi
0000000142047408  c3                   ret      
