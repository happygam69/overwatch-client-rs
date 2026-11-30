; 0x141c57ba0..0x141c57c39 linear .pdata disassembly
0000000141c57ba0  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000141c57ba5  4157                 push     r15
0000000141c57ba7  4883ec20             sub      rsp, 0x20
0000000141c57bab  4c8bf9               mov      r15, rcx
0000000141c57bae  418bc0               mov      eax, r8d
0000000141c57bb1  48c1e805             shr      rax, 5
0000000141c57bb5  4c8bf2               mov      r14, rdx
0000000141c57bb8  418b1487             mov      edx, dword ptr [r15 + rax*4]
0000000141c57bbc  4d8d0c87             lea      r9, [r15 + rax*4]
0000000141c57bc0  418bc8               mov      ecx, r8d
0000000141c57bc3  8bc2                 mov      eax, edx
0000000141c57bc5  83e11f               and      ecx, 0x1f
0000000141c57bc8  d3e8                 shr      eax, cl
0000000141c57bca  a801                 test     al, 1
0000000141c57bcc  755f                 jne      0x141c57c2d
0000000141c57bce  0fabca               bts      edx, ecx
0000000141c57bd1  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000141c57bd6  4963c0               movsxd   rax, r8d
0000000141c57bd9  33db                 xor      ebx, ebx
0000000141c57bdb  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000141c57be0  418911               mov      dword ptr [r9], edx
0000000141c57be3  488d0c40             lea      rcx, [rax + rax*2]
0000000141c57be7  41395cce08           cmp      dword ptr [r14 + rcx*8 + 8], ebx
0000000141c57bec  498d34ce             lea      rsi, [r14 + rcx*8]
0000000141c57bf0  7e31                 jle      0x141c57c23
0000000141c57bf2  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000141c57bf7  8bfb                 mov      edi, ebx
0000000141c57bf9  0f1f8000000000       nop      dword ptr [rax]
0000000141c57c00  488b06               mov      rax, qword ptr [rsi]
0000000141c57c03  498bd6               mov      rdx, r14
0000000141c57c06  498bcf               mov      rcx, r15
0000000141c57c09  440fb60438           movzx    r8d, byte ptr [rax + rdi]
0000000141c57c0e  e88dffffff           call     0x141c57ba0
0000000141c57c13  ffc3                 inc      ebx
0000000141c57c15  488d7f01             lea      rdi, [rdi + 1]
0000000141c57c19  3b5e08               cmp      ebx, dword ptr [rsi + 8]
0000000141c57c1c  7ce2                 jl       0x141c57c00
0000000141c57c1e  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000141c57c23  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141c57c28  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000141c57c2d  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000141c57c32  4883c420             add      rsp, 0x20
0000000141c57c36  415f                 pop      r15
0000000141c57c38  c3                   ret      
