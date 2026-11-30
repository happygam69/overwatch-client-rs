; 0x142cf2b00..0x142cf2e39 linear .pdata disassembly
0000000142cf2b00  4c8bdc               mov      r11, rsp
0000000142cf2b03  55                   push     rbp
0000000142cf2b04  57                   push     rdi
0000000142cf2b05  4156                 push     r14
0000000142cf2b07  498dab58fcffff       lea      rbp, [r11 - 0x3a8]
0000000142cf2b0e  4881ec90040000       sub      rsp, 0x490
0000000142cf2b15  410f2973c8           movaps   xmmword ptr [r11 - 0x38], xmm6
0000000142cf2b1a  410f297bb8           movaps   xmmword ptr [r11 - 0x48], xmm7
0000000142cf2b1f  488b051a34dd00       mov      rax, qword ptr [rip + 0xdd341a]
0000000142cf2b26  4833c4               xor      rax, rsp
0000000142cf2b29  48898550030000       mov      qword ptr [rbp + 0x350], rax
0000000142cf2b30  8b4114               mov      eax, dword ptr [rcx + 0x14]
0000000142cf2b33  488bfa               mov      rdi, rdx
0000000142cf2b36  410f1030             movups   xmm6, xmmword ptr [r8]
0000000142cf2b3a  4c8bf1               mov      r14, rcx
0000000142cf2b3d  410f107810           movups   xmm7, xmmword ptr [r8 + 0x10]
0000000142cf2b42  83f8ff               cmp      eax, -1
0000000142cf2b45  0f84c3020000         je       0x142cf2e0e
0000000142cf2b4b  49895b08             mov      qword ptr [r11 + 8], rbx
0000000142cf2b4f  41b900010000         mov      r9d, 0x100
0000000142cf2b55  49897318             mov      qword ptr [r11 + 0x18], rsi
0000000142cf2b59  488d5c2448           lea      rbx, [rsp + 0x48]
0000000142cf2b5e  4d896320             mov      qword ptr [r11 + 0x20], r12
0000000142cf2b62  41b801000000         mov      r8d, 1
0000000142cf2b68  4d896be0             mov      qword ptr [r11 - 0x20], r13
0000000142cf2b6c  4c8d258d7e2800       lea      r12, [rip + 0x287e8d]
0000000142cf2b73  4d897bd8             mov      qword ptr [r11 - 0x28], r15
0000000142cf2b77  48ba6766666666666666 movabs   rdx, 0x6666666666666667
0000000142cf2b81  4c8b39               mov      r15, qword ptr [rcx]
0000000142cf2b84  41bd02000000         mov      r13d, 2
0000000142cf2b8a  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cf2b8f  44898d4c030000       mov      dword ptr [rbp + 0x34c], r9d
0000000142cf2b96  89442448             mov      dword ptr [rsp + 0x48], eax
0000000142cf2b9a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf2ba0  41ffc8               dec      r8d
0000000142cf2ba3  0f28c7               movaps   xmm0, xmm7
0000000142cf2ba6  44898548030000       mov      dword ptr [rbp + 0x348], r8d
0000000142cf2bad  4963c0               movsxd   rax, r8d
0000000142cf2bb0  4c631483             movsxd   r10, dword ptr [rbx + rax*4]
0000000142cf2bb4  498bf2               mov      rsi, r10
0000000142cf2bb7  48c1e606             shl      rsi, 6
0000000142cf2bbb  4903f7               add      rsi, r15
0000000142cf2bbe  0f104e10             movups   xmm1, xmmword ptr [rsi + 0x10]
0000000142cf2bc2  0f5c06               subps    xmm0, xmmword ptr [rsi]
0000000142cf2bc5  0f5cce               subps    xmm1, xmm6
0000000142cf2bc8  0f56c8               orps     xmm1, xmm0
0000000142cf2bcb  0f50c1               movmskps eax, xmm1
0000000142cf2bce  a807                 test     al, 7
0000000142cf2bd0  0f85f5010000         jne      0x142cf2dcb
0000000142cf2bd6  837e3400             cmp      dword ptr [rsi + 0x34], 0
0000000142cf2bda  0f85bf000000         jne      0x142cf2c9f
0000000142cf2be0  488bc2               mov      rax, rdx
0000000142cf2be3  498bce               mov      rcx, r14
0000000142cf2be6  482bcf               sub      rcx, rdi
0000000142cf2be9  4883e930             sub      rcx, 0x30
0000000142cf2bed  48f7e9               imul     rcx
0000000142cf2bf0  48c1fa04             sar      rdx, 4
0000000142cf2bf4  488bc2               mov      rax, rdx
0000000142cf2bf7  48c1e83f             shr      rax, 0x3f
0000000142cf2bfb  4803d0               add      rdx, rax
0000000142cf2bfe  428d049500000000     lea      eax, [r10*4]
0000000142cf2c06  0bd0                 or       edx, eax
0000000142cf2c08  8b4720               mov      eax, dword ptr [rdi + 0x20]
0000000142cf2c0b  3bd0                 cmp      edx, eax
0000000142cf2c0d  0f84ae010000         je       0x142cf2dc1
0000000142cf2c13  7d0a                 jge      0x142cf2c1f
0000000142cf2c15  89542430             mov      dword ptr [rsp + 0x30], edx
0000000142cf2c19  89442434             mov      dword ptr [rsp + 0x34], eax
0000000142cf2c1d  eb08                 jmp      0x142cf2c27
0000000142cf2c1f  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142cf2c23  89542434             mov      dword ptr [rsp + 0x34], edx
0000000142cf2c27  8b4f18               mov      ecx, dword ptr [rdi + 0x18]
0000000142cf2c2a  394f1c               cmp      dword ptr [rdi + 0x1c], ecx
0000000142cf2c2d  7550                 jne      0x142cf2c7f
0000000142cf2c2f  8bc1                 mov      eax, ecx
0000000142cf2c31  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cf2c36  d1f8                 sar      eax, 1
0000000142cf2c38  4d8bc4               mov      r8, r12
0000000142cf2c3b  03c8                 add      ecx, eax
0000000142cf2c3d  ba10000000           mov      edx, 0x10
0000000142cf2c42  413bcd               cmp      ecx, r13d
0000000142cf2c45  410f4ccd             cmovl    ecx, r13d
0000000142cf2c49  4533c9               xor      r9d, r9d
0000000142cf2c4c  894f18               mov      dword ptr [rdi + 0x18], ecx
0000000142cf2c4f  8d0ccd00000000       lea      ecx, [rcx*8]
0000000142cf2c56  e885b2fbff           call     0x142cadee0
0000000142cf2c5b  4c63471c             movsxd   r8, dword ptr [rdi + 0x1c]
0000000142cf2c5f  488bc8               mov      rcx, rax
0000000142cf2c62  488b5710             mov      rdx, qword ptr [rdi + 0x10]
0000000142cf2c66  488bd8               mov      rbx, rax
0000000142cf2c69  49c1e003             shl      r8, 3
0000000142cf2c6d  e83eb62000           call     0x142efe2b0
0000000142cf2c72  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142cf2c76  e885b2fbff           call     0x142cadf00
0000000142cf2c7b  48895f10             mov      qword ptr [rdi + 0x10], rbx
0000000142cf2c7f  4863571c             movsxd   rdx, dword ptr [rdi + 0x1c]
0000000142cf2c83  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142cf2c87  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cf2c8c  488904d1             mov      qword ptr [rcx + rdx*8], rax
0000000142cf2c90  ff471c               inc      dword ptr [rdi + 0x1c]
0000000142cf2c93  448b8548030000       mov      r8d, dword ptr [rbp + 0x348]
0000000142cf2c9a  e916010000           jmp      0x142cf2db5
0000000142cf2c9f  453bc1               cmp      r8d, r9d
0000000142cf2ca2  756a                 jne      0x142cf2d0e
0000000142cf2ca4  418bc9               mov      ecx, r9d
0000000142cf2ca7  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cf2cac  d1f9                 sar      ecx, 1
0000000142cf2cae  4d8bc4               mov      r8, r12
0000000142cf2cb1  4103c9               add      ecx, r9d
0000000142cf2cb4  ba10000000           mov      edx, 0x10
0000000142cf2cb9  413bcd               cmp      ecx, r13d
0000000142cf2cbc  410f4ccd             cmovl    ecx, r13d
0000000142cf2cc0  4533c9               xor      r9d, r9d
0000000142cf2cc3  898d4c030000         mov      dword ptr [rbp + 0x34c], ecx
0000000142cf2cc9  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cf2cd0  e80bb2fbff           call     0x142cadee0
0000000142cf2cd5  4c638548030000       movsxd   r8, dword ptr [rbp + 0x348]
0000000142cf2cdc  488bd3               mov      rdx, rbx
0000000142cf2cdf  49c1e002             shl      r8, 2
0000000142cf2ce3  488bc8               mov      rcx, rax
0000000142cf2ce6  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cf2ceb  e8c0b52000           call     0x142efe2b0
0000000142cf2cf0  488d442448           lea      rax, [rsp + 0x48]
0000000142cf2cf5  483bd8               cmp      rbx, rax
0000000142cf2cf8  7408                 je       0x142cf2d02
0000000142cf2cfa  488bcb               mov      rcx, rbx
0000000142cf2cfd  e8feb1fbff           call     0x142cadf00
0000000142cf2d02  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf2d07  448b8548030000       mov      r8d, dword ptr [rbp + 0x348]
0000000142cf2d0e  8b462c               mov      eax, dword ptr [rsi + 0x2c]
0000000142cf2d11  4963c8               movsxd   rcx, r8d
0000000142cf2d14  89048b               mov      dword ptr [rbx + rcx*4], eax
0000000142cf2d17  8b8548030000         mov      eax, dword ptr [rbp + 0x348]
0000000142cf2d1d  8b8d4c030000         mov      ecx, dword ptr [rbp + 0x34c]
0000000142cf2d23  ffc0                 inc      eax
0000000142cf2d25  898548030000         mov      dword ptr [rbp + 0x348], eax
0000000142cf2d2b  3bc1                 cmp      eax, ecx
0000000142cf2d2d  7567                 jne      0x142cf2d96
0000000142cf2d2f  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf2d34  8bc1                 mov      eax, ecx
0000000142cf2d36  d1f8                 sar      eax, 1
0000000142cf2d38  4d8bc4               mov      r8, r12
0000000142cf2d3b  03c8                 add      ecx, eax
0000000142cf2d3d  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cf2d42  413bcd               cmp      ecx, r13d
0000000142cf2d45  ba10000000           mov      edx, 0x10
0000000142cf2d4a  410f4ccd             cmovl    ecx, r13d
0000000142cf2d4e  4533c9               xor      r9d, r9d
0000000142cf2d51  898d4c030000         mov      dword ptr [rbp + 0x34c], ecx
0000000142cf2d57  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cf2d5e  e87db1fbff           call     0x142cadee0
0000000142cf2d63  4c638548030000       movsxd   r8, dword ptr [rbp + 0x348]
0000000142cf2d6a  488bd3               mov      rdx, rbx
0000000142cf2d6d  49c1e002             shl      r8, 2
0000000142cf2d71  488bc8               mov      rcx, rax
0000000142cf2d74  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cf2d79  e832b52000           call     0x142efe2b0
0000000142cf2d7e  488d442448           lea      rax, [rsp + 0x48]
0000000142cf2d83  483bd8               cmp      rbx, rax
0000000142cf2d86  7408                 je       0x142cf2d90
0000000142cf2d88  488bcb               mov      rcx, rbx
0000000142cf2d8b  e870b1fbff           call     0x142cadf00
0000000142cf2d90  8b8548030000         mov      eax, dword ptr [rbp + 0x348]
0000000142cf2d96  8b4e30               mov      ecx, dword ptr [rsi + 0x30]
0000000142cf2d99  4863d0               movsxd   rdx, eax
0000000142cf2d9c  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cf2da1  890c90               mov      dword ptr [rax + rdx*4], ecx
0000000142cf2da4  448b8548030000       mov      r8d, dword ptr [rbp + 0x348]
0000000142cf2dab  41ffc0               inc      r8d
0000000142cf2dae  44898548030000       mov      dword ptr [rbp + 0x348], r8d
0000000142cf2db5  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf2dba  448b8d4c030000       mov      r9d, dword ptr [rbp + 0x34c]
0000000142cf2dc1  48ba6766666666666666 movabs   rdx, 0x6666666666666667
0000000142cf2dcb  4585c0               test     r8d, r8d
0000000142cf2dce  0f8fccfdffff         jg       0x142cf2ba0
0000000142cf2dd4  4c8bbc2480040000     mov      r15, qword ptr [rsp + 0x480]
0000000142cf2ddc  488d442448           lea      rax, [rsp + 0x48]
0000000142cf2de1  4c8bac2488040000     mov      r13, qword ptr [rsp + 0x488]
0000000142cf2de9  4c8ba424c8040000     mov      r12, qword ptr [rsp + 0x4c8]
0000000142cf2df1  488bb424c0040000     mov      rsi, qword ptr [rsp + 0x4c0]
0000000142cf2df9  483bd8               cmp      rbx, rax
0000000142cf2dfc  7408                 je       0x142cf2e06
0000000142cf2dfe  488bcb               mov      rcx, rbx
0000000142cf2e01  e8fab0fbff           call     0x142cadf00
0000000142cf2e06  488b9c24b0040000     mov      rbx, qword ptr [rsp + 0x4b0]
0000000142cf2e0e  488b8d50030000       mov      rcx, qword ptr [rbp + 0x350]
0000000142cf2e15  4833cc               xor      rcx, rsp
0000000142cf2e18  e8230f9dff           call     0x1426c3d40
0000000142cf2e1d  0f28b42470040000     movaps   xmm6, xmmword ptr [rsp + 0x470]
0000000142cf2e25  0f28bc2460040000     movaps   xmm7, xmmword ptr [rsp + 0x460]
0000000142cf2e2d  4881c490040000       add      rsp, 0x490
0000000142cf2e34  415e                 pop      r14
0000000142cf2e36  5f                   pop      rdi
0000000142cf2e37  5d                   pop      rbp
0000000142cf2e38  c3                   ret      
