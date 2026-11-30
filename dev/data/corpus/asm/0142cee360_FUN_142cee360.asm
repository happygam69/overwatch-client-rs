; 0x142cee360..0x142cee715 linear .pdata disassembly
0000000142cee360  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000142cee365  53                   push     rbx
0000000142cee366  55                   push     rbp
0000000142cee367  56                   push     rsi
0000000142cee368  57                   push     rdi
0000000142cee369  4154                 push     r12
0000000142cee36b  4155                 push     r13
0000000142cee36d  4156                 push     r14
0000000142cee36f  4157                 push     r15
0000000142cee371  4883ec58             sub      rsp, 0x58
0000000142cee375  488b01               mov      rax, qword ptr [rcx]
0000000142cee378  33ed                 xor      ebp, ebp
0000000142cee37a  488b5910             mov      rbx, qword ptr [rcx + 0x10]
0000000142cee37e  33d2                 xor      edx, edx
0000000142cee380  48637928             movsxd   rdi, dword ptr [rcx + 0x28]
0000000142cee384  4883c304             add      rbx, 4
0000000142cee388  4c8b6108             mov      r12, qword ptr [rcx + 8]
0000000142cee38c  4c8be9               mov      r13, rcx
0000000142cee38f  48637120             movsxd   rsi, dword ptr [rcx + 0x20]
0000000142cee393  4c637124             movsxd   r14, dword ptr [rcx + 0x24]
0000000142cee397  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cee39c  488b4118             mov      rax, qword ptr [rcx + 0x18]
0000000142cee3a0  48898424b8000000     mov      qword ptr [rsp + 0xb8], rax
0000000142cee3a8  89ac24a8000000       mov      dword ptr [rsp + 0xa8], ebp
0000000142cee3af  4885ff               test     rdi, rdi
0000000142cee3b2  7e2e                 jle      0x142cee3e2
0000000142cee3b4  488bc3               mov      rax, rbx
0000000142cee3b7  488bcf               mov      rcx, rdi
0000000142cee3ba  660f1f440000         nop      word ptr [rax + rax]
0000000142cee3c0  837804ff             cmp      dword ptr [rax + 4], -1
0000000142cee3c4  740b                 je       0x142cee3d1
0000000142cee3c6  8338ff               cmp      dword ptr [rax], -1
0000000142cee3c9  7504                 jne      0x142cee3cf
0000000142cee3cb  ffc5                 inc      ebp
0000000142cee3cd  eb02                 jmp      0x142cee3d1
0000000142cee3cf  ffc2                 inc      edx
0000000142cee3d1  4883c00c             add      rax, 0xc
0000000142cee3d5  4883e901             sub      rcx, 1
0000000142cee3d9  75e5                 jne      0x142cee3c0
0000000142cee3db  89ac24a8000000       mov      dword ptr [rsp + 0xa8], ebp
0000000142cee3e2  8d042a               lea      eax, [rdx + rbp]
0000000142cee3e5  4533c9               xor      r9d, r9d
0000000142cee3e8  8d0c80               lea      ecx, [rax + rax*4]
0000000142cee3eb  898424b0000000       mov      dword ptr [rsp + 0xb0], eax
0000000142cee3f2  4c8d3d07c62800       lea      r15, [rip + 0x28c607]
0000000142cee3f9  c1e103               shl      ecx, 3
0000000142cee3fc  4d8bc7               mov      r8, r15
0000000142cee3ff  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142cee404  ba10000000           mov      edx, 0x10
0000000142cee409  e8d2fafbff           call     0x142cadee0
0000000142cee40e  4863cd               movsxd   rcx, ebp
0000000142cee411  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cee416  488d5101             lea      rdx, [rcx + 1]
0000000142cee41a  488d1491             lea      rdx, [rcx + rdx*4]
0000000142cee41e  4885ff               test     rdi, rdi
0000000142cee421  7e3f                 jle      0x142cee462
0000000142cee423  488d14d0             lea      rdx, [rax + rdx*8]
0000000142cee427  488d4820             lea      rcx, [rax + 0x20]
0000000142cee42b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cee430  837b04ff             cmp      dword ptr [rbx + 4], -1
0000000142cee434  7422                 je       0x142cee458
0000000142cee436  833bff               cmp      dword ptr [rbx], -1
0000000142cee439  8b43fc               mov      eax, dword ptr [rbx - 4]
0000000142cee43c  750f                 jne      0x142cee44d
0000000142cee43e  8941f8               mov      dword ptr [rcx - 8], eax
0000000142cee441  c701ffffffff         mov      dword ptr [rcx], 0xffffffff
0000000142cee447  4883c128             add      rcx, 0x28
0000000142cee44b  eb0b                 jmp      0x142cee458
0000000142cee44d  8942f8               mov      dword ptr [rdx - 8], eax
0000000142cee450  8b03                 mov      eax, dword ptr [rbx]
0000000142cee452  8902                 mov      dword ptr [rdx], eax
0000000142cee454  4883c228             add      rdx, 0x28
0000000142cee458  4883c30c             add      rbx, 0xc
0000000142cee45c  4883ef01             sub      rdi, 1
0000000142cee460  75ce                 jne      0x142cee430
0000000142cee462  418d0c36             lea      ecx, [r14 + rsi]
0000000142cee466  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142cee46b  c1e102               shl      ecx, 2
0000000142cee46e  4533c9               xor      r9d, r9d
0000000142cee471  4d8bc7               mov      r8, r15
0000000142cee474  ba10000000           mov      edx, 0x10
0000000142cee479  e862fafbff           call     0x142cadee0
0000000142cee47e  488d1cb500000000     lea      rbx, [rsi*4]
0000000142cee486  4d8bc6               mov      r8, r14
0000000142cee489  49c1e002             shl      r8, 2
0000000142cee48d  baff000000           mov      edx, 0xff
0000000142cee492  4c8bf8               mov      r15, rax
0000000142cee495  48895c2448           mov      qword ptr [rsp + 0x48], rbx
0000000142cee49a  488d3403             lea      rsi, [rbx + rax]
0000000142cee49e  488bce               mov      rcx, rsi
0000000142cee4a1  e8aa042100           call     0x142efe950
0000000142cee4a6  48638424b0000000     movsxd   rax, dword ptr [rsp + 0xb0]
0000000142cee4ae  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cee4b3  4885c0               test     rax, rax
0000000142cee4b6  0f8e20020000         jle      0x142cee6dc
0000000142cee4bc  4c8b6c2438           mov      r13, qword ptr [rsp + 0x38]
0000000142cee4c1  0f1f4000             nop      dword ptr [rax]
0000000142cee4c5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cee4d0  4c8bc3               mov      r8, rbx
0000000142cee4d3  baff000000           mov      edx, 0xff
0000000142cee4d8  498bcf               mov      rcx, r15
0000000142cee4db  e870042100           call     0x142efe950
0000000142cee4e0  458b4518             mov      r8d, dword ptr [r13 + 0x18]
0000000142cee4e4  33db                 xor      ebx, ebx
0000000142cee4e6  33ff                 xor      edi, edi
0000000142cee4e8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cee4f0  418bc0               mov      eax, r8d
0000000142cee4f3  0f1f4000             nop      dword ptr [rax]
0000000142cee4f7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cee500  4863c8               movsxd   rcx, eax
0000000142cee503  488d04c9             lea      rax, [rcx + rcx*8]
0000000142cee507  498d1484             lea      rdx, [r12 + rax*4]
0000000142cee50b  8bc7                 mov      eax, edi
0000000142cee50d  89048e               mov      dword ptr [rsi + rcx*4], eax
0000000142cee510  ffc7                 inc      edi
0000000142cee512  486302               movsxd   rax, dword ptr [rdx]
0000000142cee515  41833c87ff           cmp      dword ptr [r15 + rax*4], -1
0000000142cee51a  498d0c87             lea      rcx, [r15 + rax*4]
0000000142cee51e  7506                 jne      0x142cee526
0000000142cee520  8bc3                 mov      eax, ebx
0000000142cee522  ffc3                 inc      ebx
0000000142cee524  8901                 mov      dword ptr [rcx], eax
0000000142cee526  8b4208               mov      eax, dword ptr [rdx + 8]
0000000142cee529  413bc0               cmp      eax, r8d
0000000142cee52c  75d2                 jne      0x142cee500
0000000142cee52e  4963c0               movsxd   rax, r8d
0000000142cee531  488d0cc0             lea      rcx, [rax + rax*8]
0000000142cee535  458b448c18           mov      r8d, dword ptr [r12 + rcx*4 + 0x18]
0000000142cee53a  4183f8ff             cmp      r8d, -1
0000000142cee53e  75b0                 jne      0x142cee4f0
0000000142cee540  8bcb                 mov      ecx, ebx
0000000142cee542  488d2db7c42800       lea      rbp, [rip + 0x28c4b7]
0000000142cee549  c1e105               shl      ecx, 5
0000000142cee54c  4c8bc5               mov      r8, rbp
0000000142cee54f  4533c9               xor      r9d, r9d
0000000142cee552  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cee557  ba10000000           mov      edx, 0x10
0000000142cee55c  e87ff9fbff           call     0x142cadee0
0000000142cee561  8d0cbf               lea      ecx, [rdi + rdi*4]
0000000142cee564  49894500             mov      qword ptr [r13], rax
0000000142cee568  c1e103               shl      ecx, 3
0000000142cee56b  4533c9               xor      r9d, r9d
0000000142cee56e  4c8bc5               mov      r8, rbp
0000000142cee571  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cee576  ba10000000           mov      edx, 0x10
0000000142cee57b  e860f9fbff           call     0x142cadee0
0000000142cee580  418b6d18             mov      ebp, dword ptr [r13 + 0x18]
0000000142cee584  4533d2               xor      r10d, r10d
0000000142cee587  41897d14             mov      dword ptr [r13 + 0x14], edi
0000000142cee58b  4533f6               xor      r14d, r14d
0000000142cee58e  33ff                 xor      edi, edi
0000000142cee590  41895d10             mov      dword ptr [r13 + 0x10], ebx
0000000142cee594  33db                 xor      ebx, ebx
0000000142cee596  49894508             mov      qword ptr [r13 + 8], rax
0000000142cee59a  660f1f440000         nop      word ptr [rax + rax]
0000000142cee5a0  4d8bde               mov      r11, r14
0000000142cee5a3  4c8d0c9b             lea      r9, [rbx + rbx*4]
0000000142cee5a7  49c1e305             shl      r11, 5
0000000142cee5ab  8bc5                 mov      eax, ebp
0000000142cee5ad  49c1e103             shl      r9, 3
0000000142cee5b1  4d8b4508             mov      r8, qword ptr [r13 + 8]
0000000142cee5b5  4898                 cdqe     
0000000142cee5b7  4d03c1               add      r8, r9
0000000142cee5ba  488d0cc0             lea      rcx, [rax + rax*8]
0000000142cee5be  4963048c             movsxd   rax, dword ptr [r12 + rcx*4]
0000000142cee5c2  498d148c             lea      rdx, [r12 + rcx*4]
0000000142cee5c6  418b0c87             mov      ecx, dword ptr [r15 + rax*4]
0000000142cee5ca  41894808             mov      dword ptr [r8 + 8], ecx
0000000142cee5ce  48634204             movsxd   rax, dword ptr [rdx + 4]
0000000142cee5d2  8b0c86               mov      ecx, dword ptr [rsi + rax*4]
0000000142cee5d5  418908               mov      dword ptr [r8], ecx
0000000142cee5d8  48634208             movsxd   rax, dword ptr [rdx + 8]
0000000142cee5dc  8b0c86               mov      ecx, dword ptr [rsi + rax*4]
0000000142cee5df  41894804             mov      dword ptr [r8 + 4], ecx
0000000142cee5e3  48634214             movsxd   rax, dword ptr [rdx + 0x14]
0000000142cee5e7  83f8ff               cmp      eax, -1
0000000142cee5ea  7502                 jne      0x142cee5ee
0000000142cee5ec  eb03                 jmp      0x142cee5f1
0000000142cee5ee  8b0486               mov      eax, dword ptr [rsi + rax*4]
0000000142cee5f1  4189400c             mov      dword ptr [r8 + 0xc], eax
0000000142cee5f5  48634218             movsxd   rax, dword ptr [rdx + 0x18]
0000000142cee5f9  83f8ff               cmp      eax, -1
0000000142cee5fc  7502                 jne      0x142cee600
0000000142cee5fe  eb03                 jmp      0x142cee603
0000000142cee600  8b0486               mov      eax, dword ptr [rsi + rax*4]
0000000142cee603  41894010             mov      dword ptr [r8 + 0x10], eax
0000000142cee607  4863421c             movsxd   rax, dword ptr [rdx + 0x1c]
0000000142cee60b  488d0c80             lea      rcx, [rax + rax*4]
0000000142cee60f  488b8424b8000000     mov      rax, qword ptr [rsp + 0xb8]
0000000142cee617  488b0488             mov      rax, qword ptr [rax + rcx*4]
0000000142cee61b  49894014             mov      qword ptr [r8 + 0x14], rax
0000000142cee61f  488b8424b8000000     mov      rax, qword ptr [rsp + 0xb8]
0000000142cee627  488b448808           mov      rax, qword ptr [rax + rcx*4 + 8]
0000000142cee62c  4989401c             mov      qword ptr [r8 + 0x1c], rax
0000000142cee630  488b8424b8000000     mov      rax, qword ptr [rsp + 0xb8]
0000000142cee638  0fb6448810           movzx    eax, byte ptr [rax + rcx*4 + 0x10]
0000000142cee63d  41884024             mov      byte ptr [r8 + 0x24], al
0000000142cee641  0fb64220             movzx    eax, byte ptr [rdx + 0x20]
0000000142cee645  41884025             mov      byte ptr [r8 + 0x25], al
0000000142cee649  4c6302               movsxd   r8, dword ptr [rdx]
0000000142cee64c  43393c87             cmp      dword ptr [r15 + r8*4], edi
0000000142cee650  7531                 jne      0x142cee683
0000000142cee652  498b4d00             mov      rcx, qword ptr [r13]
0000000142cee656  ffc7                 inc      edi
0000000142cee658  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cee65d  4903cb               add      rcx, r11
0000000142cee660  4983c320             add      r11, 0x20
0000000142cee664  49ffc6               inc      r14
0000000142cee667  49c1e005             shl      r8, 5
0000000142cee66b  410f100400           movups   xmm0, xmmword ptr [r8 + rax]
0000000142cee670  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cee673  f2410f104c0010       movsd    xmm1, qword ptr [r8 + rax + 0x10]
0000000142cee67a  f20f114910           movsd    qword ptr [rcx + 0x10], xmm1
0000000142cee67f  44895118             mov      dword ptr [rcx + 0x18], r10d
0000000142cee683  8b4208               mov      eax, dword ptr [rdx + 8]
0000000142cee686  41ffc2               inc      r10d
0000000142cee689  48ffc3               inc      rbx
0000000142cee68c  4983c128             add      r9, 0x28
0000000142cee690  3bc5                 cmp      eax, ebp
0000000142cee692  0f8519ffffff         jne      0x142cee5b1
0000000142cee698  4863c5               movsxd   rax, ebp
0000000142cee69b  488d0cc0             lea      rcx, [rax + rax*8]
0000000142cee69f  418b6c8c18           mov      ebp, dword ptr [r12 + rcx*4 + 0x18]
0000000142cee6a4  83fdff               cmp      ebp, -1
0000000142cee6a7  0f85f3feffff         jne      0x142cee5a0
0000000142cee6ad  49634518             movsxd   rax, dword ptr [r13 + 0x18]
0000000142cee6b1  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142cee6b6  8b0c86               mov      ecx, dword ptr [rsi + rax*4]
0000000142cee6b9  41894d18             mov      dword ptr [r13 + 0x18], ecx
0000000142cee6bd  4983c528             add      r13, 0x28
0000000142cee6c1  48836c243001         sub      qword ptr [rsp + 0x30], 1
0000000142cee6c7  0f8503feffff         jne      0x142cee4d0
0000000142cee6cd  8bac24a8000000       mov      ebp, dword ptr [rsp + 0xa8]
0000000142cee6d4  4c8bac24a0000000     mov      r13, qword ptr [rsp + 0xa0]
0000000142cee6dc  498b4530             mov      rax, qword ptr [r13 + 0x30]
0000000142cee6e0  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
0000000142cee6e5  488908               mov      qword ptr [rax], rcx
0000000142cee6e8  498b4530             mov      rax, qword ptr [r13 + 0x30]
0000000142cee6ec  8b8c24b0000000       mov      ecx, dword ptr [rsp + 0xb0]
0000000142cee6f3  89480c               mov      dword ptr [rax + 0xc], ecx
0000000142cee6f6  498bcf               mov      rcx, r15
0000000142cee6f9  498b4530             mov      rax, qword ptr [r13 + 0x30]
0000000142cee6fd  896808               mov      dword ptr [rax + 8], ebp
0000000142cee700  4883c458             add      rsp, 0x58
0000000142cee704  415f                 pop      r15
0000000142cee706  415e                 pop      r14
0000000142cee708  415d                 pop      r13
0000000142cee70a  415c                 pop      r12
0000000142cee70c  5f                   pop      rdi
0000000142cee70d  5e                   pop      rsi
0000000142cee70e  5d                   pop      rbp
0000000142cee70f  5b                   pop      rbx
0000000142cee710  e9ebf7fbff           jmp      0x142cadf00
