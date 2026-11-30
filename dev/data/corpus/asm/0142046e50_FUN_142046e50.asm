; 0x142046e50..0x142046fd8 linear .pdata disassembly
0000000142046e50  4056                 push     rsi
0000000142046e52  4155                 push     r13
0000000142046e54  4157                 push     r15
0000000142046e56  4883ec30             sub      rsp, 0x30
0000000142046e5a  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142046e5e  4c8be9               mov      r13, rcx
0000000142046e61  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000142046e6b  33f6                 xor      esi, esi
0000000142046e6d  4803c1               add      rax, rcx
0000000142046e70  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000142046e7a  48c1c822             ror      rax, 0x22
0000000142046e7e  4833c1               xor      rax, rcx
0000000142046e81  48c1c82b             ror      rax, 0x2b
0000000142046e85  4c8b7828             mov      r15, qword ptr [rax + 0x28]
0000000142046e89  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000142046e93  4c2bf8               sub      r15, rax
0000000142046e96  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000142046ea0  4c33f8               xor      r15, rax
0000000142046ea3  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000142046ead  4c2bf8               sub      r15, rax
0000000142046eb0  4139b5d0000000       cmp      dword ptr [r13 + 0xd0], esi
0000000142046eb7  0f8e0b010000         jle      0x142046fc8
0000000142046ebd  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000142046ec2  48b8d35b4c36bd4d4e70 movabs   rax, 0x704e4dbd364c5bd3
0000000142046ecc  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142046ed1  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000142046ed6  4c89642428           mov      qword ptr [rsp + 0x28], r12
0000000142046edb  49bc72c09b0b3501cc73 movabs   r12, 0x73cc01350b9bc072
0000000142046ee5  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142046eea  4533f6               xor      r14d, r14d
0000000142046eed  0f1f00               nop      dword ptr [rax]
0000000142046ef0  498b9dc8000000       mov      rbx, qword ptr [r13 + 0xc8]
0000000142046ef7  410fb66f08           movzx    ebp, byte ptr [r15 + 8]
0000000142046efc  418b1c1e             mov      ebx, dword ptr [r14 + rbx]
0000000142046f00  4084ed               test     bpl, bpl
0000000142046f03  7413                 je       0x142046f18
0000000142046f05  498d4f0c             lea      rcx, [r15 + 0xc]
0000000142046f09  e802b775fe           call     0x1407a2610
0000000142046f0e  48b8d35b4c36bd4d4e70 movabs   rax, 0x704e4dbd364c5bd3
0000000142046f18  498b4f18             mov      rcx, qword ptr [r15 + 0x18]
0000000142046f1c  48ba0c6c111d537a3118 movabs   rdx, 0x18317a531d116c0c
0000000142046f26  4933cc               xor      rcx, r12
0000000142046f29  4803c8               add      rcx, rax
0000000142046f2c  8bc3                 mov      eax, ebx
0000000142046f2e  25ff0f0000           and      eax, 0xfff
0000000142046f33  48c1c926             ror      rcx, 0x26
0000000142046f37  48c1e004             shl      rax, 4
0000000142046f3b  4803c2               add      rax, rdx
0000000142046f3e  8b540808             mov      edx, dword ptr [rax + rcx + 8]
0000000142046f42  85d2                 test     edx, edx
0000000142046f44  741f                 je       0x142046f65
0000000142046f46  488b0408             mov      rax, qword ptr [rax + rcx]
0000000142046f4a  ffca                 dec      edx
0000000142046f4c  48c1e204             shl      rdx, 4
0000000142046f50  4803d0               add      rdx, rax
0000000142046f53  483bc2               cmp      rax, rdx
0000000142046f56  770d                 ja       0x142046f65
0000000142046f58  3918                 cmp      dword ptr [rax], ebx
0000000142046f5a  7476                 je       0x142046fd2
0000000142046f5c  4883c010             add      rax, 0x10
0000000142046f60  483bc2               cmp      rax, rdx
0000000142046f63  76f3                 jbe      0x142046f58
0000000142046f65  33c9                 xor      ecx, ecx
0000000142046f67  4084ed               test     bpl, bpl
0000000142046f6a  741b                 je       0x142046f87
0000000142046f6c  418b470c             mov      eax, dword ptr [r15 + 0xc]
0000000142046f70  ba00000000           mov      edx, 0
0000000142046f75  0500f0ffff           add      eax, 0xfffff000
0000000142046f7a  90                   nop      
0000000142046f7b  a900f0ffff           test     eax, 0xfffff000
0000000142046f80  0f45d0               cmovne   edx, eax
0000000142046f83  4187570c             xchg     dword ptr [r15 + 0xc], edx
0000000142046f87  4885c9               test     rcx, rcx
0000000142046f8a  7406                 je       0x142046f92
0000000142046f8c  ff15b6381702         call     qword ptr [rip + 0x21738b6]
0000000142046f92  ffc6                 inc      esi
0000000142046f94  4983c604             add      r14, 4
0000000142046f98  48b8d35b4c36bd4d4e70 movabs   rax, 0x704e4dbd364c5bd3
0000000142046fa2  413bb5d0000000       cmp      esi, dword ptr [r13 + 0xd0]
0000000142046fa9  0f8c41ffffff         jl       0x142046ef0
0000000142046faf  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000142046fb4  4c8b642428           mov      r12, qword ptr [rsp + 0x28]
0000000142046fb9  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000142046fbe  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142046fc3  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142046fc8  4883c430             add      rsp, 0x30
0000000142046fcc  415f                 pop      r15
0000000142046fce  415d                 pop      r13
0000000142046fd0  5e                   pop      rsi
0000000142046fd1  c3                   ret      
0000000142046fd2  488b4808             mov      rcx, qword ptr [rax + 8]
0000000142046fd6  eb8f                 jmp      0x142046f67
