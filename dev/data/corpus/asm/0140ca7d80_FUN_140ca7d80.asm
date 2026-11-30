; 0x140ca7d80..0x140ca7e66 linear .pdata disassembly
0000000140ca7d80  4056                 push     rsi
0000000140ca7d82  4883ec20             sub      rsp, 0x20
0000000140ca7d86  80b9781a000000       cmp      byte ptr [rcx + 0x1a78], 0
0000000140ca7d8d  488bf1               mov      rsi, rcx
0000000140ca7d90  0f84c8000000         je       0x140ca7e5e
0000000140ca7d96  80b95806000000       cmp      byte ptr [rcx + 0x658], 0
0000000140ca7d9d  0f84bb000000         je       0x140ca7e5e
0000000140ca7da3  8b9198060000         mov      edx, dword ptr [rcx + 0x698]
0000000140ca7da9  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000140ca7dae  33db                 xor      ebx, ebx
0000000140ca7db0  48896c2438           mov      qword ptr [rsp + 0x38], rbp
0000000140ca7db5  40b501               mov      bpl, 1
0000000140ca7db8  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000140ca7dbd  8bb9e4000000         mov      edi, dword ptr [rcx + 0xe4]
0000000140ca7dc3  85d2                 test     edx, edx
0000000140ca7dc5  0f8e7a000000         jle      0x140ca7e45
0000000140ca7dcb  4c8b8190060000       mov      r8, qword ptr [rcx + 0x690]
0000000140ca7dd2  4863c3               movsxd   rax, ebx
0000000140ca7dd5  488d0440             lea      rax, [rax + rax*2]
0000000140ca7dd9  48c1e004             shl      rax, 4
0000000140ca7ddd  4903c0               add      rax, r8
0000000140ca7de0  3b781c               cmp      edi, dword ptr [rax + 0x1c]
0000000140ca7de3  7205                 jb       0x140ca7dea
0000000140ca7de5  3b7820               cmp      edi, dword ptr [rax + 0x20]
0000000140ca7de8  7208                 jb       0x140ca7df2
0000000140ca7dea  ffc3                 inc      ebx
0000000140ca7dec  3bda                 cmp      ebx, edx
0000000140ca7dee  7ce2                 jl       0x140ca7dd2
0000000140ca7df0  eb53                 jmp      0x140ca7e45
0000000140ca7df2  4885c0               test     rax, rax
0000000140ca7df5  744e                 je       0x140ca7e45
0000000140ca7df7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140ca7e00  488b4828             mov      rcx, qword ptr [rax + 0x28]
0000000140ca7e04  488b01               mov      rax, qword ptr [rcx]
0000000140ca7e07  ff5078               call     qword ptr [rax + 0x78]
0000000140ca7e0a  8b9698060000         mov      edx, dword ptr [rsi + 0x698]
0000000140ca7e10  ffc3                 inc      ebx
0000000140ca7e12  4022e8               and      bpl, al
0000000140ca7e15  3bda                 cmp      ebx, edx
0000000140ca7e17  7d2c                 jge      0x140ca7e45
0000000140ca7e19  4c8b8690060000       mov      r8, qword ptr [rsi + 0x690]
0000000140ca7e20  4863c3               movsxd   rax, ebx
0000000140ca7e23  488d0440             lea      rax, [rax + rax*2]
0000000140ca7e27  48c1e004             shl      rax, 4
0000000140ca7e2b  4903c0               add      rax, r8
0000000140ca7e2e  3b781c               cmp      edi, dword ptr [rax + 0x1c]
0000000140ca7e31  7205                 jb       0x140ca7e38
0000000140ca7e33  3b7820               cmp      edi, dword ptr [rax + 0x20]
0000000140ca7e36  7208                 jb       0x140ca7e40
0000000140ca7e38  ffc3                 inc      ebx
0000000140ca7e3a  3bda                 cmp      ebx, edx
0000000140ca7e3c  7ce2                 jl       0x140ca7e20
0000000140ca7e3e  eb05                 jmp      0x140ca7e45
0000000140ca7e40  4885c0               test     rax, rax
0000000140ca7e43  75bb                 jne      0x140ca7e00
0000000140ca7e45  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000140ca7e4a  400fb6c5             movzx    eax, bpl
0000000140ca7e4e  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140ca7e53  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140ca7e58  4883c420             add      rsp, 0x20
0000000140ca7e5c  5e                   pop      rsi
0000000140ca7e5d  c3                   ret      
0000000140ca7e5e  32c0                 xor      al, al
0000000140ca7e60  4883c420             add      rsp, 0x20
0000000140ca7e64  5e                   pop      rsi
0000000140ca7e65  c3                   ret      
