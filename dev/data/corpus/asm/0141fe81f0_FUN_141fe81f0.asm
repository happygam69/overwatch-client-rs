; 0x141fe81f0..0x141fe82a4 linear .pdata disassembly
0000000141fe81f0  4055                 push     rbp
0000000141fe81f2  57                   push     rdi
0000000141fe81f3  4154                 push     r12
0000000141fe81f5  4883ec20             sub      rsp, 0x20
0000000141fe81f9  8b5110               mov      edx, dword ptr [rcx + 0x10]
0000000141fe81fc  33ed                 xor      ebp, ebp
0000000141fe81fe  488bf9               mov      rdi, rcx
0000000141fe8201  85d2                 test     edx, edx
0000000141fe8203  0f8e7c000000         jle      0x141fe8285
0000000141fe8209  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000141fe820e  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000141fe8213  4c89742450           mov      qword ptr [rsp + 0x50], r14
0000000141fe8218  4c897c2458           mov      qword ptr [rsp + 0x58], r15
0000000141fe821d  4533ff               xor      r15d, r15d
0000000141fe8220  488b5f18             mov      rbx, qword ptr [rdi + 0x18]
0000000141fe8224  498b1c1f             mov      rbx, qword ptr [r15 + rbx]
0000000141fe8228  4885db               test     rbx, rbx
0000000141fe822b  7437                 je       0x141fe8264
0000000141fe822d  0f1f00               nop      dword ptr [rax]
0000000141fe8230  837f0c02             cmp      dword ptr [rdi + 0xc], 2
0000000141fe8234  488b33               mov      rsi, qword ptr [rbx]
0000000141fe8237  750f                 jne      0x141fe8248
0000000141fe8239  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000141fe823d  488d4f20             lea      rcx, [rdi + 0x20]
0000000141fe8241  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000141fe8245  ff5040               call     qword ptr [rax + 0x40]
0000000141fe8248  488b8788000000       mov      rax, qword ptr [rdi + 0x88]
0000000141fe824f  488d8f88000000       lea      rcx, [rdi + 0x88]
0000000141fe8256  488bd3               mov      rdx, rbx
0000000141fe8259  ff5058               call     qword ptr [rax + 0x58]
0000000141fe825c  488bde               mov      rbx, rsi
0000000141fe825f  4885f6               test     rsi, rsi
0000000141fe8262  75cc                 jne      0x141fe8230
0000000141fe8264  8b5710               mov      edx, dword ptr [rdi + 0x10]
0000000141fe8267  ffc5                 inc      ebp
0000000141fe8269  4983c708             add      r15, 8
0000000141fe826d  3bea                 cmp      ebp, edx
0000000141fe826f  7caf                 jl       0x141fe8220
0000000141fe8271  4c8b7c2458           mov      r15, qword ptr [rsp + 0x58]
0000000141fe8276  4c8b742450           mov      r14, qword ptr [rsp + 0x50]
0000000141fe827b  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000141fe8280  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000141fe8285  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
0000000141fe8289  8d14d500000000       lea      edx, [rdx*8]
0000000141fe8290  c7471400000000       mov      dword ptr [rdi + 0x14], 0
0000000141fe8297  4883c420             add      rsp, 0x20
0000000141fe829b  415c                 pop      r12
0000000141fe829d  5f                   pop      rdi
0000000141fe829e  5d                   pop      rbp
0000000141fe829f  e98cb1c3ff           jmp      0x141c23430
