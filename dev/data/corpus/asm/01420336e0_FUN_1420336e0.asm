; 0x1420336e0..0x142033834 linear .pdata disassembly
00000001420336e0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
00000001420336e5  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001420336ea  57                   push     rdi
00000001420336eb  4883ec20             sub      rsp, 0x20
00000001420336ef  4883b96007000000     cmp      qword ptr [rcx + 0x760], 0
00000001420336f7  488bfa               mov      rdi, rdx
00000001420336fa  488bd9               mov      rbx, rcx
00000001420336fd  7411                 je       0x142033710
00000001420336ff  4881c168070000       add      rcx, 0x768
0000000142033706  baffffffff           mov      edx, 0xffffffff
000000014203370b  e8c08dc2ff           call     0x141c5c4d0
0000000142033710  488b8b90070000       mov      rcx, qword ptr [rbx + 0x790]
0000000142033717  4885c9               test     rcx, rcx
000000014203371a  7407                 je       0x142033723
000000014203371c  33d2                 xor      edx, edx
000000014203371e  e81d59c3ff           call     0x141c69040
0000000142033723  488b8b70070000       mov      rcx, qword ptr [rbx + 0x770]
000000014203372a  4885c9               test     rcx, rcx
000000014203372d  7407                 je       0x142033736
000000014203372f  33d2                 xor      edx, edx
0000000142033731  e80a59c3ff           call     0x141c69040
0000000142033736  488bcb               mov      rcx, rbx
0000000142033739  48c78328070000ffffffff mov      qword ptr [rbx + 0x728], 0xffffffffffffffff
0000000142033744  48c78320070000ffffffff mov      qword ptr [rbx + 0x720], 0xffffffffffffffff
000000014203374f  e8ec730000           call     0x14203ab40
0000000142033754  4533c0               xor      r8d, r8d
0000000142033757  443983f8040000       cmp      dword ptr [rbx + 0x4f8], r8d
000000014203375e  7e3e                 jle      0x14203379e
0000000142033760  33d2                 xor      edx, edx
0000000142033762  488b83f0040000       mov      rax, qword ptr [rbx + 0x4f0]
0000000142033769  4c8b0c02             mov      r9, qword ptr [rdx + rax]
000000014203376d  4985b980020000       test     qword ptr [r9 + 0x280], rdi
0000000142033774  7418                 je       0x14203378e
0000000142033776  48638b90050000       movsxd   rcx, dword ptr [rbx + 0x590]
000000014203377d  488b8380050000       mov      rax, qword ptr [rbx + 0x580]
0000000142033784  4c890cc8             mov      qword ptr [rax + rcx*8], r9
0000000142033788  ff8390050000         inc      dword ptr [rbx + 0x590]
000000014203378e  41ffc0               inc      r8d
0000000142033791  4883c208             add      rdx, 8
0000000142033795  443b83f8040000       cmp      r8d, dword ptr [rbx + 0x4f8]
000000014203379c  7cc4                 jl       0x142033762
000000014203379e  33f6                 xor      esi, esi
00000001420337a0  39b390050000         cmp      dword ptr [rbx + 0x590], esi
00000001420337a6  7e6b                 jle      0x142033813
00000001420337a8  48896c2430           mov      qword ptr [rsp + 0x30], rbp
00000001420337ad  33ff                 xor      edi, edi
00000001420337af  4c89742438           mov      qword ptr [rsp + 0x38], r14
00000001420337b4  48bd28a398471a42e201 movabs   rbp, 0x1e2421a4798a328
00000001420337be  49be0d1708b33c9e37e1 movabs   r14, 0xe1379e3cb308170d
00000001420337c8  0f1f840000000000     nop      dword ptr [rax + rax]
00000001420337d0  488b8380050000       mov      rax, qword ptr [rbx + 0x580]
00000001420337d7  4533c9               xor      r9d, r9d
00000001420337da  4533c0               xor      r8d, r8d
00000001420337dd  488b0c38             mov      rcx, qword ptr [rax + rdi]
00000001420337e1  488b5108             mov      rdx, qword ptr [rcx + 8]
00000001420337e5  488bcb               mov      rcx, rbx
00000001420337e8  4803d5               add      rdx, rbp
00000001420337eb  48c1ca22             ror      rdx, 0x22
00000001420337ef  4933d6               xor      rdx, r14
00000001420337f2  48c1ca2b             ror      rdx, 0x2b
00000001420337f6  e895050000           call     0x142033d90
00000001420337fb  ffc6                 inc      esi
00000001420337fd  488d7f08             lea      rdi, [rdi + 8]
0000000142033801  3bb390050000         cmp      esi, dword ptr [rbx + 0x590]
0000000142033807  7cc7                 jl       0x1420337d0
0000000142033809  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
000000014203380e  488b6c2430           mov      rbp, qword ptr [rsp + 0x30]
0000000142033813  488bcb               mov      rcx, rbx
0000000142033816  c7839005000000000000 mov      dword ptr [rbx + 0x590], 0
0000000142033820  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142033825  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014203382a  4883c420             add      rsp, 0x20
000000014203382e  5f                   pop      rdi
000000014203382f  e93c750000           jmp      0x14203ad70
