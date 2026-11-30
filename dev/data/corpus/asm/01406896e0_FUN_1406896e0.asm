; 0x1406896e0..0x14068970b linear .pdata disassembly
00000001406896e0  4053                 push     rbx
00000001406896e2  4883ec20             sub      rsp, 0x20
00000001406896e6  488d0503f68f02       lea      rax, [rip + 0x28ff603]
00000001406896ed  488bd9               mov      rbx, rcx
00000001406896f0  488901               mov      qword ptr [rcx], rax
00000001406896f3  f6c201               test     dl, 1
00000001406896f6  740a                 je       0x140689702
00000001406896f8  ba20000000           mov      edx, 0x20
00000001406896fd  e88e685201           call     0x141baff90
0000000140689702  488bc3               mov      rax, rbx
0000000140689705  4883c420             add      rsp, 0x20
0000000140689709  5b                   pop      rbx
000000014068970a  c3                   ret      
