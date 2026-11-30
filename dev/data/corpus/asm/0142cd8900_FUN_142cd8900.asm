; 0x142cd8900..0x142cd8a36 linear .pdata disassembly
0000000142cd8900  4053                 push     rbx
0000000142cd8902  56                   push     rsi
0000000142cd8903  57                   push     rdi
0000000142cd8904  4883ec30             sub      rsp, 0x30
0000000142cd8908  837914ff             cmp      dword ptr [rcx + 0x14], -1
0000000142cd890c  488bf9               mov      rdi, rcx
0000000142cd890f  0f85ea000000         jne      0x142cd89ff
0000000142cd8915  448b410c             mov      r8d, dword ptr [rcx + 0xc]
0000000142cd8919  418bc0               mov      eax, r8d
0000000142cd891c  99                   cdq      
0000000142cd891d  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142cd8922  2bc2                 sub      eax, edx
0000000142cd8924  4c89742460           mov      qword ptr [rsp + 0x60], r14
0000000142cd8929  d1f8                 sar      eax, 1
0000000142cd892b  ba10000000           mov      edx, 0x10
0000000142cd8930  468d3400             lea      r14d, [rax + r8]
0000000142cd8934  b802000000           mov      eax, 2
0000000142cd8939  443bf0               cmp      r14d, eax
0000000142cd893c  4c8d05bd202a00       lea      r8, [rip + 0x2a20bd]
0000000142cd8943  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd8948  440f4cf0             cmovl    r14d, eax
0000000142cd894c  4533c9               xor      r9d, r9d
0000000142cd894f  438d0c76             lea      ecx, [r14 + r14*2]
0000000142cd8953  c1e107               shl      ecx, 7
0000000142cd8956  e88555fdff           call     0x142cadee0
0000000142cd895b  4963de               movsxd   rbx, r14d
0000000142cd895e  33d2                 xor      edx, edx
0000000142cd8960  488bc8               mov      rcx, rax
0000000142cd8963  488be8               mov      rbp, rax
0000000142cd8966  4c8d045b             lea      r8, [rbx + rbx*2]
0000000142cd896a  49c1e007             shl      r8, 7
0000000142cd896e  e8dd5f2200           call     0x142efe950
0000000142cd8973  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cd8977  488b17               mov      rdx, qword ptr [rdi]
0000000142cd897a  4c8d0449             lea      r8, [rcx + rcx*2]
0000000142cd897e  488bcd               mov      rcx, rbp
0000000142cd8981  49c1e007             shl      r8, 7
0000000142cd8985  e826592200           call     0x142efe2b0
0000000142cd898a  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cd898e  4c8d43ff             lea      r8, [rbx - 1]
0000000142cd8992  894f14               mov      dword ptr [rdi + 0x14], ecx
0000000142cd8995  4c8bc9               mov      r9, rcx
0000000142cd8998  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cd899c  493bc8               cmp      rcx, r8
0000000142cd899f  7d34                 jge      0x142cd89d5
0000000142cd89a1  4b8d0449             lea      rax, [r9 + r9*2]
0000000142cd89a5  ffc1                 inc      ecx
0000000142cd89a7  48c1e007             shl      rax, 7
0000000142cd89ab  498bd0               mov      rdx, r8
0000000142cd89ae  4803c5               add      rax, rbp
0000000142cd89b1  492bd1               sub      rdx, r9
0000000142cd89b4  0f1f4000             nop      dword ptr [rax]
0000000142cd89b8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd89c0  8908                 mov      dword ptr [rax], ecx
0000000142cd89c2  488d8080010000       lea      rax, [rax + 0x180]
0000000142cd89c9  ffc1                 inc      ecx
0000000142cd89cb  4883ea01             sub      rdx, 1
0000000142cd89cf  75ef                 jne      0x142cd89c0
0000000142cd89d1  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cd89d5  4b8d0440             lea      rax, [r8 + r8*2]
0000000142cd89d9  48c1e007             shl      rax, 7
0000000142cd89dd  c70428ffffffff       mov      dword ptr [rax + rbp], 0xffffffff
0000000142cd89e4  488b0f               mov      rcx, qword ptr [rdi]
0000000142cd89e7  e81455fdff           call     0x142cadf00
0000000142cd89ec  48892f               mov      qword ptr [rdi], rbp
0000000142cd89ef  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cd89f4  4489770c             mov      dword ptr [rdi + 0xc], r14d
0000000142cd89f8  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cd89fd  eb04                 jmp      0x142cd8a03
0000000142cd89ff  488d5914             lea      rbx, [rcx + 0x14]
0000000142cd8a03  4c634f14             movsxd   r9, dword ptr [rdi + 0x14]
0000000142cd8a07  418bc1               mov      eax, r9d
0000000142cd8a0a  418d5101             lea      edx, [r9 + 1]
0000000142cd8a0e  4f8d0449             lea      r8, [r9 + r9*2]
0000000142cd8a12  49c1e007             shl      r8, 7
0000000142cd8a16  4c0307               add      r8, qword ptr [rdi]
0000000142cd8a19  418b08               mov      ecx, dword ptr [r8]
0000000142cd8a1c  890b                 mov      dword ptr [rbx], ecx
0000000142cd8a1e  458908               mov      dword ptr [r8], r9d
0000000142cd8a21  ff4708               inc      dword ptr [rdi + 8]
0000000142cd8a24  395710               cmp      dword ptr [rdi + 0x10], edx
0000000142cd8a27  0f4f5710             cmovg    edx, dword ptr [rdi + 0x10]
0000000142cd8a2b  895710               mov      dword ptr [rdi + 0x10], edx
0000000142cd8a2e  4883c430             add      rsp, 0x30
0000000142cd8a32  5f                   pop      rdi
0000000142cd8a33  5e                   pop      rsi
0000000142cd8a34  5b                   pop      rbx
0000000142cd8a35  c3                   ret      
