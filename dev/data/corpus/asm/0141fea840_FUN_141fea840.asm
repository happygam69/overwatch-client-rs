; 0x141fea840..0x141feab3d linear .pdata disassembly
0000000141fea840  488bc4               mov      rax, rsp
0000000141fea843  48895010             mov      qword ptr [rax + 0x10], rdx
0000000141fea847  48894808             mov      qword ptr [rax + 8], rcx
0000000141fea84b  53                   push     rbx
0000000141fea84c  56                   push     rsi
0000000141fea84d  4154                 push     r12
0000000141fea84f  4883ec60             sub      rsp, 0x60
0000000141fea853  4533d2               xor      r10d, r10d
0000000141fea856  498bd8               mov      rbx, r8
0000000141fea859  45895008             mov      dword ptr [r8 + 8], r10d
0000000141fea85d  4c8be2               mov      r12, rdx
0000000141fea860  4c8bc9               mov      r9, rcx
0000000141fea863  418bf2               mov      esi, r10d
0000000141fea866  4489942498000000     mov      dword ptr [rsp + 0x98], r10d
0000000141fea86e  44395208             cmp      dword ptr [rdx + 8], r10d
0000000141fea872  0f8ebc020000         jle      0x141feab34
0000000141fea878  488968e0             mov      qword ptr [rax - 0x20], rbp
0000000141fea87c  488978d8             mov      qword ptr [rax - 0x28], rdi
0000000141fea880  4c8968d0             mov      qword ptr [rax - 0x30], r13
0000000141fea884  4c8970c8             mov      qword ptr [rax - 0x38], r14
0000000141fea888  458bf2               mov      r14d, r10d
0000000141fea88b  4c8978c0             mov      qword ptr [rax - 0x40], r15
0000000141fea88f  4c89542420           mov      qword ptr [rsp + 0x20], r10
0000000141fea894  498b0424             mov      rax, qword ptr [r12]
0000000141fea898  4d8b0406             mov      r8, qword ptr [r14 + rax]
0000000141fea89c  4d85c0               test     r8, r8
0000000141fea89f  0f844b020000         je       0x141feaaf0
0000000141fea8a5  4183b97401000000     cmp      dword ptr [r9 + 0x174], 0
0000000141fea8ad  0f843d020000         je       0x141feaaf0
0000000141fea8b3  498bd0               mov      rdx, r8
0000000141fea8b6  498bc0               mov      rax, r8
0000000141fea8b9  48f7d0               not      rax
0000000141fea8bc  48c1e215             shl      rdx, 0x15
0000000141fea8c0  4803d0               add      rdx, rax
0000000141fea8c3  488bc2               mov      rax, rdx
0000000141fea8c6  48c1e818             shr      rax, 0x18
0000000141fea8ca  4833c2               xor      rax, rdx
0000000141fea8cd  418b9170010000       mov      edx, dword ptr [r9 + 0x170]
0000000141fea8d4  4869c809010000       imul     rcx, rax, 0x109
0000000141fea8db  488bc1               mov      rax, rcx
0000000141fea8de  48c1e80e             shr      rax, 0xe
0000000141fea8e2  4833c1               xor      rax, rcx
0000000141fea8e5  486bc815             imul     rcx, rax, 0x15
0000000141fea8e9  85d2                 test     edx, edx
0000000141fea8eb  7416                 je       0x141fea903
0000000141fea8ed  488bc1               mov      rax, rcx
0000000141fea8f0  48c1e81c             shr      rax, 0x1c
0000000141fea8f4  33c1                 xor      eax, ecx
0000000141fea8f6  69c801000080         imul     ecx, eax, 0x80000001
0000000141fea8fc  8d42ff               lea      eax, [rdx - 1]
0000000141fea8ff  23c8                 and      ecx, eax
0000000141fea901  eb03                 jmp      0x141fea906
0000000141fea903  418bca               mov      ecx, r10d
0000000141fea906  498b8178010000       mov      rax, qword ptr [r9 + 0x178]
0000000141fea90d  4d8bea               mov      r13, r10
0000000141fea910  4863c9               movsxd   rcx, ecx
0000000141fea913  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000141fea917  4885d2               test     rdx, rdx
0000000141fea91a  7418                 je       0x141fea934
0000000141fea91c  0f1f4000             nop      dword ptr [rax]
0000000141fea920  4c394218             cmp      qword ptr [rdx + 0x18], r8
0000000141fea924  740a                 je       0x141fea930
0000000141fea926  488b12               mov      rdx, qword ptr [rdx]
0000000141fea929  4885d2               test     rdx, rdx
0000000141fea92c  75f2                 jne      0x141fea920
0000000141fea92e  eb04                 jmp      0x141fea934
0000000141fea930  4c8b6a08             mov      r13, qword ptr [rdx + 8]
0000000141fea934  4d85ed               test     r13, r13
0000000141fea937  0f84b3010000         je       0x141feaaf0
0000000141fea93d  498d6d28             lea      rbp, [r13 + 0x28]
0000000141fea941  8b4308               mov      eax, dword ptr [rbx + 8]
0000000141fea944  458bfa               mov      r15d, r10d
0000000141fea947  89842490000000       mov      dword ptr [rsp + 0x90], eax
0000000141fea94e  66453b5524           cmp      r10w, word ptr [r13 + 0x24]
0000000141fea953  0f8314010000         jae      0x141feaa6d
0000000141fea959  0f1f8000000000       nop      dword ptr [rax]
0000000141fea960  488b4d10             mov      rcx, qword ptr [rbp + 0x10]
0000000141fea964  e8d715feff           call     0x141fcbf40
0000000141fea969  84c0                 test     al, al
0000000141fea96b  0f84c9000000         je       0x141feaa3a
0000000141fea971  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000141fea974  8b7b08               mov      edi, dword ptr [rbx + 8]
0000000141fea977  03c9                 add      ecx, ecx
0000000141fea979  d1f9                 sar      ecx, 1
0000000141fea97b  ffc7                 inc      edi
0000000141fea97d  3bf9                 cmp      edi, ecx
0000000141fea97f  0f8e96000000         jle      0x141feaa1b
0000000141fea985  85c9                 test     ecx, ecx
0000000141fea987  740d                 je       0x141fea996
0000000141fea989  8bc1                 mov      eax, ecx
0000000141fea98b  d1f8                 sar      eax, 1
0000000141fea98d  03c8                 add      ecx, eax
0000000141fea98f  3bcf                 cmp      ecx, edi
0000000141fea991  0f4ccf               cmovl    ecx, edi
0000000141fea994  8bf9                 mov      edi, ecx
0000000141fea996  8bd7                 mov      edx, edi
0000000141fea998  488d0d7973a101       lea      rcx, [rip + 0x1a17379]
0000000141fea99f  c1e205               shl      edx, 5
0000000141fea9a2  41b801000000         mov      r8d, 1
0000000141fea9a8  e8e38ac3ff           call     0x141c23490
0000000141fea9ad  4533d2               xor      r10d, r10d
0000000141fea9b0  4885c0               test     rax, rax
0000000141fea9b3  418bf2               mov      esi, r10d
0000000141fea9b6  0f45f7               cmovne   esi, edi
0000000141fea9b9  7405                 je       0x141fea9c0
0000000141fea9bb  418bfa               mov      edi, r10d
0000000141fea9be  eb13                 jmp      0x141fea9d3
0000000141fea9c0  8b7b0c               mov      edi, dword ptr [rbx + 0xc]
0000000141fea9c3  488b03               mov      rax, qword ptr [rbx]
0000000141fea9c6  8d343f               lea      esi, [rdi + rdi]
0000000141fea9c9  c1ef1f               shr      edi, 0x1f
0000000141fea9cc  d1fe                 sar      esi, 1
0000000141fea9ce  4885c0               test     rax, rax
0000000141fea9d1  746a                 je       0x141feaa3d
0000000141fea9d3  448b7308             mov      r14d, dword ptr [rbx + 8]
0000000141fea9d7  488bc8               mov      rcx, rax
0000000141fea9da  488b13               mov      rdx, qword ptr [rbx]
0000000141fea9dd  413bf6               cmp      esi, r14d
0000000141fea9e0  440f4cf6             cmovl    r14d, esi
0000000141fea9e4  4d63c6               movsxd   r8, r14d
0000000141fea9e7  49c1e005             shl      r8, 5
0000000141fea9eb  e8c038f100           call     0x142efe2b0
0000000141fea9f0  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000141fea9f4  4c8be0               mov      r12, rax
0000000141fea9f7  7c0f                 jl       0x141feaa08
0000000141fea9f9  488b13               mov      rdx, qword ptr [rbx]
0000000141fea9fc  488d0d1573a101       lea      rcx, [rip + 0x1a17315]
0000000141feaa03  e888d758fe           call     0x140578190
0000000141feaa08  c1e71f               shl      edi, 0x1f
0000000141feaa0b  0fbaf61f             btr      esi, 0x1f
0000000141feaa0f  0bfe                 or       edi, esi
0000000141feaa11  4c8923               mov      qword ptr [rbx], r12
0000000141feaa14  897b0c               mov      dword ptr [rbx + 0xc], edi
0000000141feaa17  44897308             mov      dword ptr [rbx + 8], r14d
0000000141feaa1b  48634b08             movsxd   rcx, dword ptr [rbx + 8]
0000000141feaa1f  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000141feaa23  488b03               mov      rax, qword ptr [rbx]
0000000141feaa26  48c1e105             shl      rcx, 5
0000000141feaa2a  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000141feaa2e  0f104d10             movups   xmm1, xmmword ptr [rbp + 0x10]
0000000141feaa32  0f114c0110           movups   xmmword ptr [rcx + rax + 0x10], xmm1
0000000141feaa37  ff4308               inc      dword ptr [rbx + 8]
0000000141feaa3a  4533d2               xor      r10d, r10d
0000000141feaa3d  410fb74524           movzx    eax, word ptr [r13 + 0x24]
0000000141feaa42  41ffc7               inc      r15d
0000000141feaa45  4883c520             add      rbp, 0x20
0000000141feaa49  443bf8               cmp      r15d, eax
0000000141feaa4c  0f8c0effffff         jl       0x141fea960
0000000141feaa52  8b842490000000       mov      eax, dword ptr [rsp + 0x90]
0000000141feaa59  8bb42498000000       mov      esi, dword ptr [rsp + 0x98]
0000000141feaa60  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000141feaa65  4c8ba42488000000     mov      r12, qword ptr [rsp + 0x88]
0000000141feaa6d  4863f8               movsxd   rdi, eax
0000000141feaa70  85c0                 test     eax, eax
0000000141feaa72  7e7c                 jle      0x141feaaf0
0000000141feaa74  4d8bca               mov      r9, r10
0000000141feaa77  4c8bdf               mov      r11, rdi
0000000141feaa7a  660f1f440000         nop      word ptr [rax + rax]
0000000141feaa80  448bc0               mov      r8d, eax
0000000141feaa83  3b4308               cmp      eax, dword ptr [rbx + 8]
0000000141feaa86  7d5e                 jge      0x141feaae6
0000000141feaa88  488bd7               mov      rdx, rdi
0000000141feaa8b  48c1e205             shl      rdx, 5
0000000141feaa8f  90                   nop      
0000000141feaa90  488b03               mov      rax, qword ptr [rbx]
0000000141feaa93  4e8d1408             lea      r10, [rax + r9]
0000000141feaa97  488d0c10             lea      rcx, [rax + rdx]
0000000141feaa9b  488b0410             mov      rax, qword ptr [rax + rdx]
0000000141feaa9f  49394208             cmp      qword ptr [r10 + 8], rax
0000000141feaaa3  752d                 jne      0x141feaad2
0000000141feaaa5  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000141feaaa8  4189421c             mov      dword ptr [r10 + 0x1c], eax
0000000141feaaac  488b0b               mov      rcx, qword ptr [rbx]
0000000141feaaaf  488b441108           mov      rax, qword ptr [rcx + rdx + 8]
0000000141feaab4  4a89440908           mov      qword ptr [rcx + r9 + 8], rax
0000000141feaab9  488b0b               mov      rcx, qword ptr [rbx]
0000000141feaabc  8b441118             mov      eax, dword ptr [rcx + rdx + 0x18]
0000000141feaac0  4289440918           mov      dword ptr [rcx + r9 + 0x18], eax
0000000141feaac5  488b0b               mov      rcx, qword ptr [rbx]
0000000141feaac8  488b441110           mov      rax, qword ptr [rcx + rdx + 0x10]
0000000141feaacd  4a89440910           mov      qword ptr [rcx + r9 + 0x10], rax
0000000141feaad2  41ffc0               inc      r8d
0000000141feaad5  4883c220             add      rdx, 0x20
0000000141feaad9  443b4308             cmp      r8d, dword ptr [rbx + 8]
0000000141feaadd  7cb1                 jl       0x141feaa90
0000000141feaadf  8b842490000000       mov      eax, dword ptr [rsp + 0x90]
0000000141feaae6  4983c120             add      r9, 0x20
0000000141feaaea  4983eb01             sub      r11, 1
0000000141feaaee  7590                 jne      0x141feaa80
0000000141feaaf0  4c8b8c2480000000     mov      r9, qword ptr [rsp + 0x80]
0000000141feaaf8  ffc6                 inc      esi
0000000141feaafa  4983c608             add      r14, 8
0000000141feaafe  89b42498000000       mov      dword ptr [rsp + 0x98], esi
0000000141feab05  41ba00000000         mov      r10d, 0
0000000141feab0b  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000141feab10  413b742408           cmp      esi, dword ptr [r12 + 8]
0000000141feab15  0f8c79fdffff         jl       0x141fea894
0000000141feab1b  4c8b7c2438           mov      r15, qword ptr [rsp + 0x38]
0000000141feab20  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000141feab25  4c8b6c2448           mov      r13, qword ptr [rsp + 0x48]
0000000141feab2a  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000141feab2f  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000141feab34  4883c460             add      rsp, 0x60
0000000141feab38  415c                 pop      r12
0000000141feab3a  5e                   pop      rsi
0000000141feab3b  5b                   pop      rbx
0000000141feab3c  c3                   ret      
