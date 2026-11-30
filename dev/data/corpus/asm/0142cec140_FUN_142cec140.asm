; 0x142cec140..0x142cec16d linear .pdata disassembly
0000000142cec140  4053                 push     rbx
0000000142cec142  4883ec20             sub      rsp, 0x20
0000000142cec146  488bd9               mov      rbx, rcx
0000000142cec149  488b09               mov      rcx, qword ptr [rcx]
0000000142cec14c  488b8908010000       mov      rcx, qword ptr [rcx + 0x108]
0000000142cec153  e8a81dfcff           call     0x142cadf00
0000000142cec158  488b0b               mov      rcx, qword ptr [rbx]
0000000142cec15b  e8a01dfcff           call     0x142cadf00
0000000142cec160  48c70300000000       mov      qword ptr [rbx], 0
0000000142cec167  4883c420             add      rsp, 0x20
0000000142cec16b  5b                   pop      rbx
0000000142cec16c  c3                   ret      
