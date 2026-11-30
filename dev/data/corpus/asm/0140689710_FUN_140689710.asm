; 0x140689710..0x14068973b linear .pdata disassembly
0000000140689710  4053                 push     rbx
0000000140689712  4883ec20             sub      rsp, 0x20
0000000140689716  488d05d3f58f02       lea      rax, [rip + 0x28ff5d3]
000000014068971d  488bd9               mov      rbx, rcx
0000000140689720  488901               mov      qword ptr [rcx], rax
0000000140689723  f6c201               test     dl, 1
0000000140689726  740a                 je       0x140689732
0000000140689728  ba30000000           mov      edx, 0x30
000000014068972d  e85e685201           call     0x141baff90
0000000140689732  488bc3               mov      rax, rbx
0000000140689735  4883c420             add      rsp, 0x20
0000000140689739  5b                   pop      rbx
000000014068973a  c3                   ret      
