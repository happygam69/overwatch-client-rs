; 0x142cf5490..0x142cf559d linear .pdata disassembly
0000000142cf5490  4885c9               test     rcx, rcx
0000000142cf5493  0f8403010000         je       0x142cf559c
0000000142cf5499  53                   push     rbx
0000000142cf549a  4883ec20             sub      rsp, 0x20
0000000142cf549e  48896c2430           mov      qword ptr [rsp + 0x30], rbp
0000000142cf54a3  488bd9               mov      rbx, rcx
0000000142cf54a6  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000142cf54aa  bdffff0000           mov      ebp, 0xffff
0000000142cf54af  488bc1               mov      rax, rcx
0000000142cf54b2  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000142cf54b7  48c1e830             shr      rax, 0x30
0000000142cf54bb  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142cf54c0  3bc5                 cmp      eax, ebp
0000000142cf54c2  750e                 jne      0x142cf54d2
0000000142cf54c4  83f9ff               cmp      ecx, -1
0000000142cf54c7  7509                 jne      0x142cf54d2
0000000142cf54c9  48c1e920             shr      rcx, 0x20
0000000142cf54cd  6685c9               test     cx, cx
0000000142cf54d0  7414                 je       0x142cf54e6
0000000142cf54d2  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142cf54d6  e845eefcff           call     0x142cc4320
0000000142cf54db  488b05567d8f00       mov      rax, qword ptr [rip + 0x8f7d56]
0000000142cf54e2  48894308             mov      qword ptr [rbx + 8], rax
0000000142cf54e6  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cf54ea  488bc1               mov      rax, rcx
0000000142cf54ed  48c1e830             shr      rax, 0x30
0000000142cf54f1  3bc5                 cmp      eax, ebp
0000000142cf54f3  750e                 jne      0x142cf5503
0000000142cf54f5  83f9ff               cmp      ecx, -1
0000000142cf54f8  7509                 jne      0x142cf5503
0000000142cf54fa  48c1e920             shr      rcx, 0x20
0000000142cf54fe  6685c9               test     cx, cx
0000000142cf5501  7414                 je       0x142cf5517
0000000142cf5503  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cf5507  e844ecfcff           call     0x142cc4150
0000000142cf550c  488b051d7d8f00       mov      rax, qword ptr [rip + 0x8f7d1d]
0000000142cf5513  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cf5517  488d7b40             lea      rdi, [rbx + 0x40]
0000000142cf551b  488b8f00040000       mov      rcx, qword ptr [rdi + 0x400]
0000000142cf5522  483bcf               cmp      rcx, rdi
0000000142cf5525  7405                 je       0x142cf552c
0000000142cf5527  e8d489fbff           call     0x142cadf00
0000000142cf552c  33f6                 xor      esi, esi
0000000142cf552e  4889b700040000       mov      qword ptr [rdi + 0x400], rsi
0000000142cf5535  488d7b18             lea      rdi, [rbx + 0x18]
0000000142cf5539  4889b348040000       mov      qword ptr [rbx + 0x448], rsi
0000000142cf5540  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142cf5544  483bcf               cmp      rcx, rdi
0000000142cf5547  7405                 je       0x142cf554e
0000000142cf5549  e8b289fbff           call     0x142cadf00
0000000142cf554e  48897710             mov      qword ptr [rdi + 0x10], rsi
0000000142cf5552  488dbb50040000       lea      rdi, [rbx + 0x450]
0000000142cf5559  48897330             mov      qword ptr [rbx + 0x30], rsi
0000000142cf555d  488b8f00010000       mov      rcx, qword ptr [rdi + 0x100]
0000000142cf5564  483bcf               cmp      rcx, rdi
0000000142cf5567  7405                 je       0x142cf556e
0000000142cf5569  e89289fbff           call     0x142cadf00
0000000142cf556e  4889b700010000       mov      qword ptr [rdi + 0x100], rsi
0000000142cf5575  488bcb               mov      rcx, rbx
0000000142cf5578  4889b358050000       mov      qword ptr [rbx + 0x558], rsi
0000000142cf557f  66896b04             mov      word ptr [rbx + 4], bp
0000000142cf5583  e87889fbff           call     0x142cadf00
0000000142cf5588  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142cf558d  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cf5592  488b6c2430           mov      rbp, qword ptr [rsp + 0x30]
0000000142cf5597  4883c420             add      rsp, 0x20
0000000142cf559b  5b                   pop      rbx
0000000142cf559c  c3                   ret      
