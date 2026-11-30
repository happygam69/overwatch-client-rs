; 0x141fe9030..0x141fe924f linear .pdata disassembly
0000000141fe9030  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141fe9035  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000141fe903a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000141fe903f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141fe9044  4156                 push     r14
0000000141fe9046  4883ec20             sub      rsp, 0x20
0000000141fe904a  488b29               mov      rbp, qword ptr [rcx]
0000000141fe904d  488bc2               mov      rax, rdx
0000000141fe9050  488d5120             lea      rdx, [rcx + 0x20]
0000000141fe9054  4c894108             mov      qword ptr [rcx + 8], r8
0000000141fe9058  488bd9               mov      rbx, rcx
0000000141fe905b  48c7815c020000f4010000 mov      qword ptr [rcx + 0x25c], 0x1f4
0000000141fe9066  4533f6               xor      r14d, r14d
0000000141fe9069  488902               mov      qword ptr [rdx], rax
0000000141fe906c  4489b158020000       mov      dword ptr [rcx + 0x258], r14d
0000000141fe9073  498bf0               mov      rsi, r8
0000000141fe9076  488d4d78             lea      rcx, [rbp + 0x78]
0000000141fe907a  bf64000000           mov      edi, 0x64
0000000141fe907f  e8fcfa61fe           call     0x140608b80
0000000141fe9084  4885c0               test     rax, rax
0000000141fe9087  740c                 je       0x141fe9095
0000000141fe9089  8b5014               mov      edx, dword ptr [rax + 0x14]
0000000141fe908c  89935c020000         mov      dword ptr [rbx + 0x25c], edx
0000000141fe9092  8b7818               mov      edi, dword ptr [rax + 0x18]
0000000141fe9095  4885f6               test     rsi, rsi
0000000141fe9098  0f84e8000000         je       0x141fe9186
0000000141fe909e  4c8d4310             lea      r8, [rbx + 0x10]
0000000141fe90a2  488bd6               mov      rdx, rsi
0000000141fe90a5  488bcd               mov      rcx, rbp
0000000141fe90a8  e893170000           call     0x141fea840
0000000141fe90ad  488b7308             mov      rsi, qword ptr [rbx + 8]
0000000141fe90b1  458bce               mov      r9d, r14d
0000000141fe90b4  44397608             cmp      dword ptr [rsi + 8], r14d
0000000141fe90b8  0f8ec8000000         jle      0x141fe9186
0000000141fe90be  4c8b1b               mov      r11, qword ptr [rbx]
0000000141fe90c1  4d8bd6               mov      r10, r14
0000000141fe90c4  0f1f4000             nop      dword ptr [rax]
0000000141fe90c8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141fe90d0  4539b374010000       cmp      dword ptr [r11 + 0x174], r14d
0000000141fe90d7  0f8498000000         je       0x141fe9175
0000000141fe90dd  488b06               mov      rax, qword ptr [rsi]
0000000141fe90e0  4d8b0402             mov      r8, qword ptr [r10 + rax]
0000000141fe90e4  498bd0               mov      rdx, r8
0000000141fe90e7  498bc0               mov      rax, r8
0000000141fe90ea  48f7d0               not      rax
0000000141fe90ed  48c1e215             shl      rdx, 0x15
0000000141fe90f1  4803d0               add      rdx, rax
0000000141fe90f4  488bc2               mov      rax, rdx
0000000141fe90f7  48c1e818             shr      rax, 0x18
0000000141fe90fb  4833c2               xor      rax, rdx
0000000141fe90fe  418b9370010000       mov      edx, dword ptr [r11 + 0x170]
0000000141fe9105  4869c809010000       imul     rcx, rax, 0x109
0000000141fe910c  488bc1               mov      rax, rcx
0000000141fe910f  48c1e80e             shr      rax, 0xe
0000000141fe9113  4833c1               xor      rax, rcx
0000000141fe9116  486bc815             imul     rcx, rax, 0x15
0000000141fe911a  85d2                 test     edx, edx
0000000141fe911c  7416                 je       0x141fe9134
0000000141fe911e  488bc1               mov      rax, rcx
0000000141fe9121  48c1e81c             shr      rax, 0x1c
0000000141fe9125  33c1                 xor      eax, ecx
0000000141fe9127  69c801000080         imul     ecx, eax, 0x80000001
0000000141fe912d  8d42ff               lea      eax, [rdx - 1]
0000000141fe9130  23c8                 and      ecx, eax
0000000141fe9132  eb03                 jmp      0x141fe9137
0000000141fe9134  418bce               mov      ecx, r14d
0000000141fe9137  498b8378010000       mov      rax, qword ptr [r11 + 0x178]
0000000141fe913e  4863c9               movsxd   rcx, ecx
0000000141fe9141  488b04c8             mov      rax, qword ptr [rax + rcx*8]
0000000141fe9145  4885c0               test     rax, rax
0000000141fe9148  742b                 je       0x141fe9175
0000000141fe914a  660f1f440000         nop      word ptr [rax + rax]
0000000141fe9150  4c394018             cmp      qword ptr [rax + 0x18], r8
0000000141fe9154  740a                 je       0x141fe9160
0000000141fe9156  488b00               mov      rax, qword ptr [rax]
0000000141fe9159  4885c0               test     rax, rax
0000000141fe915c  75f2                 jne      0x141fe9150
0000000141fe915e  eb15                 jmp      0x141fe9175
0000000141fe9160  488b4808             mov      rcx, qword ptr [rax + 8]
0000000141fe9164  4885c9               test     rcx, rcx
0000000141fe9167  740c                 je       0x141fe9175
0000000141fe9169  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000141fe916c  01835c020000         add      dword ptr [rbx + 0x25c], eax
0000000141fe9172  037920               add      edi, dword ptr [rcx + 0x20]
0000000141fe9175  41ffc1               inc      r9d
0000000141fe9178  4983c208             add      r10, 8
0000000141fe917c  443b4e08             cmp      r9d, dword ptr [rsi + 8]
0000000141fe9180  0f8c4affffff         jl       0x141fe90d0
0000000141fe9186  8b935c020000         mov      edx, dword ptr [rbx + 0x25c]
0000000141fe918c  488d4b40             lea      rcx, [rbx + 0x40]
0000000141fe9190  e87bec85fe           call     0x140847e10
0000000141fe9195  8d4707               lea      eax, [rdi + 7]
0000000141fe9198  44897374             mov      dword ptr [rbx + 0x74], r14d
0000000141fe919c  99                   cdq      
0000000141fe919d  66c743680801         mov      word ptr [rbx + 0x68], 0x108
0000000141fe91a3  83e207               and      edx, 7
0000000141fe91a6  41b801000000         mov      r8d, 1
0000000141fe91ac  03c2                 add      eax, edx
0000000141fe91ae  c1f803               sar      eax, 3
0000000141fe91b1  ffc8                 dec      eax
0000000141fe91b3  8bc8                 mov      ecx, eax
0000000141fe91b5  d1e9                 shr      ecx, 1
0000000141fe91b7  0bc8                 or       ecx, eax
0000000141fe91b9  8bc1                 mov      eax, ecx
0000000141fe91bb  c1e802               shr      eax, 2
0000000141fe91be  0bc1                 or       eax, ecx
0000000141fe91c0  8bc8                 mov      ecx, eax
0000000141fe91c2  c1e904               shr      ecx, 4
0000000141fe91c5  0bc8                 or       ecx, eax
0000000141fe91c7  8bd1                 mov      edx, ecx
0000000141fe91c9  c1ea08               shr      edx, 8
0000000141fe91cc  0bd1                 or       edx, ecx
0000000141fe91ce  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000141fe91d5  8bc2                 mov      eax, edx
0000000141fe91d7  48898b80000000       mov      qword ptr [rbx + 0x80], rcx
0000000141fe91de  c1e810               shr      eax, 0x10
0000000141fe91e1  0bd0                 or       edx, eax
0000000141fe91e3  b800010000           mov      eax, 0x100
0000000141fe91e8  ffc2                 inc      edx
0000000141fe91ea  3bd0                 cmp      edx, eax
0000000141fe91ec  0f4cd0               cmovl    edx, eax
0000000141fe91ef  895370               mov      dword ptr [rbx + 0x70], edx
0000000141fe91f2  488b01               mov      rax, qword ptr [rcx]
0000000141fe91f5  8d14d500000000       lea      edx, [rdx*8]
0000000141fe91fc  ff5030               call     qword ptr [rax + 0x30]
0000000141fe91ff  48894378             mov      qword ptr [rbx + 0x78], rax
0000000141fe9203  4885c0               test     rax, rax
0000000141fe9206  742c                 je       0x141fe9234
0000000141fe9208  418bce               mov      ecx, r14d
0000000141fe920b  44397370             cmp      dword ptr [rbx + 0x70], r14d
0000000141fe920f  7e23                 jle      0x141fe9234
0000000141fe9211  498bd6               mov      rdx, r14
0000000141fe9214  0f1f4000             nop      dword ptr [rax]
0000000141fe9218  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141fe9220  488b4378             mov      rax, qword ptr [rbx + 0x78]
0000000141fe9224  488d5208             lea      rdx, [rdx + 8]
0000000141fe9228  ffc1                 inc      ecx
0000000141fe922a  4c897402f8           mov      qword ptr [rdx + rax - 8], r14
0000000141fe922f  3b4b70               cmp      ecx, dword ptr [rbx + 0x70]
0000000141fe9232  7cec                 jl       0x141fe9220
0000000141fe9234  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141fe9239  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000141fe923e  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000141fe9243  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000141fe9248  4883c420             add      rsp, 0x20
0000000141fe924c  415e                 pop      r14
0000000141fe924e  c3                   ret      
