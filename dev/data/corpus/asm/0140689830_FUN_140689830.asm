; 0x140689830..0x14068985b linear .pdata disassembly
0000000140689830  4053                 push     rbx
0000000140689832  4883ec20             sub      rsp, 0x20
0000000140689836  488d0533f48f02       lea      rax, [rip + 0x28ff433]
000000014068983d  488bd9               mov      rbx, rcx
0000000140689840  488901               mov      qword ptr [rcx], rax
0000000140689843  f6c201               test     dl, 1
0000000140689846  740a                 je       0x140689852
0000000140689848  ba08000000           mov      edx, 8
000000014068984d  e83e675201           call     0x141baff90
0000000140689852  488bc3               mov      rax, rbx
0000000140689855  4883c420             add      rsp, 0x20
0000000140689859  5b                   pop      rbx
000000014068985a  c3                   ret      
