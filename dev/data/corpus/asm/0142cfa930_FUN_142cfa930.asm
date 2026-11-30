; 0x142cfa930..0x142cfa95f linear .pdata disassembly
0000000142cfa930  4053                 push     rbx
0000000142cfa932  4883ec20             sub      rsp, 0x20
0000000142cfa936  448b4134             mov      r8d, dword ptr [rcx + 0x34]
0000000142cfa93a  488bd9               mov      rbx, rcx
0000000142cfa93d  488d4a08             lea      rcx, [rdx + 8]
0000000142cfa941  41c1e005             shl      r8d, 5
0000000142cfa945  41b101               mov      r9b, 1
0000000142cfa948  488b5338             mov      rdx, qword ptr [rbx + 0x38]
0000000142cfa94c  e80f37ffff           call     0x142cee060
0000000142cfa951  48c7433800000000     mov      qword ptr [rbx + 0x38], 0
0000000142cfa959  4883c420             add      rsp, 0x20
0000000142cfa95d  5b                   pop      rbx
0000000142cfa95e  c3                   ret      
