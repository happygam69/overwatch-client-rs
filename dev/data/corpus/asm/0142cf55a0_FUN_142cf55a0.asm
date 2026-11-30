; 0x142cf55a0..0x142cf561b linear .pdata disassembly
0000000142cf55a0  4885c9               test     rcx, rcx
0000000142cf55a3  7475                 je       0x142cf561a
0000000142cf55a5  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf55aa  57                   push     rdi
0000000142cf55ab  4883ec20             sub      rsp, 0x20
0000000142cf55af  488bd9               mov      rbx, rcx
0000000142cf55b2  488bfa               mov      rdi, rdx
0000000142cf55b5  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000142cf55b9  488b09               mov      rcx, qword ptr [rcx]
0000000142cf55bc  e85f51fcff           call     0x142cba720
0000000142cf55c1  3c01                 cmp      al, 1
0000000142cf55c3  742b                 je       0x142cf55f0
0000000142cf55c5  0f108360050000       movups   xmm0, xmmword ptr [rbx + 0x560]
0000000142cf55cc  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cf55cf  0f108b70050000       movups   xmm1, xmmword ptr [rbx + 0x570]
0000000142cf55d6  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142cf55da  0f108380050000       movups   xmm0, xmmword ptr [rbx + 0x580]
0000000142cf55e1  0f114720             movups   xmmword ptr [rdi + 0x20], xmm0
0000000142cf55e5  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf55ea  4883c420             add      rsp, 0x20
0000000142cf55ee  5f                   pop      rdi
0000000142cf55ef  c3                   ret      
0000000142cf55f0  488b4b28             mov      rcx, qword ptr [rbx + 0x28]
0000000142cf55f4  488b09               mov      rcx, qword ptr [rcx]
0000000142cf55f7  e82443fcff           call     0x142cb9920
0000000142cf55fc  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf5601  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cf5604  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cf5607  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cf560b  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142cf560f  8b4020               mov      eax, dword ptr [rax + 0x20]
0000000142cf5612  894720               mov      dword ptr [rdi + 0x20], eax
0000000142cf5615  4883c420             add      rsp, 0x20
0000000142cf5619  5f                   pop      rdi
0000000142cf561a  c3                   ret      
