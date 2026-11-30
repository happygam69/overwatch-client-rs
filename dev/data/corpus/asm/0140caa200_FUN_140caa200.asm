; 0x140caa200..0x140caa3f7 linear .pdata disassembly
0000000140caa200  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000140caa205  53                   push     rbx
0000000140caa206  55                   push     rbp
0000000140caa207  56                   push     rsi
0000000140caa208  57                   push     rdi
0000000140caa209  4155                 push     r13
0000000140caa20b  4156                 push     r14
0000000140caa20d  4157                 push     r15
0000000140caa20f  4883ec30             sub      rsp, 0x30
0000000140caa213  4c8bf1               mov      r14, rcx
0000000140caa216  8d4aff               lea      ecx, [rdx - 1]
0000000140caa219  8bf2                 mov      esi, edx
0000000140caa21b  85d2                 test     edx, edx
0000000140caa21d  7404                 je       0x140caa223
0000000140caa21f  85ca                 test     edx, ecx
0000000140caa221  7424                 je       0x140caa247
0000000140caa223  8bc1                 mov      eax, ecx
0000000140caa225  d1e8                 shr      eax, 1
0000000140caa227  0bc1                 or       eax, ecx
0000000140caa229  8bc8                 mov      ecx, eax
0000000140caa22b  c1e902               shr      ecx, 2
0000000140caa22e  0bc8                 or       ecx, eax
0000000140caa230  8bc1                 mov      eax, ecx
0000000140caa232  c1e804               shr      eax, 4
0000000140caa235  0bc1                 or       eax, ecx
0000000140caa237  8bc8                 mov      ecx, eax
0000000140caa239  c1e908               shr      ecx, 8
0000000140caa23c  0bc8                 or       ecx, eax
0000000140caa23e  8bf1                 mov      esi, ecx
0000000140caa240  c1ee10               shr      esi, 0x10
0000000140caa243  0bf1                 or       esi, ecx
0000000140caa245  ffc6                 inc      esi
0000000140caa247  8bc6                 mov      eax, esi
0000000140caa249  8d3cb507000000       lea      edi, [rsi*4 + 7]
0000000140caa250  03c0                 add      eax, eax
0000000140caa252  488d0dbf7ad502       lea      rcx, [rip + 0x2d57abf]
0000000140caa259  83e7f8               and      edi, 0xfffffff8
0000000140caa25c  41b801000000         mov      r8d, 1
0000000140caa262  8d1cc7               lea      ebx, [rdi + rax*8]
0000000140caa265  8d14c3               lea      edx, [rbx + rax*8]
0000000140caa268  e82392f700           call     0x141c23490
0000000140caa26d  4c63ff               movsxd   r15, edi
0000000140caa270  4c8be8               mov      r13, rax
0000000140caa273  4c03f8               add      r15, rax
0000000140caa276  4863eb               movsxd   rbp, ebx
0000000140caa279  4803e8               add      rbp, rax
0000000140caa27c  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140caa281  4c897c2428           mov      qword ptr [rsp + 0x28], r15
0000000140caa286  4889ac2480000000     mov      qword ptr [rsp + 0x80], rbp
0000000140caa28e  85f6                 test     esi, esi
0000000140caa290  7e14                 jle      0x140caa2a6
0000000140caa292  4c63c6               movsxd   r8, esi
0000000140caa295  baffffffff           mov      edx, 0xffffffff
0000000140caa29a  49c1e002             shl      r8, 2
0000000140caa29e  488bc8               mov      rcx, rax
0000000140caa2a1  e8aa462502           call     0x142efe950
0000000140caa2a6  49634618             movsxd   rax, dword ptr [r14 + 0x18]
0000000140caa2aa  498d4e18             lea      rcx, [r14 + 0x18]
0000000140caa2ae  33db                 xor      ebx, ebx
0000000140caa2b0  488bf9               mov      rdi, rcx
0000000140caa2b3  85c0                 test     eax, eax
0000000140caa2b5  0f8eb6000000         jle      0x140caa371
0000000140caa2bb  498b5608             mov      rdx, qword ptr [r14 + 8]
0000000140caa2bf  4c8bc0               mov      r8, rax
0000000140caa2c2  49c1e004             shl      r8, 4
0000000140caa2c6  498bcf               mov      rcx, r15
0000000140caa2c9  4c89642478           mov      qword ptr [rsp + 0x78], r12
0000000140caa2ce  e8dd3f2502           call     0x142efe2b0
0000000140caa2d3  4d637e1c             movsxd   r15, dword ptr [r14 + 0x1c]
0000000140caa2d7  498d7e18             lea      rdi, [r14 + 0x18]
0000000140caa2db  498b4610             mov      rax, qword ptr [r14 + 0x10]
0000000140caa2df  8beb                 mov      ebp, ebx
0000000140caa2e1  4d8b6608             mov      r12, qword ptr [r14 + 8]
0000000140caa2e5  4d85ff               test     r15, r15
0000000140caa2e8  7e5a                 jle      0x140caa344
0000000140caa2ea  4c8bac2480000000     mov      r13, qword ptr [rsp + 0x80]
0000000140caa2f2  4c8bf0               mov      r14, rax
0000000140caa2f5  4d2be5               sub      r12, r13
0000000140caa2f8  498d7d0c             lea      rdi, [r13 + 0xc]
0000000140caa2fc  0f1f4000             nop      dword ptr [rax]
0000000140caa300  41837c3cf4ff         cmp      dword ptr [r12 + rdi - 0xc], -1
0000000140caa306  7422                 je       0x140caa32a
0000000140caa308  4863c5               movsxd   rax, ebp
0000000140caa30b  4803c0               add      rax, rax
0000000140caa30e  48895ff4             mov      qword ptr [rdi - 0xc], rbx
0000000140caa312  48895ffc             mov      qword ptr [rdi - 4], rbx
0000000140caa316  488d0cc500000000     lea      rcx, [rax*8]
0000000140caa31e  4903cd               add      rcx, r13
0000000140caa321  498d14c6             lea      rdx, [r14 + rax*8]
0000000140caa325  e8a64babff           call     0x14075eed0
0000000140caa32a  ffc5                 inc      ebp
0000000140caa32c  4883c710             add      rdi, 0x10
0000000140caa330  4983ef01             sub      r15, 1
0000000140caa334  75ca                 jne      0x140caa300
0000000140caa336  4c8b742470           mov      r14, qword ptr [rsp + 0x70]
0000000140caa33b  4c8b6c2420           mov      r13, qword ptr [rsp + 0x20]
0000000140caa340  498d7e18             lea      rdi, [r14 + 0x18]
0000000140caa344  498bce               mov      rcx, r14
0000000140caa347  e83493ffff           call     0x140ca3680
0000000140caa34c  498b16               mov      rdx, qword ptr [r14]
0000000140caa34f  488d0dc279d502       lea      rcx, [rip + 0x2d579c2]
0000000140caa356  e835de8cff           call     0x140578190
0000000140caa35b  488bac2480000000     mov      rbp, qword ptr [rsp + 0x80]
0000000140caa363  498d4e18             lea      rcx, [r14 + 0x18]
0000000140caa367  4c8b7c2428           mov      r15, qword ptr [rsp + 0x28]
0000000140caa36c  4c8b642478           mov      r12, qword ptr [rsp + 0x78]
0000000140caa371  486311               movsxd   rdx, dword ptr [rcx]
0000000140caa374  4863ce               movsxd   rcx, esi
0000000140caa377  483bd1               cmp      rdx, rcx
0000000140caa37a  7d28                 jge      0x140caa3a4
0000000140caa37c  488bc2               mov      rax, rdx
0000000140caa37f  48c1e004             shl      rax, 4
0000000140caa383  4903c7               add      rax, r15
0000000140caa386  482bca               sub      rcx, rdx
0000000140caa389  0f1f8000000000       nop      dword ptr [rax]
0000000140caa390  c700ffffffff         mov      dword ptr [rax], 0xffffffff
0000000140caa396  488d4010             lea      rax, [rax + 0x10]
0000000140caa39a  4883e901             sub      rcx, 1
0000000140caa39e  75f0                 jne      0x140caa390
0000000140caa3a0  498d7e18             lea      rdi, [r14 + 0x18]
0000000140caa3a4  391f                 cmp      dword ptr [rdi], ebx
0000000140caa3a6  7e33                 jle      0x140caa3db
0000000140caa3a8  498bd7               mov      rdx, r15
0000000140caa3ab  0f1f440000           nop      dword ptr [rax + rax]
0000000140caa3b0  486302               movsxd   rax, dword ptr [rdx]
0000000140caa3b3  85c0                 test     eax, eax
0000000140caa3b5  7816                 js       0x140caa3cd
0000000140caa3b7  4863ce               movsxd   rcx, esi
0000000140caa3ba  48ffc9               dec      rcx
0000000140caa3bd  4823c8               and      rcx, rax
0000000140caa3c0  418b448d00           mov      eax, dword ptr [r13 + rcx*4]
0000000140caa3c5  894204               mov      dword ptr [rdx + 4], eax
0000000140caa3c8  41895c8d00           mov      dword ptr [r13 + rcx*4], ebx
0000000140caa3cd  ffc3                 inc      ebx
0000000140caa3cf  4883c210             add      rdx, 0x10
0000000140caa3d3  3b1f                 cmp      ebx, dword ptr [rdi]
0000000140caa3d5  7cd9                 jl       0x140caa3b0
0000000140caa3d7  498d7e18             lea      rdi, [r14 + 0x18]
0000000140caa3db  4d892e               mov      qword ptr [r14], r13
0000000140caa3de  4d897e08             mov      qword ptr [r14 + 8], r15
0000000140caa3e2  49896e10             mov      qword ptr [r14 + 0x10], rbp
0000000140caa3e6  8937                 mov      dword ptr [rdi], esi
0000000140caa3e8  4883c430             add      rsp, 0x30
0000000140caa3ec  415f                 pop      r15
0000000140caa3ee  415e                 pop      r14
0000000140caa3f0  415d                 pop      r13
0000000140caa3f2  5f                   pop      rdi
0000000140caa3f3  5e                   pop      rsi
0000000140caa3f4  5d                   pop      rbp
0000000140caa3f5  5b                   pop      rbx
0000000140caa3f6  c3                   ret      
