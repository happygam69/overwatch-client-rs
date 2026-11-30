; 0x142cedde0..0x142cede36 linear .pdata disassembly
0000000142cedde0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cedde5  56                   push     rsi
0000000142cedde6  4883ec20             sub      rsp, 0x20
0000000142ceddea  33f6                 xor      esi, esi
0000000142ceddec  488bd9               mov      rbx, rcx
0000000142ceddef  397108               cmp      dword ptr [rcx + 8], esi
0000000142ceddf2  7e28                 jle      0x142cede1c
0000000142ceddf4  48897c2430           mov      qword ptr [rsp + 0x30], rdi
0000000142ceddf9  33ff                 xor      edi, edi
0000000142ceddfb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cede00  488b0b               mov      rcx, qword ptr [rbx]
0000000142cede03  488b0c0f             mov      rcx, qword ptr [rdi + rcx]
0000000142cede07  e8f400fcff           call     0x142cadf00
0000000142cede0c  ffc6                 inc      esi
0000000142cede0e  488d7f10             lea      rdi, [rdi + 0x10]
0000000142cede12  3b7308               cmp      esi, dword ptr [rbx + 8]
0000000142cede15  7ce9                 jl       0x142cede00
0000000142cede17  488b7c2430           mov      rdi, qword ptr [rsp + 0x30]
0000000142cede1c  488b0b               mov      rcx, qword ptr [rbx]
0000000142cede1f  e8dc00fcff           call     0x142cadf00
0000000142cede24  48c70300000000       mov      qword ptr [rbx], 0
0000000142cede2b  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142cede30  4883c420             add      rsp, 0x20
0000000142cede34  5e                   pop      rsi
0000000142cede35  c3                   ret      
