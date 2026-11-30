; 0x140c12630..0x140c12715 linear .pdata disassembly
0000000140c12630  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140c12635  57                   push     rdi
0000000140c12636  4156                 push     r14
0000000140c12638  4157                 push     r15
0000000140c1263a  4883ec40             sub      rsp, 0x40
0000000140c1263e  448b7a10             mov      r15d, dword ptr [rdx + 0x10]
0000000140c12642  33ff                 xor      edi, edi
0000000140c12644  4c8bf2               mov      r14, rdx
0000000140c12647  488be9               mov      rbp, rcx
0000000140c1264a  397920               cmp      dword ptr [rcx + 0x20], edi
0000000140c1264d  0f8eb3000000         jle      0x140c12706
0000000140c12653  48895c2460           mov      qword ptr [rsp + 0x60], rbx
0000000140c12658  8bdf                 mov      ebx, edi
0000000140c1265a  4889742468           mov      qword ptr [rsp + 0x68], rsi
0000000140c1265f  90                   nop      
0000000140c12660  488b4d18             mov      rcx, qword ptr [rbp + 0x18]
0000000140c12664  418b4610             mov      eax, dword ptr [r14 + 0x10]
0000000140c12668  39440b10             cmp      dword ptr [rbx + rcx + 0x10], eax
0000000140c1266c  7506                 jne      0x140c12674
0000000140c1266e  4183ff03             cmp      r15d, 3
0000000140c12672  7524                 jne      0x140c12698
0000000140c12674  4863f7               movsxd   rsi, edi
0000000140c12677  498bd6               mov      rdx, r14
0000000140c1267a  488d0476             lea      rax, [rsi + rsi*2]
0000000140c1267e  488d0cc1             lea      rcx, [rcx + rax*8]
0000000140c12682  e8b9dd0702           call     0x142c90440
0000000140c12687  84c0                 test     al, al
0000000140c12689  7510                 jne      0x140c1269b
0000000140c1268b  ffc7                 inc      edi
0000000140c1268d  4883c318             add      rbx, 0x18
0000000140c12691  3b7d20               cmp      edi, dword ptr [rbp + 0x20]
0000000140c12694  7cca                 jl       0x140c12660
0000000140c12696  eb64                 jmp      0x140c126fc
0000000140c12698  4863f7               movsxd   rsi, edi
0000000140c1269b  488b5518             mov      rdx, qword ptr [rbp + 0x18]
0000000140c1269f  488d0476             lea      rax, [rsi + rsi*2]
0000000140c126a3  488d1cc500000000     lea      rbx, [rax*8]
0000000140c126ab  4803d3               add      rdx, rbx
0000000140c126ae  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140c126b3  e828930402           call     0x142c5b9e0
0000000140c126b8  48035d18             add      rbx, qword ptr [rbp + 0x18]
0000000140c126bc  8b4520               mov      eax, dword ptr [rbp + 0x20]
0000000140c126bf  2bc7                 sub      eax, edi
0000000140c126c1  ffc8                 dec      eax
0000000140c126c3  488d7318             lea      rsi, [rbx + 0x18]
0000000140c126c7  4863f8               movsxd   rdi, eax
0000000140c126ca  483bde               cmp      rbx, rsi
0000000140c126cd  742a                 je       0x140c126f9
0000000140c126cf  85c0                 test     eax, eax
0000000140c126d1  7426                 je       0x140c126f9
0000000140c126d3  0f1f4000             nop      dword ptr [rax]
0000000140c126d7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140c126e0  488bd6               mov      rdx, rsi
0000000140c126e3  488bcb               mov      rcx, rbx
0000000140c126e6  4883c618             add      rsi, 0x18
0000000140c126ea  4883c318             add      rbx, 0x18
0000000140c126ee  e84d320702           call     0x142c85940
0000000140c126f3  4883ef01             sub      rdi, 1
0000000140c126f7  75e7                 jne      0x140c126e0
0000000140c126f9  ff4d20               dec      dword ptr [rbp + 0x20]
0000000140c126fc  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000140c12701  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140c12706  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000140c1270b  4883c440             add      rsp, 0x40
0000000140c1270f  415f                 pop      r15
0000000140c12711  415e                 pop      r14
0000000140c12713  5f                   pop      rdi
0000000140c12714  c3                   ret      
