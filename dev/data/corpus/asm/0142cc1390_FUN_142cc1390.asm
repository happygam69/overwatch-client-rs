; 0x142cc1390..0x142cc1442 linear .pdata disassembly
0000000142cc1390  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cc1395  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cc139a  57                   push     rdi
0000000142cc139b  4883ec30             sub      rsp, 0x30
0000000142cc139f  488bd9               mov      rbx, rcx
0000000142cc13a2  488bf2               mov      rsi, rdx
0000000142cc13a5  8b8908010000         mov      ecx, dword ptr [rcx + 0x108]
0000000142cc13ab  398b0c010000         cmp      dword ptr [rbx + 0x10c], ecx
0000000142cc13b1  7564                 jne      0x142cc1417
0000000142cc13b3  8d0409               lea      eax, [rcx + rcx]
0000000142cc13b6  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142cc13bb  4c8d053e962b00       lea      r8, [rip + 0x2b963e]
0000000142cc13c2  c1e104               shl      ecx, 4
0000000142cc13c5  4533c9               xor      r9d, r9d
0000000142cc13c8  898308010000         mov      dword ptr [rbx + 0x108], eax
0000000142cc13ce  ba10000000           mov      edx, 0x10
0000000142cc13d3  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc13d8  e803cbfeff           call     0x142cadee0
0000000142cc13dd  4c63830c010000       movsxd   r8, dword ptr [rbx + 0x10c]
0000000142cc13e4  488bc8               mov      rcx, rax
0000000142cc13e7  488b9300010000       mov      rdx, qword ptr [rbx + 0x100]
0000000142cc13ee  488be8               mov      rbp, rax
0000000142cc13f1  49c1e003             shl      r8, 3
0000000142cc13f5  e8b6ce2300           call     0x142efe2b0
0000000142cc13fa  488b8b00010000       mov      rcx, qword ptr [rbx + 0x100]
0000000142cc1401  483bcb               cmp      rcx, rbx
0000000142cc1404  7405                 je       0x142cc140b
0000000142cc1406  e8f5cafeff           call     0x142cadf00
0000000142cc140b  4889ab00010000       mov      qword ptr [rbx + 0x100], rbp
0000000142cc1412  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cc1417  4863930c010000       movsxd   rdx, dword ptr [rbx + 0x10c]
0000000142cc141e  488b06               mov      rax, qword ptr [rsi]
0000000142cc1421  488b8b00010000       mov      rcx, qword ptr [rbx + 0x100]
0000000142cc1428  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cc142d  488904d1             mov      qword ptr [rcx + rdx*8], rax
0000000142cc1431  ff830c010000         inc      dword ptr [rbx + 0x10c]
0000000142cc1437  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142cc143c  4883c430             add      rsp, 0x30
0000000142cc1440  5f                   pop      rdi
0000000142cc1441  c3                   ret      
