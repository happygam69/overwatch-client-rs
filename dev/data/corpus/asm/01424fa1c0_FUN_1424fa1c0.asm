; 0x1424fa1c0..0x1424fa440 linear .pdata disassembly
00000001424fa1c0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424fa1c5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001424fa1ca  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424fa1cf  4c89442418           mov      qword ptr [rsp + 0x18], r8
00000001424fa1d4  57                   push     rdi
00000001424fa1d5  4154                 push     r12
00000001424fa1d7  4155                 push     r13
00000001424fa1d9  4156                 push     r14
00000001424fa1db  4157                 push     r15
00000001424fa1dd  4883ec40             sub      rsp, 0x40
00000001424fa1e1  4c8be9               mov      r13, rcx
00000001424fa1e4  458be1               mov      r12d, r9d
00000001424fa1e7  4883c138             add      rcx, 0x38
00000001424fa1eb  498be8               mov      rbp, r8
00000001424fa1ee  4c8bf2               mov      r14, rdx
00000001424fa1f1  e82aaa1900           call     0x142694c20
00000001424fa1f6  4d8dbd18010000       lea      r15, [r13 + 0x118]
00000001424fa1fd  498d8f98000000       lea      rcx, [r15 + 0x98]
00000001424fa204  e817aa1900           call     0x142694c20
00000001424fa209  498bcf               mov      rcx, r15
00000001424fa20c  e8dfa41900           call     0x1426946f0
00000001424fa211  498d8f98000000       lea      rcx, [r15 + 0x98]
00000001424fa218  488bf8               mov      rdi, rax
00000001424fa21b  e830aa1900           call     0x142694c50
00000001424fa220  4c8b842490000000     mov      r8, qword ptr [rsp + 0x90]
00000001424fa228  33c0                 xor      eax, eax
00000001424fa22a  488907               mov      qword ptr [rdi], rax
00000001424fa22d  4c8bcd               mov      r9, rbp
00000001424fa230  48894708             mov      qword ptr [rdi + 8], rax
00000001424fa234  48894710             mov      qword ptr [rdi + 0x10], rax
00000001424fa238  48894738             mov      qword ptr [rdi + 0x38], rax
00000001424fa23c  48894720             mov      qword ptr [rdi + 0x20], rax
00000001424fa240  48894728             mov      qword ptr [rdi + 0x28], rax
00000001424fa244  48894730             mov      qword ptr [rdi + 0x30], rax
00000001424fa248  488d0581f7ffff       lea      rax, [rip - 0x87f]
00000001424fa24f  4c896f18             mov      qword ptr [rdi + 0x18], r13
00000001424fa253  498b16               mov      rdx, qword ptr [r14]
00000001424fa256  498b4d18             mov      rcx, qword ptr [r13 + 0x18]
00000001424fa25a  4883c238             add      rdx, 0x38
00000001424fa25e  48897c2430           mov      qword ptr [rsp + 0x30], rdi
00000001424fa263  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001424fa268  4489642420           mov      dword ptr [rsp + 0x20], r12d
00000001424fa26d  e8ae8b0200           call     0x142522e20
00000001424fa272  bdffffffff           mov      ebp, 0xffffffff
00000001424fa277  4885c0               test     rax, rax
00000001424fa27a  756b                 jne      0x1424fa2e7
00000001424fa27c  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
00000001424fa280  4885c9               test     rcx, rcx
00000001424fa283  7413                 je       0x1424fa298
00000001424fa285  8bc5                 mov      eax, ebp
00000001424fa287  f00fc14108           lock xadd dword ptr [rcx + 8], eax
00000001424fa28c  83f801               cmp      eax, 1
00000001424fa28f  7507                 jne      0x1424fa298
00000001424fa291  90                   nop      
00000001424fa292  488b01               mov      rax, qword ptr [rcx]
00000001424fa295  ff5008               call     qword ptr [rax + 8]
00000001424fa298  498d8f98000000       lea      rcx, [r15 + 0x98]
00000001424fa29f  e87ca91900           call     0x142694c20
00000001424fa2a4  488bd7               mov      rdx, rdi
00000001424fa2a7  498bcf               mov      rcx, r15
00000001424fa2aa  e8b1a51900           call     0x142694860
00000001424fa2af  498d8f98000000       lea      rcx, [r15 + 0x98]
00000001424fa2b6  e895a91900           call     0x142694c50
00000001424fa2bb  498d4d38             lea      rcx, [r13 + 0x38]
00000001424fa2bf  e88ca91900           call     0x142694c50
00000001424fa2c4  498b0e               mov      rcx, qword ptr [r14]
00000001424fa2c7  4885c9               test     rcx, rcx
00000001424fa2ca  7411                 je       0x1424fa2dd
00000001424fa2cc  f00fc16908           lock xadd dword ptr [rcx + 8], ebp
00000001424fa2d1  83fd01               cmp      ebp, 1
00000001424fa2d4  7507                 jne      0x1424fa2dd
00000001424fa2d6  90                   nop      
00000001424fa2d7  488b01               mov      rax, qword ptr [rcx]
00000001424fa2da  ff5008               call     qword ptr [rax + 8]
00000001424fa2dd  b808000000           mov      eax, 8
00000001424fa2e2  e92f010000           jmp      0x1424fa416
00000001424fa2e7  488b8c2498000000     mov      rcx, qword ptr [rsp + 0x98]
00000001424fa2ef  488b11               mov      rdx, qword ptr [rcx]
00000001424fa2f2  48894708             mov      qword ptr [rdi + 8], rax
00000001424fa2f6  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
00000001424fa2fe  488917               mov      qword ptr [rdi], rdx
00000001424fa301  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
00000001424fa305  48894720             mov      qword ptr [rdi + 0x20], rax
00000001424fa309  488b8424a8000000     mov      rax, qword ptr [rsp + 0xa8]
00000001424fa311  48894728             mov      qword ptr [rdi + 0x28], rax
00000001424fa315  498b06               mov      rax, qword ptr [r14]
00000001424fa318  48894710             mov      qword ptr [rdi + 0x10], rax
00000001424fa31c  49c70600000000       mov      qword ptr [r14], 0
00000001424fa323  4885c9               test     rcx, rcx
00000001424fa326  7413                 je       0x1424fa33b
00000001424fa328  8bc5                 mov      eax, ebp
00000001424fa32a  f00fc14108           lock xadd dword ptr [rcx + 8], eax
00000001424fa32f  83f801               cmp      eax, 1
00000001424fa332  7507                 jne      0x1424fa33b
00000001424fa334  90                   nop      
00000001424fa335  488b01               mov      rax, qword ptr [rcx]
00000001424fa338  ff5008               call     qword ptr [rax + 8]
00000001424fa33b  488b842480000000     mov      rax, qword ptr [rsp + 0x80]
00000001424fa343  48b9cd8c55edd7af51ff movabs   rcx, 0xff51afd7ed558ccd
00000001424fa34d  4c8b07               mov      r8, qword ptr [rdi]
00000001424fa350  48894730             mov      qword ptr [rdi + 0x30], rax
00000001424fa354  498bc0               mov      rax, r8
00000001424fa357  48c1e821             shr      rax, 0x21
00000001424fa35b  4933c0               xor      rax, r8
00000001424fa35e  44896738             mov      dword ptr [rdi + 0x38], r12d
00000001424fa362  480fafc1             imul     rax, rcx
00000001424fa366  488bc8               mov      rcx, rax
00000001424fa369  48c1e921             shr      rcx, 0x21
00000001424fa36d  4833c8               xor      rcx, rax
00000001424fa370  48b853ec851afeb9cec4 movabs   rax, 0xc4ceb9fe1a85ec53
00000001424fa37a  480fafc8             imul     rcx, rax
00000001424fa37e  418b4568             mov      eax, dword ptr [r13 + 0x68]
00000001424fa382  4c8bc9               mov      r9, rcx
00000001424fa385  ffc8                 dec      eax
00000001424fa387  49c1e921             shr      r9, 0x21
00000001424fa38b  4433c9               xor      r9d, ecx
00000001424fa38e  498b4d48             mov      rcx, qword ptr [r13 + 0x48]
00000001424fa392  4423c8               and      r9d, eax
00000001424fa395  4885c9               test     rcx, rcx
00000001424fa398  742d                 je       0x1424fa3c7
00000001424fa39a  428b0c89             mov      ecx, dword ptr [rcx + r9*4]
00000001424fa39e  83f9ff               cmp      ecx, -1
00000001424fa3a1  7424                 je       0x1424fa3c7
00000001424fa3a3  4d8b5550             mov      r10, qword ptr [r13 + 0x50]
00000001424fa3a7  660f1f840000000000   nop      word ptr [rax + rax]
00000001424fa3b0  8bc1                 mov      eax, ecx
00000001424fa3b2  4803c0               add      rax, rax
00000001424fa3b5  4d3904c2             cmp      qword ptr [r10 + rax*8], r8
00000001424fa3b9  747b                 je       0x1424fa436
00000001424fa3bb  498b4558             mov      rax, qword ptr [r13 + 0x58]
00000001424fa3bf  8b0c88               mov      ecx, dword ptr [rax + rcx*4]
00000001424fa3c2  83f9ff               cmp      ecx, -1
00000001424fa3c5  75e9                 jne      0x1424fa3b0
00000001424fa3c7  418bd1               mov      edx, r9d
00000001424fa3ca  498d4d48             lea      rcx, [r13 + 0x48]
00000001424fa3ce  e8cd23f9ff           call     0x14248c7a0
00000001424fa3d3  488b17               mov      rdx, qword ptr [rdi]
00000001424fa3d6  488910               mov      qword ptr [rax], rdx
00000001424fa3d9  48897808             mov      qword ptr [rax + 8], rdi
00000001424fa3dd  418b5568             mov      edx, dword ptr [r13 + 0x68]
00000001424fa3e1  4139556c             cmp      dword ptr [r13 + 0x6c], edx
00000001424fa3e5  760b                 jbe      0x1424fa3f2
00000001424fa3e7  03d2                 add      edx, edx
00000001424fa3e9  498d4d48             lea      rcx, [r13 + 0x48]
00000001424fa3ed  e8ce24f9ff           call     0x14248c8c0
00000001424fa3f2  498d4d38             lea      rcx, [r13 + 0x38]
00000001424fa3f6  e855a81900           call     0x142694c50
00000001424fa3fb  498b0e               mov      rcx, qword ptr [r14]
00000001424fa3fe  4885c9               test     rcx, rcx
00000001424fa401  7411                 je       0x1424fa414
00000001424fa403  f00fc16908           lock xadd dword ptr [rcx + 8], ebp
00000001424fa408  83fd01               cmp      ebp, 1
00000001424fa40b  7507                 jne      0x1424fa414
00000001424fa40d  90                   nop      
00000001424fa40e  488b01               mov      rax, qword ptr [rcx]
00000001424fa411  ff5008               call     qword ptr [rax + 8]
00000001424fa414  33c0                 xor      eax, eax
00000001424fa416  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
00000001424fa41b  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
00000001424fa420  488bb42488000000     mov      rsi, qword ptr [rsp + 0x88]
00000001424fa428  4883c440             add      rsp, 0x40
00000001424fa42c  415f                 pop      r15
00000001424fa42e  415e                 pop      r14
00000001424fa430  415d                 pop      r13
00000001424fa432  415c                 pop      r12
00000001424fa434  5f                   pop      rdi
00000001424fa435  c3                   ret      
00000001424fa436  4803c9               add      rcx, rcx
00000001424fa439  49897cca08           mov      qword ptr [r10 + rcx*8 + 8], rdi
00000001424fa43e  ebb2                 jmp      0x1424fa3f2
