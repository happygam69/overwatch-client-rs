; 0x140c12830..0x140c128e5 linear .pdata disassembly
0000000140c12830  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140c12835  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140c1283a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000140c1283f  4156                 push     r14
0000000140c12841  4883ec20             sub      rsp, 0x20
0000000140c12845  488bf1               mov      rsi, rcx
0000000140c12848  48b8a416442a679d3b3c movabs   rax, 0x3c3b9d672a4416a4
0000000140c12852  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000140c12856  4c8bf2               mov      r14, rdx
0000000140c12859  4803c8               add      rcx, rax
0000000140c1285c  48b8d7dd0adc628479f9 movabs   rax, 0xf9798462dc0addd7
0000000140c12866  4833c8               xor      rcx, rax
0000000140c12869  e842660100           call     0x140c28eb0
0000000140c1286e  4885c0               test     rax, rax
0000000140c12871  7412                 je       0x140c12885
0000000140c12873  488b10               mov      rdx, qword ptr [rax]
0000000140c12876  488bc8               mov      rcx, rax
0000000140c12879  4c8b4218             mov      r8, qword ptr [rdx + 0x18]
0000000140c1287d  ba3e000000           mov      edx, 0x3e
0000000140c12882  41ffd0               call     r8
0000000140c12885  48635620             movsxd   rdx, dword ptr [rsi + 0x20]
0000000140c12889  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
0000000140c1288d  e82ef998ff           call     0x1405a21c0
0000000140c12892  33db                 xor      ebx, ebx
0000000140c12894  488d4e18             lea      rcx, [rsi + 0x18]
0000000140c12898  895e20               mov      dword ptr [rsi + 0x20], ebx
0000000140c1289b  418b7e08             mov      edi, dword ptr [r14 + 8]
0000000140c1289f  8bd7                 mov      edx, edi
0000000140c128a1  e84a000000           call     0x140c128f0
0000000140c128a6  85ff                 test     edi, edi
0000000140c128a8  7e25                 jle      0x140c128cf
0000000140c128aa  660f1f440000         nop      word ptr [rax + rax]
0000000140c128b0  498b16               mov      rdx, qword ptr [r14]
0000000140c128b3  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
0000000140c128b7  4803d3               add      rdx, rbx
0000000140c128ba  4803cb               add      rcx, rbx
0000000140c128bd  e8ae2e0702           call     0x142c85770
0000000140c128c2  4881c378010000       add      rbx, 0x178
0000000140c128c9  4883ef01             sub      rdi, 1
0000000140c128cd  75e1                 jne      0x140c128b0
0000000140c128cf  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c128d4  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140c128d9  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000140c128de  4883c420             add      rsp, 0x20
0000000140c128e2  415e                 pop      r14
0000000140c128e4  c3                   ret      
