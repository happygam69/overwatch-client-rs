; 0x142cc3f50..0x142cc4080 linear .pdata disassembly
0000000142cc3f50  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cc3f55  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cc3f5a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cc3f5f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cc3f64  4156                 push     r14
0000000142cc3f66  4883ec20             sub      rsp, 0x20
0000000142cc3f6a  b8ff3f0000           mov      eax, 0x3fff
0000000142cc3f6f  488bfa               mov      rdi, rdx
0000000142cc3f72  663bc1               cmp      ax, cx
0000000142cc3f75  0f86e3000000         jbe      0x142cc405e
0000000142cc3f7b  488b053ecc5d01       mov      rax, qword ptr [rip + 0x15dcc3e]
0000000142cc3f82  0fb7d9               movzx    ebx, cx
0000000142cc3f85  488b0cd8             mov      rcx, qword ptr [rax + rbx*8]
0000000142cc3f89  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc3f93  483bc8               cmp      rcx, rax
0000000142cc3f96  0f84c2000000         je       0x142cc405e
0000000142cc3f9c  0f280dedf23b00       movaps   xmm1, xmmword ptr [rip + 0x3bf2ed]
0000000142cc3fa3  0f104210             movups   xmm0, xmmword ptr [rdx + 0x10]
0000000142cc3fa7  0f54c1               andps    xmm0, xmm1
0000000142cc3faa  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cc3fae  0f50c0               movmskps eax, xmm0
0000000142cc3fb1  a807                 test     al, 7
0000000142cc3fb3  0f85a5000000         jne      0x142cc405e
0000000142cc3fb9  0f105220             movups   xmm2, xmmword ptr [rdx + 0x20]
0000000142cc3fbd  0f28c2               movaps   xmm0, xmm2
0000000142cc3fc0  0f54c1               andps    xmm0, xmm1
0000000142cc3fc3  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cc3fc7  0f50c0               movmskps eax, xmm0
0000000142cc3fca  85c0                 test     eax, eax
0000000142cc3fcc  0f858c000000         jne      0x142cc405e
0000000142cc3fd2  0f59d2               mulps    xmm2, xmm2
0000000142cc3fd5  0f28ca               movaps   xmm1, xmm2
0000000142cc3fd8  0fc6cab1             shufps   xmm1, xmm2, 0xb1
0000000142cc3fdc  0f58ca               addps    xmm1, xmm2
0000000142cc3fdf  0f28c1               movaps   xmm0, xmm1
0000000142cc3fe2  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cc3fe6  0f58c1               addps    xmm0, xmm1
0000000142cc3fe9  0f2f0528c84400       comiss   xmm0, dword ptr [rip + 0x44c828]
0000000142cc3ff0  766c                 jbe      0x142cc405e
0000000142cc3ff2  48b8b25f4dd4889b26b3 movabs   rax, 0xb3269b88d44d5fb2
0000000142cc3ffc  4803c8               add      rcx, rax
0000000142cc3fff  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc4009  4833c8               xor      rcx, rax
0000000142cc400c  8b815c010000         mov      eax, dword ptr [rcx + 0x15c]
0000000142cc4012  90                   nop      
0000000142cc4013  85c0                 test     eax, eax
0000000142cc4015  7547                 jne      0x142cc405e
0000000142cc4017  4c8db1a0020000       lea      r14, [rcx + 0x2a0]
0000000142cc401e  498bce               mov      rcx, r14
0000000142cc4021  e8daa5ffff           call     0x142cbe600
0000000142cc4026  4863c8               movsxd   rcx, eax
0000000142cc4029  488bd7               mov      rdx, rdi
0000000142cc402c  8be8                 mov      ebp, eax
0000000142cc402e  488d3489             lea      rsi, [rcx + rcx*4]
0000000142cc4032  498b0e               mov      rcx, qword ptr [r14]
0000000142cc4035  48c1e604             shl      rsi, 4
0000000142cc4039  4803ce               add      rcx, rsi
0000000142cc403c  e84f020100           call     0x142cd4290
0000000142cc4041  83fdff               cmp      ebp, -1
0000000142cc4044  7418                 je       0x142cc405e
0000000142cc4046  498b0e               mov      rcx, qword ptr [r14]
0000000142cc4049  48c1e310             shl      rbx, 0x10
0000000142cc404d  0fb7443134           movzx    eax, word ptr [rcx + rsi + 0x34]
0000000142cc4052  480bc3               or       rax, rbx
0000000142cc4055  48c1e020             shl      rax, 0x20
0000000142cc4059  480bc5               or       rax, rbp
0000000142cc405c  eb07                 jmp      0x142cc4065
0000000142cc405e  488b05bb8a9200       mov      rax, qword ptr [rip + 0x928abb]
0000000142cc4065  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cc406a  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142cc406f  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142cc4074  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000142cc4079  4883c420             add      rsp, 0x20
0000000142cc407d  415e                 pop      r14
0000000142cc407f  c3                   ret      
