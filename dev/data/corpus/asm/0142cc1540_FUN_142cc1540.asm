; 0x142cc1540..0x142cc160b linear .pdata disassembly
0000000142cc1540  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cc1545  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cc154a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cc154f  57                   push     rdi
0000000142cc1550  4883ec60             sub      rsp, 0x60
0000000142cc1554  83ba0801000000       cmp      dword ptr [rdx + 0x108], 0
0000000142cc155b  498bf1               mov      rsi, r9
0000000142cc155e  498be8               mov      rbp, r8
0000000142cc1561  c7820c01000000000000 mov      dword ptr [rdx + 0x10c], 0
0000000142cc156b  488bda               mov      rbx, rdx
0000000142cc156e  488bf9               mov      rdi, rcx
0000000142cc1571  7d44                 jge      0x142cc15b7
0000000142cc1573  488b8a00010000       mov      rcx, qword ptr [rdx + 0x100]
0000000142cc157a  c7820801000000000000 mov      dword ptr [rdx + 0x108], 0
0000000142cc1584  483bca               cmp      rcx, rdx
0000000142cc1587  7405                 je       0x142cc158e
0000000142cc1589  e872c9feff           call     0x142cadf00
0000000142cc158e  8b8b08010000         mov      ecx, dword ptr [rbx + 0x108]
0000000142cc1594  4c8d0565942b00       lea      r8, [rip + 0x2b9465]
0000000142cc159b  c1e103               shl      ecx, 3
0000000142cc159e  4533c9               xor      r9d, r9d
0000000142cc15a1  ba10000000           mov      edx, 0x10
0000000142cc15a6  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc15ab  e830c9feff           call     0x142cadee0
0000000142cc15b0  48898300010000       mov      qword ptr [rbx + 0x100], rax
0000000142cc15b7  4c8b0e               mov      r9, qword ptr [rsi]
0000000142cc15ba  488d8fb0010000       lea      rcx, [rdi + 0x1b0]
0000000142cc15c1  4c894c2438           mov      qword ptr [rsp + 0x38], r9
0000000142cc15c6  488d542430           lea      rdx, [rsp + 0x30]
0000000142cc15cb  0f57c0               xorps    xmm0, xmm0
0000000142cc15ce  49c1e930             shr      r9, 0x30
0000000142cc15d2  4c8bc5               mov      r8, rbp
0000000142cc15d5  48c744244000000000   mov      qword ptr [rsp + 0x40], 0
0000000142cc15de  f30f7f442448         movdqu   xmmword ptr [rsp + 0x48], xmm0
0000000142cc15e4  48897c2430           mov      qword ptr [rsp + 0x30], rdi
0000000142cc15e9  48895c2458           mov      qword ptr [rsp + 0x58], rbx
0000000142cc15ee  e81dbcffff           call     0x142cbd210
0000000142cc15f3  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cc15f8  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
0000000142cc15fd  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
0000000142cc1605  4883c460             add      rsp, 0x60
0000000142cc1609  5f                   pop      rdi
0000000142cc160a  c3                   ret      
