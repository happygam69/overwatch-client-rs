; 0x142cd8680..0x142cd87b3 linear .pdata disassembly
0000000142cd8680  4053                 push     rbx
0000000142cd8682  56                   push     rsi
0000000142cd8683  57                   push     rdi
0000000142cd8684  4883ec30             sub      rsp, 0x30
0000000142cd8688  837914ff             cmp      dword ptr [rcx + 0x14], -1
0000000142cd868c  488bf9               mov      rdi, rcx
0000000142cd868f  0f85e7000000         jne      0x142cd877c
0000000142cd8695  448b410c             mov      r8d, dword ptr [rcx + 0xc]
0000000142cd8699  418bc0               mov      eax, r8d
0000000142cd869c  99                   cdq      
0000000142cd869d  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142cd86a2  2bc2                 sub      eax, edx
0000000142cd86a4  4c89742460           mov      qword ptr [rsp + 0x60], r14
0000000142cd86a9  d1f8                 sar      eax, 1
0000000142cd86ab  ba10000000           mov      edx, 0x10
0000000142cd86b0  468d3400             lea      r14d, [rax + r8]
0000000142cd86b4  b802000000           mov      eax, 2
0000000142cd86b9  443bf0               cmp      r14d, eax
0000000142cd86bc  4c8d053d232a00       lea      r8, [rip + 0x2a233d]
0000000142cd86c3  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd86c8  440f4cf0             cmovl    r14d, eax
0000000142cd86cc  4533c9               xor      r9d, r9d
0000000142cd86cf  438d0c76             lea      ecx, [r14 + r14*2]
0000000142cd86d3  c1e105               shl      ecx, 5
0000000142cd86d6  e80558fdff           call     0x142cadee0
0000000142cd86db  4963de               movsxd   rbx, r14d
0000000142cd86de  33d2                 xor      edx, edx
0000000142cd86e0  488bc8               mov      rcx, rax
0000000142cd86e3  488be8               mov      rbp, rax
0000000142cd86e6  4c8d045b             lea      r8, [rbx + rbx*2]
0000000142cd86ea  49c1e005             shl      r8, 5
0000000142cd86ee  e85d622200           call     0x142efe950
0000000142cd86f3  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cd86f7  488b17               mov      rdx, qword ptr [rdi]
0000000142cd86fa  4c8d0449             lea      r8, [rcx + rcx*2]
0000000142cd86fe  488bcd               mov      rcx, rbp
0000000142cd8701  49c1e005             shl      r8, 5
0000000142cd8705  e8a65b2200           call     0x142efe2b0
0000000142cd870a  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cd870e  4c8d43ff             lea      r8, [rbx - 1]
0000000142cd8712  894f14               mov      dword ptr [rdi + 0x14], ecx
0000000142cd8715  4c8bc9               mov      r9, rcx
0000000142cd8718  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cd871c  493bc8               cmp      rcx, r8
0000000142cd871f  7d31                 jge      0x142cd8752
0000000142cd8721  4b8d0449             lea      rax, [r9 + r9*2]
0000000142cd8725  ffc1                 inc      ecx
0000000142cd8727  48c1e005             shl      rax, 5
0000000142cd872b  498bd0               mov      rdx, r8
0000000142cd872e  4803c5               add      rax, rbp
0000000142cd8731  492bd1               sub      rdx, r9
0000000142cd8734  0f1f4000             nop      dword ptr [rax]
0000000142cd8738  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd8740  8908                 mov      dword ptr [rax], ecx
0000000142cd8742  488d4060             lea      rax, [rax + 0x60]
0000000142cd8746  ffc1                 inc      ecx
0000000142cd8748  4883ea01             sub      rdx, 1
0000000142cd874c  75f2                 jne      0x142cd8740
0000000142cd874e  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cd8752  4b8d0440             lea      rax, [r8 + r8*2]
0000000142cd8756  48c1e005             shl      rax, 5
0000000142cd875a  c70428ffffffff       mov      dword ptr [rax + rbp], 0xffffffff
0000000142cd8761  488b0f               mov      rcx, qword ptr [rdi]
0000000142cd8764  e89757fdff           call     0x142cadf00
0000000142cd8769  48892f               mov      qword ptr [rdi], rbp
0000000142cd876c  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cd8771  4489770c             mov      dword ptr [rdi + 0xc], r14d
0000000142cd8775  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cd877a  eb04                 jmp      0x142cd8780
0000000142cd877c  488d5914             lea      rbx, [rcx + 0x14]
0000000142cd8780  4c634f14             movsxd   r9, dword ptr [rdi + 0x14]
0000000142cd8784  418bc1               mov      eax, r9d
0000000142cd8787  418d5101             lea      edx, [r9 + 1]
0000000142cd878b  4f8d0449             lea      r8, [r9 + r9*2]
0000000142cd878f  49c1e005             shl      r8, 5
0000000142cd8793  4c0307               add      r8, qword ptr [rdi]
0000000142cd8796  418b08               mov      ecx, dword ptr [r8]
0000000142cd8799  890b                 mov      dword ptr [rbx], ecx
0000000142cd879b  458908               mov      dword ptr [r8], r9d
0000000142cd879e  ff4708               inc      dword ptr [rdi + 8]
0000000142cd87a1  395710               cmp      dword ptr [rdi + 0x10], edx
0000000142cd87a4  0f4f5710             cmovg    edx, dword ptr [rdi + 0x10]
0000000142cd87a8  895710               mov      dword ptr [rdi + 0x10], edx
0000000142cd87ab  4883c430             add      rsp, 0x30
0000000142cd87af  5f                   pop      rdi
0000000142cd87b0  5e                   pop      rsi
0000000142cd87b1  5b                   pop      rbx
0000000142cd87b2  c3                   ret      
