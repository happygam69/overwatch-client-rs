; 0x1406525e0..0x140652606 linear .pdata disassembly
00000001406525e0  4053                 push     rbx
00000001406525e2  4883ec20             sub      rsp, 0x20
00000001406525e6  488bd9               mov      rbx, rcx
00000001406525e9  e8d2ce3700           call     0x1409cf4c0
00000001406525ee  0fb6d0               movzx    edx, al
00000001406525f1  488d4201             lea      rax, [rdx + 1]
00000001406525f5  48c1e004             shl      rax, 4
00000001406525f9  48894328             mov      qword ptr [rbx + 0x28], rax
00000001406525fd  885330               mov      byte ptr [rbx + 0x30], dl
0000000140652600  4883c420             add      rsp, 0x20
0000000140652604  5b                   pop      rbx
0000000140652605  c3                   ret      
