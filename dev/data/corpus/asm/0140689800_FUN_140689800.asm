; 0x140689800..0x14068982b linear .pdata disassembly
0000000140689800  4053                 push     rbx
0000000140689802  4883ec20             sub      rsp, 0x20
0000000140689806  488d0563f48f02       lea      rax, [rip + 0x28ff463]
000000014068980d  488bd9               mov      rbx, rcx
0000000140689810  488901               mov      qword ptr [rcx], rax
0000000140689813  f6c201               test     dl, 1
0000000140689816  740a                 je       0x140689822
0000000140689818  ba68000000           mov      edx, 0x68
000000014068981d  e86e675201           call     0x141baff90
0000000140689822  488bc3               mov      rax, rbx
0000000140689825  4883c420             add      rsp, 0x20
0000000140689829  5b                   pop      rbx
000000014068982a  c3                   ret      
