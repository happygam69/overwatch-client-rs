; 0x142cc09b0..0x142cc0a0e linear .pdata disassembly
0000000142cc09b0  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cc09b5  57                   push     rdi
0000000142cc09b6  4883ec20             sub      rsp, 0x20
0000000142cc09ba  4863f2               movsxd   rsi, edx
0000000142cc09bd  488bf9               mov      rdi, rcx
0000000142cc09c0  83feff               cmp      esi, -1
0000000142cc09c3  743e                 je       0x142cc0a03
0000000142cc09c5  488b8948030000       mov      rcx, qword ptr [rcx + 0x348]
0000000142cc09cc  488bd7               mov      rdx, rdi
0000000142cc09cf  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142cc09d4  486bde58             imul     rbx, rsi, 0x58
0000000142cc09d8  4803cb               add      rcx, rbx
0000000142cc09db  e8c0490000           call     0x142cc53a0
0000000142cc09e0  8b875c030000         mov      eax, dword ptr [rdi + 0x35c]
0000000142cc09e6  4c8b8748030000       mov      r8, qword ptr [rdi + 0x348]
0000000142cc09ed  418944180c           mov      dword ptr [r8 + rbx + 0xc], eax
0000000142cc09f2  ff8f50030000         dec      dword ptr [rdi + 0x350]
0000000142cc09f8  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cc09fd  89b75c030000         mov      dword ptr [rdi + 0x35c], esi
0000000142cc0a03  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cc0a08  4883c420             add      rsp, 0x20
0000000142cc0a0c  5f                   pop      rdi
0000000142cc0a0d  c3                   ret      
