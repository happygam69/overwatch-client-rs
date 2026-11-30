; 0x142cfcfc0..0x142cfd105 linear .pdata disassembly
0000000142cfcfc0  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cfcfc5  4156                 push     r14
0000000142cfcfc7  4883ec30             sub      rsp, 0x30
0000000142cfcfcb  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000142cfcfcf  4c8d7110             lea      r14, [rcx + 0x10]
0000000142cfcfd3  488bd9               mov      rbx, rcx
0000000142cfcfd6  4885c0               test     rax, rax
0000000142cfcfd9  0f8514010000         jne      0x142cfd0f3
0000000142cfcfdf  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000142cfcfe2  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142cfcfe7  488d2d12da2700       lea      rbp, [rip + 0x27da12]
0000000142cfcfee  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cfcff3  394b08               cmp      dword ptr [rbx + 8], ecx
0000000142cfcff6  755a                 jne      0x142cfd052
0000000142cfcff8  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142cfcffd  b808000000           mov      eax, 8
0000000142cfd002  8bf1                 mov      esi, ecx
0000000142cfd004  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cfd009  d1fe                 sar      esi, 1
0000000142cfd00b  4c8bc5               mov      r8, rbp
0000000142cfd00e  03f1                 add      esi, ecx
0000000142cfd010  ba10000000           mov      edx, 0x10
0000000142cfd015  3bf0                 cmp      esi, eax
0000000142cfd017  0f4cf0               cmovl    esi, eax
0000000142cfd01a  4533c9               xor      r9d, r9d
0000000142cfd01d  8d0cf500000000       lea      ecx, [rsi*8]
0000000142cfd024  e8b70efbff           call     0x142cadee0
0000000142cfd029  4c63430c             movsxd   r8, dword ptr [rbx + 0xc]
0000000142cfd02d  488bc8               mov      rcx, rax
0000000142cfd030  488b13               mov      rdx, qword ptr [rbx]
0000000142cfd033  488bf8               mov      rdi, rax
0000000142cfd036  49c1e003             shl      r8, 3
0000000142cfd03a  e871122000           call     0x142efe2b0
0000000142cfd03f  488b0b               mov      rcx, qword ptr [rbx]
0000000142cfd042  e8b90efbff           call     0x142cadf00
0000000142cfd047  89730c               mov      dword ptr [rbx + 0xc], esi
0000000142cfd04a  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cfd04f  48893b               mov      qword ptr [rbx], rdi
0000000142cfd052  4c634b08             movsxd   r9, dword ptr [rbx + 8]
0000000142cfd056  4c8bc5               mov      r8, rbp
0000000142cfd059  488b03               mov      rax, qword ptr [rbx]
0000000142cfd05c  ba10000000           mov      edx, 0x10
0000000142cfd061  8b4b1c               mov      ecx, dword ptr [rbx + 0x1c]
0000000142cfd064  0faf4b18             imul     ecx, dword ptr [rbx + 0x18]
0000000142cfd068  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cfd06d  4a8d3cc8             lea      rdi, [rax + r9*8]
0000000142cfd071  418d4101             lea      eax, [r9 + 1]
0000000142cfd075  4533c9               xor      r9d, r9d
0000000142cfd078  894308               mov      dword ptr [rbx + 8], eax
0000000142cfd07b  e8600efbff           call     0x142cadee0
0000000142cfd080  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cfd085  4533d2               xor      r10d, r10d
0000000142cfd088  488907               mov      qword ptr [rdi], rax
0000000142cfd08b  8b4b1c               mov      ecx, dword ptr [rbx + 0x1c]
0000000142cfd08e  8d41ff               lea      eax, [rcx - 1]
0000000142cfd091  85c0                 test     eax, eax
0000000142cfd093  7e3e                 jle      0x142cfd0d3
0000000142cfd095  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cfd0a0  8b5318               mov      edx, dword ptr [rbx + 0x18]
0000000142cfd0a3  458d4201             lea      r8d, [r10 + 1]
0000000142cfd0a7  4c8b0f               mov      r9, qword ptr [rdi]
0000000142cfd0aa  418bc0               mov      eax, r8d
0000000142cfd0ad  0fafc2               imul     eax, edx
0000000142cfd0b0  410fafd2             imul     edx, r10d
0000000142cfd0b4  458bd0               mov      r10d, r8d
0000000142cfd0b7  4863c8               movsxd   rcx, eax
0000000142cfd0ba  4903c9               add      rcx, r9
0000000142cfd0bd  4863c2               movsxd   rax, edx
0000000142cfd0c0  4a890c08             mov      qword ptr [rax + r9], rcx
0000000142cfd0c4  8b4b1c               mov      ecx, dword ptr [rbx + 0x1c]
0000000142cfd0c7  8d41ff               lea      eax, [rcx - 1]
0000000142cfd0ca  443bc0               cmp      r8d, eax
0000000142cfd0cd  7cd1                 jl       0x142cfd0a0
0000000142cfd0cf  4c8d7310             lea      r14, [rbx + 0x10]
0000000142cfd0d3  8d41ff               lea      eax, [rcx - 1]
0000000142cfd0d6  0faf4318             imul     eax, dword ptr [rbx + 0x18]
0000000142cfd0da  4863c8               movsxd   rcx, eax
0000000142cfd0dd  488b07               mov      rax, qword ptr [rdi]
0000000142cfd0e0  48c7040100000000     mov      qword ptr [rcx + rax], 0
0000000142cfd0e8  488b07               mov      rax, qword ptr [rdi]
0000000142cfd0eb  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142cfd0f0  498906               mov      qword ptr [r14], rax
0000000142cfd0f3  488b08               mov      rcx, qword ptr [rax]
0000000142cfd0f6  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000142cfd0fb  49890e               mov      qword ptr [r14], rcx
0000000142cfd0fe  4883c430             add      rsp, 0x30
0000000142cfd102  415e                 pop      r14
0000000142cfd104  c3                   ret      
