; 0x14204f8c0..0x14204f8eb linear .pdata disassembly
000000014204f8c0  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204f8c5  57                   push     rdi
000000014204f8c6  4883ec20             sub      rsp, 0x20
000000014204f8ca  488bfa               mov      rdi, rdx
000000014204f8cd  488bd9               mov      rbx, rcx
000000014204f8d0  e81b3b0000           call     0x1420533f0
000000014204f8d5  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204f8d9  0f1007               movups   xmm0, xmmword ptr [rdi]
000000014204f8dc  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204f8e1  0f114050             movups   xmmword ptr [rax + 0x50], xmm0
000000014204f8e5  4883c420             add      rsp, 0x20
000000014204f8e9  5f                   pop      rdi
000000014204f8ea  c3                   ret      
