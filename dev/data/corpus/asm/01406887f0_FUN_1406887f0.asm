; 0x1406887f0..0x14068881c linear .pdata disassembly
00000001406887f0  4053                 push     rbx
00000001406887f2  4883ec20             sub      rsp, 0x20
00000001406887f6  488bd9               mov      rbx, rcx
00000001406887f9  e8c2f05c01           call     0x141c578c0
00000001406887fe  488d054b059002       lea      rax, [rip + 0x290054b]
0000000140688805  488903               mov      qword ptr [rbx], rax
0000000140688808  488d05b9059002       lea      rax, [rip + 0x29005b9]
000000014068880f  48894310             mov      qword ptr [rbx + 0x10], rax
0000000140688813  488bc3               mov      rax, rbx
0000000140688816  4883c420             add      rsp, 0x20
000000014068881a  5b                   pop      rbx
000000014068881b  c3                   ret      
