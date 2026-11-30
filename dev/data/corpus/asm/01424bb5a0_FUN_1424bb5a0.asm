; 0x1424bb5a0..0x1424bb5ec linear .pdata disassembly
00000001424bb5a0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424bb5a5  57                   push     rdi
00000001424bb5a6  4883ec30             sub      rsp, 0x30
00000001424bb5aa  488bd9               mov      rbx, rcx
00000001424bb5ad  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
00000001424bb5b2  4881c170010000       add      rcx, 0x170
00000001424bb5b9  e862961d00           call     0x142694c20
00000001424bb5be  488d8b40010000       lea      rcx, [rbx + 0x140]
00000001424bb5c5  e8166f0200           call     0x1424e24e0
00000001424bb5ca  488d8b70010000       lea      rcx, [rbx + 0x170]
00000001424bb5d1  0f28f0               movaps   xmm6, xmm0
00000001424bb5d4  e877961d00           call     0x142694c50
00000001424bb5d9  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001424bb5de  0f28c6               movaps   xmm0, xmm6
00000001424bb5e1  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
00000001424bb5e6  4883c430             add      rsp, 0x30
00000001424bb5ea  5f                   pop      rdi
00000001424bb5eb  c3                   ret      
