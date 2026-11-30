; 0x142cf7c10..0x142cf7c79 linear .pdata disassembly
0000000142cf7c10  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf7c15  57                   push     rdi
0000000142cf7c16  4883ec20             sub      rsp, 0x20
0000000142cf7c1a  488b19               mov      rbx, qword ptr [rcx]
0000000142cf7c1d  488bf9               mov      rdi, rcx
0000000142cf7c20  4881c390000000       add      rbx, 0x90
0000000142cf7c27  4883c108             add      rcx, 8
0000000142cf7c2b  488bd3               mov      rdx, rbx
0000000142cf7c2e  e87d250200           call     0x142d1a1b0
0000000142cf7c33  488b97b8000000       mov      rdx, qword ptr [rdi + 0xb8]
0000000142cf7c3a  488bcb               mov      rcx, rbx
0000000142cf7c3d  e8be66ffff           call     0x142cee300
0000000142cf7c42  488b97b0000000       mov      rdx, qword ptr [rdi + 0xb0]
0000000142cf7c49  488bcb               mov      rcx, rbx
0000000142cf7c4c  e8af66ffff           call     0x142cee300
0000000142cf7c51  488b97a8000000       mov      rdx, qword ptr [rdi + 0xa8]
0000000142cf7c58  488bcb               mov      rcx, rbx
0000000142cf7c5b  e8a066ffff           call     0x142cee300
0000000142cf7c60  488b9790000000       mov      rdx, qword ptr [rdi + 0x90]
0000000142cf7c67  488bcb               mov      rcx, rbx
0000000142cf7c6a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf7c6f  4883c420             add      rsp, 0x20
0000000142cf7c73  5f                   pop      rdi
0000000142cf7c74  e98766ffff           jmp      0x142cee300
