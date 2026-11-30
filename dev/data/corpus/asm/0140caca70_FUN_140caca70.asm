; 0x140caca70..0x140cacabc linear .pdata disassembly
0000000140caca70  4053                 push     rbx
0000000140caca72  4883ec20             sub      rsp, 0x20
0000000140caca76  48b8cad5453d1d1a3eca movabs   rax, 0xca3e1a1d3d45d5ca
0000000140caca80  c7411401000000       mov      dword ptr [rcx + 0x14], 1
0000000140caca87  48894108             mov      qword ptr [rcx + 8], rax
0000000140caca8b  488bd9               mov      rbx, rcx
0000000140caca8e  488d056b363302       lea      rax, [rip + 0x233366b]
0000000140caca95  488901               mov      qword ptr [rcx], rax
0000000140caca98  4883c130             add      rcx, 0x30
0000000140caca9c  e8bf4d8400           call     0x1414f1860
0000000140cacaa1  488b0568384602       mov      rax, qword ptr [rip + 0x2463868]
0000000140cacaa8  48894324             mov      qword ptr [rbx + 0x24], rax
0000000140cacaac  488bc3               mov      rax, rbx
0000000140cacaaf  c7432000000000       mov      dword ptr [rbx + 0x20], 0
0000000140cacab6  4883c420             add      rsp, 0x20
0000000140cacaba  5b                   pop      rbx
0000000140cacabb  c3                   ret      
