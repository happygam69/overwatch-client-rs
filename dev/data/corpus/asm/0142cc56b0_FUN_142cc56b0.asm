; 0x142cc56b0..0x142cc5723 linear .pdata disassembly
0000000142cc56b0  4053                 push     rbx
0000000142cc56b2  4883ec30             sub      rsp, 0x30
0000000142cc56b6  0fb64150             movzx    eax, byte ptr [rcx + 0x50]
0000000142cc56ba  488bd9               mov      rbx, rcx
0000000142cc56bd  84c0                 test     al, al
0000000142cc56bf  752c                 jne      0x142cc56ed
0000000142cc56c1  4863413c             movsxd   rax, dword ptr [rcx + 0x3c]
0000000142cc56c5  44884c2420           mov      byte ptr [rsp + 0x20], r9b
0000000142cc56ca  4d8bc8               mov      r9, r8
0000000142cc56cd  4c8bc3               mov      r8, rbx
0000000142cc56d0  4c8d1440             lea      r10, [rax + rax*2]
0000000142cc56d4  488b8260030000       mov      rax, qword ptr [rdx + 0x360]
0000000142cc56db  4a8d0cd0             lea      rcx, [rax + r10*8]
0000000142cc56df  e86c880300           call     0x142cfdf50
0000000142cc56e4  884352               mov      byte ptr [rbx + 0x52], al
0000000142cc56e7  4883c430             add      rsp, 0x30
0000000142cc56eb  5b                   pop      rbx
0000000142cc56ec  c3                   ret      
0000000142cc56ed  3c01                 cmp      al, 1
0000000142cc56ef  7528                 jne      0x142cc5719
0000000142cc56f1  4863493c             movsxd   rcx, dword ptr [rcx + 0x3c]
0000000142cc56f5  48c1e106             shl      rcx, 6
0000000142cc56f9  48038a78030000       add      rcx, qword ptr [rdx + 0x378]
0000000142cc5700  44884c2420           mov      byte ptr [rsp + 0x20], r9b
0000000142cc5705  4d8bc8               mov      r9, r8
0000000142cc5708  4c8bc3               mov      r8, rbx
0000000142cc570b  e8806d0300           call     0x142cfc490
0000000142cc5710  884352               mov      byte ptr [rbx + 0x52], al
0000000142cc5713  4883c430             add      rsp, 0x30
0000000142cc5717  5b                   pop      rbx
0000000142cc5718  c3                   ret      
0000000142cc5719  c6415200             mov      byte ptr [rcx + 0x52], 0
0000000142cc571d  4883c430             add      rsp, 0x30
0000000142cc5721  5b                   pop      rbx
0000000142cc5722  c3                   ret      
