; 0x142cde350..0x142cde6a3 linear .pdata disassembly
0000000142cde350  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cde355  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cde35a  56                   push     rsi
0000000142cde35b  57                   push     rdi
0000000142cde35c  4154                 push     r12
0000000142cde35e  4156                 push     r14
0000000142cde360  4157                 push     r15
0000000142cde362  4883ec30             sub      rsp, 0x30
0000000142cde366  498b8088000000       mov      rax, qword ptr [r8 + 0x88]
0000000142cde36d  4533ff               xor      r15d, r15d
0000000142cde370  48894110             mov      qword ptr [rcx + 0x10], rax
0000000142cde374  498bf0               mov      rsi, r8
0000000142cde377  4c897938             mov      qword ptr [rcx + 0x38], r15
0000000142cde37b  488bd9               mov      rbx, rcx
0000000142cde37e  418b8080000000       mov      eax, dword ptr [r8 + 0x80]
0000000142cde385  89415c               mov      dword ptr [rcx + 0x5c], eax
0000000142cde388  498b80f0000000       mov      rax, qword ptr [r8 + 0xf0]
0000000142cde38f  48898158010000       mov      qword ptr [rcx + 0x158], rax
0000000142cde396  48899148010000       mov      qword ptr [rcx + 0x148], rdx
0000000142cde39d  4c89b940010000       mov      qword ptr [rcx + 0x140], r15
0000000142cde3a4  4885d2               test     rdx, rdx
0000000142cde3a7  752c                 jne      0x142cde3d5
0000000142cde3a9  498bc8               mov      rcx, r8
0000000142cde3ac  e8cf58feff           call     0x142cc3c80
0000000142cde3b1  33d2                 xor      edx, edx
0000000142cde3b3  66894358             mov      word ptr [rbx + 0x58], ax
0000000142cde3b7  0fb7c8               movzx    ecx, ax
0000000142cde3ba  e8a160feff           call     0x142cc4460
0000000142cde3bf  0fb74b58             movzx    ecx, word ptr [rbx + 0x58]
0000000142cde3c3  33d2                 xor      edx, edx
0000000142cde3c5  e83660feff           call     0x142cc4400
0000000142cde3ca  32c0                 xor      al, al
0000000142cde3cc  4c89bb50010000       mov      qword ptr [rbx + 0x150], r15
0000000142cde3d3  eb26                 jmp      0x142cde3fb
0000000142cde3d5  0fb74258             movzx    eax, word ptr [rdx + 0x58]
0000000142cde3d9  66894158             mov      word ptr [rcx + 0x58], ax
0000000142cde3dd  488b8240010000       mov      rax, qword ptr [rdx + 0x140]
0000000142cde3e4  48898150010000       mov      qword ptr [rcx + 0x150], rax
0000000142cde3eb  0fb68260010000       movzx    eax, byte ptr [rdx + 0x160]
0000000142cde3f2  fec0                 inc      al
0000000142cde3f4  48899a40010000       mov      qword ptr [rdx + 0x140], rbx
0000000142cde3fb  888360010000         mov      byte ptr [rbx + 0x160], al
0000000142cde401  0f57c9               xorps    xmm1, xmm1
0000000142cde404  0f108690000000       movups   xmm0, xmmword ptr [rsi + 0x90]
0000000142cde40b  c74424600000803f     mov      dword ptr [rsp + 0x60], 0x3f800000
0000000142cde413  0f2fc1               comiss   xmm0, xmm1
0000000142cde416  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cde419  7214                 jb       0x142cde42f
0000000142cde41b  0f2f05c2c62900       comiss   xmm0, dword ptr [rip + 0x29c6c2]
0000000142cde422  488d442460           lea      rax, [rsp + 0x60]
0000000142cde427  480f46c3             cmovbe   rax, rbx
0000000142cde42b  f30f1008             movss    xmm1, dword ptr [rax]
0000000142cde42f  f30f110b             movss    dword ptr [rbx], xmm1
0000000142cde433  4c8d25c6c52900       lea      r12, [rip + 0x29c5c6]
0000000142cde43a  8b86a0000000         mov      eax, dword ptr [rsi + 0xa0]
0000000142cde440  4533c9               xor      r9d, r9d
0000000142cde443  898380000000         mov      dword ptr [rbx + 0x80], eax
0000000142cde449  4d8bc4               mov      r8, r12
0000000142cde44c  8b86a4000000         mov      eax, dword ptr [rsi + 0xa4]
0000000142cde452  ba10000000           mov      edx, 0x10
0000000142cde457  898384000000         mov      dword ptr [rbx + 0x84], eax
0000000142cde45d  4488bb88000000       mov      byte ptr [rbx + 0x88], r15b
0000000142cde464  0fb686b0000000       movzx    eax, byte ptr [rsi + 0xb0]
0000000142cde46b  888389000000         mov      byte ptr [rbx + 0x89], al
0000000142cde471  0f1086c0000000       movups   xmm0, xmmword ptr [rsi + 0xc0]
0000000142cde478  488b05c9eb9000       mov      rax, qword ptr [rip + 0x90ebc9]
0000000142cde47f  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cde484  0f118390000000       movups   xmmword ptr [rbx + 0x90], xmm0
0000000142cde48b  0f108ed0000000       movups   xmm1, xmmword ptr [rsi + 0xd0]
0000000142cde492  0f118ba0000000       movups   xmmword ptr [rbx + 0xa0], xmm1
0000000142cde499  0f1086e0000000       movups   xmm0, xmmword ptr [rsi + 0xe0]
0000000142cde4a0  48894368             mov      qword ptr [rbx + 0x68], rax
0000000142cde4a4  488b0595eb9000       mov      rax, qword ptr [rip + 0x90eb95]
0000000142cde4ab  0f1183b0000000       movups   xmmword ptr [rbx + 0xb0], xmm0
0000000142cde4b2  48894360             mov      qword ptr [rbx + 0x60], rax
0000000142cde4b6  0f108390000000       movups   xmm0, xmmword ptr [rbx + 0x90]
0000000142cde4bd  0f108ba0000000       movups   xmm1, xmmword ptr [rbx + 0xa0]
0000000142cde4c4  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cde4c8  0f1183c0000000       movups   xmmword ptr [rbx + 0xc0], xmm0
0000000142cde4cf  44897b70             mov      dword ptr [rbx + 0x70], r15d
0000000142cde4d3  0f1083b0000000       movups   xmm0, xmmword ptr [rbx + 0xb0]
0000000142cde4da  0f118bd0000000       movups   xmmword ptr [rbx + 0xd0], xmm1
0000000142cde4e1  0f1183e0000000       movups   xmmword ptr [rbx + 0xe0], xmm0
0000000142cde4e8  0f108390000000       movups   xmm0, xmmword ptr [rbx + 0x90]
0000000142cde4ef  0f1183f0000000       movups   xmmword ptr [rbx + 0xf0], xmm0
0000000142cde4f6  0f1083b0000000       movups   xmm0, xmmword ptr [rbx + 0xb0]
0000000142cde4fd  0f118b00010000       movups   xmmword ptr [rbx + 0x100], xmm1
0000000142cde504  0f118310010000       movups   xmmword ptr [rbx + 0x110], xmm0
0000000142cde50b  48636820             movsxd   rbp, dword ptr [rax + 0x20]
0000000142cde50f  8bcd                 mov      ecx, ebp
0000000142cde511  e8caf9fcff           call     0x142cadee0
0000000142cde516  48894378             mov      qword ptr [rbx + 0x78], rax
0000000142cde51a  4c8d7378             lea      r14, [rbx + 0x78]
0000000142cde51e  4c8bc8               mov      r9, rax
0000000142cde521  418bff               mov      edi, r15d
0000000142cde524  85ed                 test     ebp, ebp
0000000142cde526  7e4f                 jle      0x142cde577
0000000142cde528  83fd10               cmp      ebp, 0x10
0000000142cde52b  724a                 jb       0x142cde577
0000000142cde52d  8d45ff               lea      eax, [rbp - 1]
0000000142cde530  4898                 cdqe     
0000000142cde532  4903c1               add      rax, r9
0000000142cde535  4d3bce               cmp      r9, r14
0000000142cde538  7705                 ja       0x142cde53f
0000000142cde53a  493bc6               cmp      rax, r14
0000000142cde53d  7338                 jae      0x142cde577
0000000142cde53f  8bc5                 mov      eax, ebp
0000000142cde541  250f000080           and      eax, 0x8000000f
0000000142cde546  7d07                 jge      0x142cde54f
0000000142cde548  ffc8                 dec      eax
0000000142cde54a  83c8f0               or       eax, 0xfffffff0
0000000142cde54d  ffc0                 inc      eax
0000000142cde54f  8bcd                 mov      ecx, ebp
0000000142cde551  2bc8                 sub      ecx, eax
0000000142cde553  83c710               add      edi, 0x10
0000000142cde556  3bf9                 cmp      edi, ecx
0000000142cde558  7cf9                 jl       0x142cde553
0000000142cde55a  8d410f               lea      eax, [rcx + 0xf]
0000000142cde55d  498bc9               mov      rcx, r9
0000000142cde560  99                   cdq      
0000000142cde561  83e20f               and      edx, 0xf
0000000142cde564  03c2                 add      eax, edx
0000000142cde566  b2ff                 mov      dl, 0xff
0000000142cde568  c1f804               sar      eax, 4
0000000142cde56b  4c63c0               movsxd   r8, eax
0000000142cde56e  49c1e004             shl      r8, 4
0000000142cde572  e8d9032200           call     0x142efe950
0000000142cde577  4863cf               movsxd   rcx, edi
0000000142cde57a  483bcd               cmp      rcx, rbp
0000000142cde57d  7d10                 jge      0x142cde58f
0000000142cde57f  90                   nop      
0000000142cde580  498b06               mov      rax, qword ptr [r14]
0000000142cde583  c60401ff             mov      byte ptr [rcx + rax], 0xff
0000000142cde587  48ffc1               inc      rcx
0000000142cde58a  483bcd               cmp      rcx, rbp
0000000142cde58d  7cf1                 jl       0x142cde580
0000000142cde58f  4c897b18             mov      qword ptr [rbx + 0x18], r15
0000000142cde593  4c897b20             mov      qword ptr [rbx + 0x20], r15
0000000142cde597  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000142cde59a  85c0                 test     eax, eax
0000000142cde59c  7e2a                 jle      0x142cde5c8
0000000142cde59e  498bcf               mov      rcx, r15
0000000142cde5a1  894320               mov      dword ptr [rbx + 0x20], eax
0000000142cde5a4  e857f9fcff           call     0x142cadf00
0000000142cde5a9  8b4b20               mov      ecx, dword ptr [rbx + 0x20]
0000000142cde5ac  4533c9               xor      r9d, r9d
0000000142cde5af  c1e106               shl      ecx, 6
0000000142cde5b2  4d8bc4               mov      r8, r12
0000000142cde5b5  ba10000000           mov      edx, 0x10
0000000142cde5ba  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cde5bf  e81cf9fcff           call     0x142cadee0
0000000142cde5c4  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cde5c8  4c897b28             mov      qword ptr [rbx + 0x28], r15
0000000142cde5cc  4c897b30             mov      qword ptr [rbx + 0x30], r15
0000000142cde5d0  4c897b48             mov      qword ptr [rbx + 0x48], r15
0000000142cde5d4  4c897b40             mov      qword ptr [rbx + 0x40], r15
0000000142cde5d8  4c897b50             mov      qword ptr [rbx + 0x50], r15
0000000142cde5dc  4488bb20010000       mov      byte ptr [rbx + 0x120], r15b
0000000142cde5e3  0fb686a8000000       movzx    eax, byte ptr [rsi + 0xa8]
0000000142cde5ea  888321010000         mov      byte ptr [rbx + 0x121], al
0000000142cde5f0  0f106e10             movups   xmm5, xmmword ptr [rsi + 0x10]
0000000142cde5f4  0f28e5               movaps   xmm4, xmm5
0000000142cde5f7  0f59e5               mulps    xmm4, xmm5
0000000142cde5fa  0f28cc               movaps   xmm1, xmm4
0000000142cde5fd  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cde601  f30f58e1             addss    xmm4, xmm1
0000000142cde605  0f28c1               movaps   xmm0, xmm1
0000000142cde608  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cde60c  f30f58e0             addss    xmm4, xmm0
0000000142cde610  0f280519ea9000       movaps   xmm0, xmmword ptr [rip + 0x90ea19]
0000000142cde617  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cde61b  0fc2c401             cmpltps  xmm0, xmm4
0000000142cde61f  0f50c0               movmskps eax, xmm0
0000000142cde622  83f80f               cmp      eax, 0xf
0000000142cde625  7557                 jne      0x142cde67e
0000000142cde627  0f281df2e99000       movaps   xmm3, xmmword ptr [rip + 0x90e9f2]
0000000142cde62e  0f28c3               movaps   xmm0, xmm3
0000000142cde631  0f52d4               rsqrtps  xmm2, xmm4
0000000142cde634  0f59c4               mulps    xmm0, xmm4
0000000142cde637  0f28ca               movaps   xmm1, xmm2
0000000142cde63a  0f59ca               mulps    xmm1, xmm2
0000000142cde63d  0f59c8               mulps    xmm1, xmm0
0000000142cde640  0f5cd9               subps    xmm3, xmm1
0000000142cde643  0f57c9               xorps    xmm1, xmm1
0000000142cde646  0f59da               mulps    xmm3, xmm2
0000000142cde649  0f58da               addps    xmm3, xmm2
0000000142cde64c  0f59dd               mulps    xmm3, xmm5
0000000142cde64f  0f119b30010000       movups   xmmword ptr [rbx + 0x130], xmm3
0000000142cde656  f30f1086ac000000     movss    xmm0, dword ptr [rsi + 0xac]
0000000142cde65e  0f57053b312a00       xorps    xmm0, xmmword ptr [rip + 0x2a313b]
0000000142cde665  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cde669  f30f10c8             movss    xmm1, xmm0
0000000142cde66d  f30f10d9             movss    xmm3, xmm1
0000000142cde671  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cde675  0f119b30010000       movups   xmmword ptr [rbx + 0x130], xmm3
0000000142cde67c  eb0e                 jmp      0x142cde68c
0000000142cde67e  0f2805ebc57b00       movaps   xmm0, xmmword ptr [rip + 0x7bc5eb]
0000000142cde685  0f118330010000       movups   xmmword ptr [rbx + 0x130], xmm0
0000000142cde68c  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000142cde691  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000142cde696  4883c430             add      rsp, 0x30
0000000142cde69a  415f                 pop      r15
0000000142cde69c  415e                 pop      r14
0000000142cde69e  415c                 pop      r12
0000000142cde6a0  5f                   pop      rdi
0000000142cde6a1  5e                   pop      rsi
0000000142cde6a2  c3                   ret      
