; 0x142ced620..0x142ced868 linear .pdata disassembly
0000000142ced620  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142ced625  55                   push     rbp
0000000142ced626  56                   push     rsi
0000000142ced627  57                   push     rdi
0000000142ced628  4155                 push     r13
0000000142ced62a  4157                 push     r15
0000000142ced62c  4883ec60             sub      rsp, 0x60
0000000142ced630  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142ced636  488bf1               mov      rsi, rcx
0000000142ced639  450f1001             movups   xmm8, xmmword ptr [r9]
0000000142ced63d  4c8bea               mov      r13, rdx
0000000142ced640  488b09               mov      rcx, qword ptr [rcx]
0000000142ced643  440f5905852c4200     mulps    xmm8, xmmword ptr [rip + 0x422c85]
0000000142ced64b  4d63f8               movsxd   r15, r8d
0000000142ced64e  e8ad08fcff           call     0x142cadf00
0000000142ced653  488b4e08             mov      rcx, qword ptr [rsi + 8]
0000000142ced657  e8a408fcff           call     0x142cadf00
0000000142ced65c  418bcf               mov      ecx, r15d
0000000142ced65f  c74618ffffffff       mov      dword ptr [rsi + 0x18], 0xffffffff
0000000142ced666  488d1d93d32800       lea      rbx, [rip + 0x28d393]
0000000142ced66d  c1e105               shl      ecx, 5
0000000142ced670  33ff                 xor      edi, edi
0000000142ced672  44897e10             mov      dword ptr [rsi + 0x10], r15d
0000000142ced676  4533c9               xor      r9d, r9d
0000000142ced679  48893e               mov      qword ptr [rsi], rdi
0000000142ced67c  4c8bc3               mov      r8, rbx
0000000142ced67f  48897e08             mov      qword ptr [rsi + 8], rdi
0000000142ced683  ba10000000           mov      edx, 0x10
0000000142ced688  44897e14             mov      dword ptr [rsi + 0x14], r15d
0000000142ced68c  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142ced691  e84a08fcff           call     0x142cadee0
0000000142ced696  438d0cbf             lea      ecx, [r15 + r15*4]
0000000142ced69a  488906               mov      qword ptr [rsi], rax
0000000142ced69d  c1e103               shl      ecx, 3
0000000142ced6a0  4533c9               xor      r9d, r9d
0000000142ced6a3  4c8bc3               mov      r8, rbx
0000000142ced6a6  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142ced6ab  ba10000000           mov      edx, 0x10
0000000142ced6b0  e82b08fcff           call     0x142cadee0
0000000142ced6b5  48894608             mov      qword ptr [rsi + 8], rax
0000000142ced6b9  8bef                 mov      ebp, edi
0000000142ced6bb  897e18               mov      dword ptr [rsi + 0x18], edi
0000000142ced6be  4585ff               test     r15d, r15d
0000000142ced6c1  0f8e5e010000         jle      0x142ced825
0000000142ced6c7  4c89a42490000000     mov      qword ptr [rsp + 0x90], r12
0000000142ced6cf  418d4701             lea      eax, [r15 + 1]
0000000142ced6d3  4c89b42498000000     mov      qword ptr [rsp + 0x98], r14
0000000142ced6db  448be7               mov      r12d, edi
0000000142ced6de  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142ced6e3  448bf7               mov      r14d, edi
0000000142ced6e6  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142ced6eb  660f6f3d3dfa8f00     movdqa   xmm7, xmmword ptr [rip + 0x8ffa3d]
0000000142ced6f3  0f1f4000             nop      dword ptr [rax]
0000000142ced6f7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ced700  488b1e               mov      rbx, qword ptr [rsi]
0000000142ced703  8d0c28               lea      ecx, [rax + rbp]
0000000142ced706  488b7e08             mov      rdi, qword ptr [rsi + 8]
0000000142ced70a  8d41fe               lea      eax, [rcx - 2]
0000000142ced70d  99                   cdq      
0000000142ced70e  41f7ff               idiv     r15d
0000000142ced711  41896c1c18           mov      dword ptr [r12 + rbx + 0x18], ebp
0000000142ced716  8bc1                 mov      eax, ecx
0000000142ced718  4189143e             mov      dword ptr [r14 + rdi], edx
0000000142ced71c  99                   cdq      
0000000142ced71d  41f7ff               idiv     r15d
0000000142ced720  41896c3e08           mov      dword ptr [r14 + rdi + 8], ebp
0000000142ced725  4189543e04           mov      dword ptr [r14 + rdi + 4], edx
0000000142ced72a  41c6443e2401         mov      byte ptr [r14 + rdi + 0x24], 1
0000000142ced730  49c7443e0cffffffff   mov      qword ptr [r14 + rdi + 0xc], 0xffffffffffffffff
0000000142ced739  410f107500           movups   xmm6, xmmword ptr [r13]
0000000142ced73e  410f59f0             mulps    xmm6, xmm8
0000000142ced742  0f59f7               mulps    xmm6, xmm7
0000000142ced745  0f28c6               movaps   xmm0, xmm6
0000000142ced748  e8df1a9fff           call     0x1426df22c
0000000142ced74d  f30f2cc0             cvttss2si eax, xmm0
0000000142ced751  0fc6f655             shufps   xmm6, xmm6, 0x55
0000000142ced755  0f28c6               movaps   xmm0, xmm6
0000000142ced758  4189443e14           mov      dword ptr [r14 + rdi + 0x14], eax
0000000142ced75d  e8ca1a9fff           call     0x1426df22c
0000000142ced762  f30f2cc0             cvttss2si eax, xmm0
0000000142ced766  ffc5                 inc      ebp
0000000142ced768  4d8d642420           lea      r12, [r12 + 0x20]
0000000142ced76d  4d8d7628             lea      r14, [r14 + 0x28]
0000000142ced771  4d8d6d10             lea      r13, [r13 + 0x10]
0000000142ced775  4189443ef0           mov      dword ptr [r14 + rdi - 0x10], eax
0000000142ced77a  4963443eec           movsxd   rax, dword ptr [r14 + rdi - 0x14]
0000000142ced77f  4989441ce0           mov      qword ptr [r12 + rbx - 0x20], rax
0000000142ced784  4963443ef0           movsxd   rax, dword ptr [r14 + rdi - 0x10]
0000000142ced789  4989441ce8           mov      qword ptr [r12 + rbx - 0x18], rax
0000000142ced78e  49c7441cf001000000   mov      qword ptr [r12 + rbx - 0x10], 1
0000000142ced797  4963443ed8           movsxd   rax, dword ptr [r14 + rdi - 0x28]
0000000142ced79c  488b4e08             mov      rcx, qword ptr [rsi + 8]
0000000142ced7a0  488d1480             lea      rdx, [rax + rax*4]
0000000142ced7a4  498b443eec           mov      rax, qword ptr [r14 + rdi - 0x14]
0000000142ced7a9  488944d11c           mov      qword ptr [rcx + rdx*8 + 0x1c], rax
0000000142ced7ae  418d4701             lea      eax, [r15 + 1]
0000000142ced7b2  413bef               cmp      ebp, r15d
0000000142ced7b5  0f8c45ffffff         jl       0x142ced700
0000000142ced7bb  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142ced7c0  33db                 xor      ebx, ebx
0000000142ced7c2  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142ced7c7  448bc3               mov      r8d, ebx
0000000142ced7ca  4c8bb42498000000     mov      r14, qword ptr [rsp + 0x98]
0000000142ced7d2  448bcb               mov      r9d, ebx
0000000142ced7d5  4c8ba42490000000     mov      r12, qword ptr [rsp + 0x90]
0000000142ced7dd  0f1f00               nop      dword ptr [rax]
0000000142ced7e0  488b5608             mov      rdx, qword ptr [rsi + 8]
0000000142ced7e4  4903d1               add      rdx, r9
0000000142ced7e7  8b4220               mov      eax, dword ptr [rdx + 0x20]
0000000142ced7ea  394218               cmp      dword ptr [rdx + 0x18], eax
0000000142ced7ed  7f20                 jg       0x142ced80f
0000000142ced7ef  7c0a                 jl       0x142ced7fb
0000000142ced7f1  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000142ced7f4  394214               cmp      dword ptr [rdx + 0x14], eax
0000000142ced7f7  7c16                 jl       0x142ced80f
0000000142ced7f9  7e46                 jle      0x142ced841
0000000142ced7fb  488b421c             mov      rax, qword ptr [rdx + 0x1c]
0000000142ced7ff  488b4a14             mov      rcx, qword ptr [rdx + 0x14]
0000000142ced803  48894214             mov      qword ptr [rdx + 0x14], rax
0000000142ced807  32c0                 xor      al, al
0000000142ced809  48894a1c             mov      qword ptr [rdx + 0x1c], rcx
0000000142ced80d  eb02                 jmp      0x142ced811
0000000142ced80f  b001                 mov      al, 1
0000000142ced811  b925000000           mov      ecx, 0x25
0000000142ced816  49ffc0               inc      r8
0000000142ced819  4983c128             add      r9, 0x28
0000000142ced81d  880411               mov      byte ptr [rcx + rdx], al
0000000142ced820  4d3bc7               cmp      r8, r15
0000000142ced823  7cbb                 jl       0x142ced7e0
0000000142ced825  b001                 mov      al, 1
0000000142ced827  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
0000000142ced82f  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000142ced835  4883c460             add      rsp, 0x60
0000000142ced839  415f                 pop      r15
0000000142ced83b  415d                 pop      r13
0000000142ced83d  5f                   pop      rdi
0000000142ced83e  5e                   pop      rsi
0000000142ced83f  5d                   pop      rbp
0000000142ced840  c3                   ret      
0000000142ced841  488b0e               mov      rcx, qword ptr [rsi]
0000000142ced844  e8b706fcff           call     0x142cadf00
0000000142ced849  488b4e08             mov      rcx, qword ptr [rsi + 8]
0000000142ced84d  e8ae06fcff           call     0x142cadf00
0000000142ced852  32c0                 xor      al, al
0000000142ced854  48891e               mov      qword ptr [rsi], rbx
0000000142ced857  48895e08             mov      qword ptr [rsi + 8], rbx
0000000142ced85b  48895e10             mov      qword ptr [rsi + 0x10], rbx
0000000142ced85f  c74618ffffffff       mov      dword ptr [rsi + 0x18], 0xffffffff
0000000142ced866  ebbf                 jmp      0x142ced827
