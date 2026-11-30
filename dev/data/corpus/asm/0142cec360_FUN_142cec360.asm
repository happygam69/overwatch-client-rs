; 0x142cec360..0x142cec5aa linear .pdata disassembly
0000000142cec360  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cec365  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000142cec36a  55                   push     rbp
0000000142cec36b  56                   push     rsi
0000000142cec36c  57                   push     rdi
0000000142cec36d  4154                 push     r12
0000000142cec36f  4155                 push     r13
0000000142cec371  4156                 push     r14
0000000142cec373  4157                 push     r15
0000000142cec375  4883ec20             sub      rsp, 0x20
0000000142cec379  498bd8               mov      rbx, r8
0000000142cec37c  498d70f0             lea      rsi, [r8 - 0x10]
0000000142cec380  482bda               sub      rbx, rdx
0000000142cec383  482bf2               sub      rsi, rdx
0000000142cec386  48c1fb05             sar      rbx, 5
0000000142cec38a  4d8bf9               mov      r15, r9
0000000142cec38d  48c1e304             shl      rbx, 4
0000000142cec391  4d8be8               mov      r13, r8
0000000142cec394  4803da               add      rbx, rdx
0000000142cec397  48c1fe04             sar      rsi, 4
0000000142cec39b  4c8be2               mov      r12, rdx
0000000142cec39e  488bca               mov      rcx, rdx
0000000142cec3a1  4883fe28             cmp      rsi, 0x28
0000000142cec3a5  7e60                 jle      0x142cec407
0000000142cec3a7  48ffc6               inc      rsi
0000000142cec3aa  48c1fe03             sar      rsi, 3
0000000142cec3ae  488bfe               mov      rdi, rsi
0000000142cec3b1  48c1e604             shl      rsi, 4
0000000142cec3b5  48c1e705             shl      rdi, 5
0000000142cec3b9  488d0416             lea      rax, [rsi + rdx]
0000000142cec3bd  4c8d0417             lea      r8, [rdi + rdx]
0000000142cec3c1  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cec3c6  488bd0               mov      rdx, rax
0000000142cec3c9  e812ffffff           call     0x142cec2e0
0000000142cec3ce  488bcb               mov      rcx, rbx
0000000142cec3d1  4c8d041e             lea      r8, [rsi + rbx]
0000000142cec3d5  482bce               sub      rcx, rsi
0000000142cec3d8  4d8bcf               mov      r9, r15
0000000142cec3db  488bd3               mov      rdx, rbx
0000000142cec3de  e8fdfeffff           call     0x142cec2e0
0000000142cec3e3  4d8d75f0             lea      r14, [r13 - 0x10]
0000000142cec3e7  4d8bcf               mov      r9, r15
0000000142cec3ea  4c2bf6               sub      r14, rsi
0000000142cec3ed  498d4df0             lea      rcx, [r13 - 0x10]
0000000142cec3f1  498bd6               mov      rdx, r14
0000000142cec3f4  4d8d45f0             lea      r8, [r13 - 0x10]
0000000142cec3f8  482bcf               sub      rcx, rdi
0000000142cec3fb  e8e0feffff           call     0x142cec2e0
0000000142cec400  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
0000000142cec405  eb04                 jmp      0x142cec40b
0000000142cec407  4d8d70f0             lea      r14, [r8 - 0x10]
0000000142cec40b  4d8bcf               mov      r9, r15
0000000142cec40e  4d8bc6               mov      r8, r14
0000000142cec411  488bd3               mov      rdx, rbx
0000000142cec414  e8c7feffff           call     0x142cec2e0
0000000142cec419  488d7310             lea      rsi, [rbx + 0x10]
0000000142cec41d  4c3be3               cmp      r12, rbx
0000000142cec420  732b                 jae      0x142cec44d
0000000142cec422  488d7bf0             lea      rdi, [rbx - 0x10]
0000000142cec426  488bd3               mov      rdx, rbx
0000000142cec429  488bcf               mov      rcx, rdi
0000000142cec42c  41ffd7               call     r15
0000000142cec42f  84c0                 test     al, al
0000000142cec431  751a                 jne      0x142cec44d
0000000142cec433  488bd7               mov      rdx, rdi
0000000142cec436  488bcb               mov      rcx, rbx
0000000142cec439  41ffd7               call     r15
0000000142cec43c  84c0                 test     al, al
0000000142cec43e  750d                 jne      0x142cec44d
0000000142cec440  4883eb10             sub      rbx, 0x10
0000000142cec444  4883ef10             sub      rdi, 0x10
0000000142cec448  4c3be3               cmp      r12, rbx
0000000142cec44b  72d9                 jb       0x142cec426
0000000142cec44d  493bf5               cmp      rsi, r13
0000000142cec450  7323                 jae      0x142cec475
0000000142cec452  488bd3               mov      rdx, rbx
0000000142cec455  488bce               mov      rcx, rsi
0000000142cec458  41ffd7               call     r15
0000000142cec45b  84c0                 test     al, al
0000000142cec45d  7516                 jne      0x142cec475
0000000142cec45f  488bd6               mov      rdx, rsi
0000000142cec462  488bcb               mov      rcx, rbx
0000000142cec465  41ffd7               call     r15
0000000142cec468  84c0                 test     al, al
0000000142cec46a  7509                 jne      0x142cec475
0000000142cec46c  4883c610             add      rsi, 0x10
0000000142cec470  493bf5               cmp      rsi, r13
0000000142cec473  72dd                 jb       0x142cec452
0000000142cec475  488bfe               mov      rdi, rsi
0000000142cec478  4c8bf3               mov      r14, rbx
0000000142cec47b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cec480  493bfd               cmp      rdi, r13
0000000142cec483  7338                 jae      0x142cec4bd
0000000142cec485  488bd7               mov      rdx, rdi
0000000142cec488  488bcb               mov      rcx, rbx
0000000142cec48b  41ffd7               call     r15
0000000142cec48e  84c0                 test     al, al
0000000142cec490  7522                 jne      0x142cec4b4
0000000142cec492  488bd3               mov      rdx, rbx
0000000142cec495  488bcf               mov      rcx, rdi
0000000142cec498  41ffd7               call     r15
0000000142cec49b  84c0                 test     al, al
0000000142cec49d  751e                 jne      0x142cec4bd
0000000142cec49f  483bf7               cmp      rsi, rdi
0000000142cec4a2  740c                 je       0x142cec4b0
0000000142cec4a4  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cec4a7  0f100e               movups   xmm1, xmmword ptr [rsi]
0000000142cec4aa  0f1106               movups   xmmword ptr [rsi], xmm0
0000000142cec4ad  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142cec4b0  4883c610             add      rsi, 0x10
0000000142cec4b4  4883c710             add      rdi, 0x10
0000000142cec4b8  493bfd               cmp      rdi, r13
0000000142cec4bb  72c8                 jb       0x142cec485
0000000142cec4bd  4d3bf4               cmp      r14, r12
0000000142cec4c0  7645                 jbe      0x142cec507
0000000142cec4c2  498d6ef0             lea      rbp, [r14 - 0x10]
0000000142cec4c6  488bd3               mov      rdx, rbx
0000000142cec4c9  488bcd               mov      rcx, rbp
0000000142cec4cc  41ffd7               call     r15
0000000142cec4cf  84c0                 test     al, al
0000000142cec4d1  7524                 jne      0x142cec4f7
0000000142cec4d3  488bd5               mov      rdx, rbp
0000000142cec4d6  488bcb               mov      rcx, rbx
0000000142cec4d9  41ffd7               call     r15
0000000142cec4dc  84c0                 test     al, al
0000000142cec4de  7524                 jne      0x142cec504
0000000142cec4e0  4883eb10             sub      rbx, 0x10
0000000142cec4e4  483bdd               cmp      rbx, rbp
0000000142cec4e7  740e                 je       0x142cec4f7
0000000142cec4e9  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000142cec4ed  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000142cec4f0  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cec4f3  0f114d00             movups   xmmword ptr [rbp], xmm1
0000000142cec4f7  4983ee10             sub      r14, 0x10
0000000142cec4fb  4883ed10             sub      rbp, 0x10
0000000142cec4ff  4d3be6               cmp      r12, r14
0000000142cec502  72c2                 jb       0x142cec4c6
0000000142cec504  4d3bf4               cmp      r14, r12
0000000142cec507  7533                 jne      0x142cec53c
0000000142cec509  493bfd               cmp      rdi, r13
0000000142cec50c  747b                 je       0x142cec589
0000000142cec50e  483bf7               cmp      rsi, rdi
0000000142cec511  740c                 je       0x142cec51f
0000000142cec513  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cec516  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000142cec519  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cec51c  0f110e               movups   xmmword ptr [rsi], xmm1
0000000142cec51f  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cec522  4883c610             add      rsi, 0x10
0000000142cec526  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000142cec529  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cec52c  4883c310             add      rbx, 0x10
0000000142cec530  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142cec533  4883c710             add      rdi, 0x10
0000000142cec537  e944ffffff           jmp      0x142cec480
0000000142cec53c  4983c6f0             add      r14, -0x10
0000000142cec540  493bfd               cmp      rdi, r13
0000000142cec543  752d                 jne      0x142cec572
0000000142cec545  4883eb10             sub      rbx, 0x10
0000000142cec549  4c3bf3               cmp      r14, rbx
0000000142cec54c  740e                 je       0x142cec55c
0000000142cec54e  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cec551  410f100e             movups   xmm1, xmmword ptr [r14]
0000000142cec555  410f1106             movups   xmmword ptr [r14], xmm0
0000000142cec559  0f110b               movups   xmmword ptr [rbx], xmm1
0000000142cec55c  0f1046f0             movups   xmm0, xmmword ptr [rsi - 0x10]
0000000142cec560  4883ee10             sub      rsi, 0x10
0000000142cec564  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000142cec567  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cec56a  0f110e               movups   xmmword ptr [rsi], xmm1
0000000142cec56d  e90effffff           jmp      0x142cec480
0000000142cec572  0f100f               movups   xmm1, xmmword ptr [rdi]
0000000142cec575  410f1006             movups   xmm0, xmmword ptr [r14]
0000000142cec579  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cec57c  4883c710             add      rdi, 0x10
0000000142cec580  410f110e             movups   xmmword ptr [r14], xmm1
0000000142cec584  e9f7feffff           jmp      0x142cec480
0000000142cec589  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142cec58e  488918               mov      qword ptr [rax], rbx
0000000142cec591  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cec596  48897008             mov      qword ptr [rax + 8], rsi
0000000142cec59a  4883c420             add      rsp, 0x20
0000000142cec59e  415f                 pop      r15
0000000142cec5a0  415e                 pop      r14
0000000142cec5a2  415d                 pop      r13
0000000142cec5a4  415c                 pop      r12
0000000142cec5a6  5f                   pop      rdi
0000000142cec5a7  5e                   pop      rsi
0000000142cec5a8  5d                   pop      rbp
0000000142cec5a9  c3                   ret      
