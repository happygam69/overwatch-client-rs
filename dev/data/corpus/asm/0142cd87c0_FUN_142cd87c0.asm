; 0x142cd87c0..0x142cd88f6 linear .pdata disassembly
0000000142cd87c0  4053                 push     rbx
0000000142cd87c2  56                   push     rsi
0000000142cd87c3  57                   push     rdi
0000000142cd87c4  4883ec30             sub      rsp, 0x30
0000000142cd87c8  837914ff             cmp      dword ptr [rcx + 0x14], -1
0000000142cd87cc  488bf9               mov      rdi, rcx
0000000142cd87cf  0f85ea000000         jne      0x142cd88bf
0000000142cd87d5  448b410c             mov      r8d, dword ptr [rcx + 0xc]
0000000142cd87d9  418bc0               mov      eax, r8d
0000000142cd87dc  99                   cdq      
0000000142cd87dd  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142cd87e2  2bc2                 sub      eax, edx
0000000142cd87e4  4c89742460           mov      qword ptr [rsp + 0x60], r14
0000000142cd87e9  d1f8                 sar      eax, 1
0000000142cd87eb  ba10000000           mov      edx, 0x10
0000000142cd87f0  468d3400             lea      r14d, [rax + r8]
0000000142cd87f4  b802000000           mov      eax, 2
0000000142cd87f9  443bf0               cmp      r14d, eax
0000000142cd87fc  4c8d05fd212a00       lea      r8, [rip + 0x2a21fd]
0000000142cd8803  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd8808  440f4cf0             cmovl    r14d, eax
0000000142cd880c  4533c9               xor      r9d, r9d
0000000142cd880f  438d0cf6             lea      ecx, [r14 + r14*8]
0000000142cd8813  c1e105               shl      ecx, 5
0000000142cd8816  e8c556fdff           call     0x142cadee0
0000000142cd881b  4963de               movsxd   rbx, r14d
0000000142cd881e  33d2                 xor      edx, edx
0000000142cd8820  488bc8               mov      rcx, rax
0000000142cd8823  488be8               mov      rbp, rax
0000000142cd8826  4c8d04db             lea      r8, [rbx + rbx*8]
0000000142cd882a  49c1e005             shl      r8, 5
0000000142cd882e  e81d612200           call     0x142efe950
0000000142cd8833  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cd8837  488b17               mov      rdx, qword ptr [rdi]
0000000142cd883a  4c8d04c9             lea      r8, [rcx + rcx*8]
0000000142cd883e  488bcd               mov      rcx, rbp
0000000142cd8841  49c1e005             shl      r8, 5
0000000142cd8845  e8665a2200           call     0x142efe2b0
0000000142cd884a  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cd884e  4c8d43ff             lea      r8, [rbx - 1]
0000000142cd8852  894f14               mov      dword ptr [rdi + 0x14], ecx
0000000142cd8855  4c8bc9               mov      r9, rcx
0000000142cd8858  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cd885c  493bc8               cmp      rcx, r8
0000000142cd885f  7d34                 jge      0x142cd8895
0000000142cd8861  4b8d04c9             lea      rax, [r9 + r9*8]
0000000142cd8865  ffc1                 inc      ecx
0000000142cd8867  48c1e005             shl      rax, 5
0000000142cd886b  498bd0               mov      rdx, r8
0000000142cd886e  4803c5               add      rax, rbp
0000000142cd8871  492bd1               sub      rdx, r9
0000000142cd8874  0f1f4000             nop      dword ptr [rax]
0000000142cd8878  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd8880  8908                 mov      dword ptr [rax], ecx
0000000142cd8882  488d8020010000       lea      rax, [rax + 0x120]
0000000142cd8889  ffc1                 inc      ecx
0000000142cd888b  4883ea01             sub      rdx, 1
0000000142cd888f  75ef                 jne      0x142cd8880
0000000142cd8891  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cd8895  4b8d04c0             lea      rax, [r8 + r8*8]
0000000142cd8899  48c1e005             shl      rax, 5
0000000142cd889d  c70428ffffffff       mov      dword ptr [rax + rbp], 0xffffffff
0000000142cd88a4  488b0f               mov      rcx, qword ptr [rdi]
0000000142cd88a7  e85456fdff           call     0x142cadf00
0000000142cd88ac  48892f               mov      qword ptr [rdi], rbp
0000000142cd88af  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cd88b4  4489770c             mov      dword ptr [rdi + 0xc], r14d
0000000142cd88b8  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cd88bd  eb04                 jmp      0x142cd88c3
0000000142cd88bf  488d5914             lea      rbx, [rcx + 0x14]
0000000142cd88c3  4c634f14             movsxd   r9, dword ptr [rdi + 0x14]
0000000142cd88c7  418bc1               mov      eax, r9d
0000000142cd88ca  418d5101             lea      edx, [r9 + 1]
0000000142cd88ce  4f8d04c9             lea      r8, [r9 + r9*8]
0000000142cd88d2  49c1e005             shl      r8, 5
0000000142cd88d6  4c0307               add      r8, qword ptr [rdi]
0000000142cd88d9  418b08               mov      ecx, dword ptr [r8]
0000000142cd88dc  890b                 mov      dword ptr [rbx], ecx
0000000142cd88de  458908               mov      dword ptr [r8], r9d
0000000142cd88e1  ff4708               inc      dword ptr [rdi + 8]
0000000142cd88e4  395710               cmp      dword ptr [rdi + 0x10], edx
0000000142cd88e7  0f4f5710             cmovg    edx, dword ptr [rdi + 0x10]
0000000142cd88eb  895710               mov      dword ptr [rdi + 0x10], edx
0000000142cd88ee  4883c430             add      rsp, 0x30
0000000142cd88f2  5f                   pop      rdi
0000000142cd88f3  5e                   pop      rsi
0000000142cd88f4  5b                   pop      rbx
0000000142cd88f5  c3                   ret      
