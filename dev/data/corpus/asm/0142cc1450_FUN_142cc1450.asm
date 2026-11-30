; 0x142cc1450..0x142cc1534 linear .pdata disassembly
0000000142cc1450  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cc1455  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cc145a  57                   push     rdi
0000000142cc145b  4883ec30             sub      rsp, 0x30
0000000142cc145f  488bd9               mov      rbx, rcx
0000000142cc1462  488bf2               mov      rsi, rdx
0000000142cc1465  8b89080a0000         mov      ecx, dword ptr [rcx + 0xa08]
0000000142cc146b  398b0c0a0000         cmp      dword ptr [rbx + 0xa0c], ecx
0000000142cc1471  756b                 jne      0x142cc14de
0000000142cc1473  8d0409               lea      eax, [rcx + rcx]
0000000142cc1476  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142cc147b  8d0c89               lea      ecx, [rcx + rcx*4]
0000000142cc147e  8983080a0000         mov      dword ptr [rbx + 0xa08], eax
0000000142cc1484  4c8d0575952b00       lea      r8, [rip + 0x2b9575]
0000000142cc148b  c1e105               shl      ecx, 5
0000000142cc148e  4533c9               xor      r9d, r9d
0000000142cc1491  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc1496  ba10000000           mov      edx, 0x10
0000000142cc149b  e840cafeff           call     0x142cadee0
0000000142cc14a0  48638b0c0a0000       movsxd   rcx, dword ptr [rbx + 0xa0c]
0000000142cc14a7  488be8               mov      rbp, rax
0000000142cc14aa  488b93000a0000       mov      rdx, qword ptr [rbx + 0xa00]
0000000142cc14b1  4c8d0489             lea      r8, [rcx + rcx*4]
0000000142cc14b5  488bc8               mov      rcx, rax
0000000142cc14b8  49c1e004             shl      r8, 4
0000000142cc14bc  e8efcd2300           call     0x142efe2b0
0000000142cc14c1  488b8b000a0000       mov      rcx, qword ptr [rbx + 0xa00]
0000000142cc14c8  483bcb               cmp      rcx, rbx
0000000142cc14cb  7405                 je       0x142cc14d2
0000000142cc14cd  e82ecafeff           call     0x142cadf00
0000000142cc14d2  4889ab000a0000       mov      qword ptr [rbx + 0xa00], rbp
0000000142cc14d9  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cc14de  4863830c0a0000       movsxd   rax, dword ptr [rbx + 0xa0c]
0000000142cc14e5  0f2806               movaps   xmm0, xmmword ptr [rsi]
0000000142cc14e8  488d0c80             lea      rcx, [rax + rax*4]
0000000142cc14ec  488b83000a0000       mov      rax, qword ptr [rbx + 0xa00]
0000000142cc14f3  4803c9               add      rcx, rcx
0000000142cc14f6  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
0000000142cc14fa  0f284e10             movaps   xmm1, xmmword ptr [rsi + 0x10]
0000000142cc14fe  0f294cc810           movaps   xmmword ptr [rax + rcx*8 + 0x10], xmm1
0000000142cc1503  0f284620             movaps   xmm0, xmmword ptr [rsi + 0x20]
0000000142cc1507  0f2944c820           movaps   xmmword ptr [rax + rcx*8 + 0x20], xmm0
0000000142cc150c  0f284e30             movaps   xmm1, xmmword ptr [rsi + 0x30]
0000000142cc1510  0f294cc830           movaps   xmmword ptr [rax + rcx*8 + 0x30], xmm1
0000000142cc1515  0f284640             movaps   xmm0, xmmword ptr [rsi + 0x40]
0000000142cc1519  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cc151e  0f2944c840           movaps   xmmword ptr [rax + rcx*8 + 0x40], xmm0
0000000142cc1523  ff830c0a0000         inc      dword ptr [rbx + 0xa0c]
0000000142cc1529  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142cc152e  4883c430             add      rsp, 0x30
0000000142cc1532  5f                   pop      rdi
0000000142cc1533  c3                   ret      
