; 0x140cab870..0x140cabbac linear .pdata disassembly
0000000140cab870  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab875  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cab87a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cab87f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cab884  4156                 push     r14
0000000140cab886  4881ec80000000       sub      rsp, 0x80
0000000140cab88d  8bb1542c0100         mov      esi, dword ptr [rcx + 0x12c54]
0000000140cab893  4533f6               xor      r14d, r14d
0000000140cab896  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000140cab89b  0f57c0               xorps    xmm0, xmm0
0000000140cab89e  0f28f2               movaps   xmm6, xmm2
0000000140cab8a1  488bea               mov      rbp, rdx
0000000140cab8a4  4c8bd1               mov      r10, rcx
0000000140cab8a7  458bc6               mov      r8d, r14d
0000000140cab8aa  458bce               mov      r9d, r14d
0000000140cab8ad  418bfe               mov      edi, r14d
0000000140cab8b0  418bde               mov      ebx, r14d
0000000140cab8b3  f2480f2a054c65bc02   cvtsi2sd xmm0, qword ptr [rip + 0x2bc654c]
0000000140cab8bc  f20f590564c62d02     mulsd    xmm0, qword ptr [rip + 0x22dc664]
0000000140cab8c4  f20f5cf0             subsd    xmm6, xmm0
0000000140cab8c8  85f6                 test     esi, esi
0000000140cab8ca  0f84b7020000         je       0x140cabb87
0000000140cab8d0  418bd6               mov      edx, r14d
0000000140cab8d3  0f8eae020000         jle      0x140cabb87
0000000140cab8d9  0f1f8000000000       nop      dword ptr [rax]
0000000140cab8e0  85f6                 test     esi, esi
0000000140cab8e2  7505                 jne      0x140cab8e9
0000000140cab8e4  498bc6               mov      rax, r14
0000000140cab8e7  eb30                 jmp      0x140cab919
0000000140cab8e9  418b82502c0100       mov      eax, dword ptr [r10 + 0x12c50]
0000000140cab8f0  2bc2                 sub      eax, edx
0000000140cab8f2  7912                 jns      0x140cab906
0000000140cab8f4  418b8a402c0100       mov      ecx, dword ptr [r10 + 0x12c40]
0000000140cab8fb  3bf1                 cmp      esi, ecx
0000000140cab8fd  7d05                 jge      0x140cab904
0000000140cab8ff  498bc6               mov      rax, r14
0000000140cab902  eb15                 jmp      0x140cab919
0000000140cab904  03c1                 add      eax, ecx
0000000140cab906  4898                 cdqe     
0000000140cab908  488d0440             lea      rax, [rax + rax*2]
0000000140cab90c  48c1e004             shl      rax, 4
0000000140cab910  480540200100         add      rax, 0x12040
0000000140cab916  4903c2               add      rax, r10
0000000140cab919  f20f104020           movsd    xmm0, qword ptr [rax + 0x20]
0000000140cab91e  660f2fc2             comisd   xmm0, xmm2
0000000140cab922  4c0f43c8             cmovae   r9, rax
0000000140cab926  7707                 ja       0x140cab92f
0000000140cab928  4d85c0               test     r8, r8
0000000140cab92b  4c0f44c0             cmove    r8, rax
0000000140cab92f  660f2fc6             comisd   xmm0, xmm6
0000000140cab933  480f43d8             cmovae   rbx, rax
0000000140cab937  7608                 jbe      0x140cab941
0000000140cab939  ffc2                 inc      edx
0000000140cab93b  3bd6                 cmp      edx, esi
0000000140cab93d  7ca1                 jl       0x140cab8e0
0000000140cab93f  eb03                 jmp      0x140cab944
0000000140cab941  488bf8               mov      rdi, rax
0000000140cab944  4d85c0               test     r8, r8
0000000140cab947  7411                 je       0x140cab95a
0000000140cab949  4d85c9               test     r9, r9
0000000140cab94c  740c                 je       0x140cab95a
0000000140cab94e  418b4128             mov      eax, dword ptr [r9 + 0x28]
0000000140cab952  41394028             cmp      dword ptr [r8 + 0x28], eax
0000000140cab956  4d0f45ce             cmovne   r9, r14
0000000140cab95a  4885ff               test     rdi, rdi
0000000140cab95d  740f                 je       0x140cab96e
0000000140cab95f  4885db               test     rbx, rbx
0000000140cab962  740a                 je       0x140cab96e
0000000140cab964  8b4328               mov      eax, dword ptr [rbx + 0x28]
0000000140cab967  394728               cmp      dword ptr [rdi + 0x28], eax
0000000140cab96a  490f45de             cmovne   rbx, r14
0000000140cab96e  4d85c0               test     r8, r8
0000000140cab971  7509                 jne      0x140cab97c
0000000140cab973  4d85c9               test     r9, r9
0000000140cab976  0f840b020000         je       0x140cabb87
0000000140cab97c  4885ff               test     rdi, rdi
0000000140cab97f  7509                 jne      0x140cab98a
0000000140cab981  4885db               test     rbx, rbx
0000000140cab984  0f84fd010000         je       0x140cabb87
0000000140cab98a  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000140cab98f  4d85c0               test     r8, r8
0000000140cab992  7505                 jne      0x140cab999
0000000140cab994  4d8bc1               mov      r8, r9
0000000140cab997  eb07                 jmp      0x140cab9a0
0000000140cab999  4d85c9               test     r9, r9
0000000140cab99c  4d0f44c8             cmove    r9, r8
0000000140cab9a0  4885ff               test     rdi, rdi
0000000140cab9a3  7505                 jne      0x140cab9aa
0000000140cab9a5  488bfb               mov      rdi, rbx
0000000140cab9a8  eb07                 jmp      0x140cab9b1
0000000140cab9aa  4885db               test     rbx, rbx
0000000140cab9ad  480f44df             cmove    rbx, rdi
0000000140cab9b1  f30f103d2bf12c02     movss    xmm7, dword ptr [rip + 0x22cf12b]
0000000140cab9b9  4d3bc1               cmp      r8, r9
0000000140cab9bc  7515                 jne      0x140cab9d3
0000000140cab9be  410f1000             movups   xmm0, xmmword ptr [r8]
0000000140cab9c2  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cab9c7  410f106810           movups   xmm5, xmmword ptr [r8 + 0x10]
0000000140cab9cc  0f296c2420           movaps   xmmword ptr [rsp + 0x20], xmm5
0000000140cab9d1  eb6e                 jmp      0x140caba41
0000000140cab9d3  f2410f105820         movsd    xmm3, qword ptr [r8 + 0x20]
0000000140cab9d9  f2410f104920         movsd    xmm1, qword ptr [r9 + 0x20]
0000000140cab9df  0f28c3               movaps   xmm0, xmm3
0000000140cab9e2  f20f5cc1             subsd    xmm0, xmm1
0000000140cab9e6  0f5405e3a62d02       andps    xmm0, xmmword ptr [rip + 0x22da6e3]
0000000140cab9ed  660f2f0513a43902     comisd   xmm0, xmmword ptr [rip + 0x239a413]
0000000140cab9f5  7705                 ja       0x140cab9fc
0000000140cab9f7  0f28cf               movaps   xmm1, xmm7
0000000140cab9fa  eb13                 jmp      0x140caba0f
0000000140cab9fc  f20f5ccb             subsd    xmm1, xmm3
0000000140caba00  f20f5cd3             subsd    xmm2, xmm3
0000000140caba04  f20f5ed1             divsd    xmm2, xmm1
0000000140caba08  0f57c9               xorps    xmm1, xmm1
0000000140caba0b  f20f5aca             cvtsd2ss xmm1, xmm2
0000000140caba0f  410f1019             movups   xmm3, xmmword ptr [r9]
0000000140caba13  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140caba18  410f5c18             subps    xmm3, xmmword ptr [r8]
0000000140caba1c  0f28c1               movaps   xmm0, xmm1
0000000140caba1f  4983c110             add      r9, 0x10
0000000140caba23  0fc6c000             shufps   xmm0, xmm0, 0
0000000140caba27  0f59d8               mulps    xmm3, xmm0
0000000140caba2a  410f5818             addps    xmm3, xmmword ptr [r8]
0000000140caba2e  4983c010             add      r8, 0x10
0000000140caba32  0f295c2430           movaps   xmmword ptr [rsp + 0x30], xmm3
0000000140caba37  e80490fb00           call     0x141c64a40
0000000140caba3c  0f286c2420           movaps   xmm5, xmmword ptr [rsp + 0x20]
0000000140caba41  483bfb               cmp      rdi, rbx
0000000140caba44  7513                 jne      0x140caba59
0000000140caba46  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000140caba49  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140caba4e  0f107710             movups   xmm6, xmmword ptr [rdi + 0x10]
0000000140caba52  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140caba57  eb71                 jmp      0x140cabaca
0000000140caba59  f20f105720           movsd    xmm2, qword ptr [rdi + 0x20]
0000000140caba5e  f20f104b20           movsd    xmm1, qword ptr [rbx + 0x20]
0000000140caba63  0f28c2               movaps   xmm0, xmm2
0000000140caba66  f20f5cc1             subsd    xmm0, xmm1
0000000140caba6a  0f54055fa62d02       andps    xmm0, xmmword ptr [rip + 0x22da65f]
0000000140caba71  660f2f058fa33902     comisd   xmm0, xmmword ptr [rip + 0x239a38f]
0000000140caba79  7613                 jbe      0x140caba8e
0000000140caba7b  f20f5cf2             subsd    xmm6, xmm2
0000000140caba7f  0f57ff               xorps    xmm7, xmm7
0000000140caba82  f20f5cca             subsd    xmm1, xmm2
0000000140caba86  f20f5ef1             divsd    xmm6, xmm1
0000000140caba8a  f20f5afe             cvtsd2ss xmm7, xmm6
0000000140caba8e  0f101b               movups   xmm3, xmmword ptr [rbx]
0000000140caba91  4c8d4b10             lea      r9, [rbx + 0x10]
0000000140caba95  0f5c1f               subps    xmm3, xmmword ptr [rdi]
0000000140caba98  0f28c7               movaps   xmm0, xmm7
0000000140caba9b  4c8d4710             lea      r8, [rdi + 0x10]
0000000140caba9f  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cabaa3  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140cabaa8  0f28cf               movaps   xmm1, xmm7
0000000140cabaab  0f59d8               mulps    xmm3, xmm0
0000000140cabaae  0f581f               addps    xmm3, xmmword ptr [rdi]
0000000140cabab1  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000140cabab6  e8858ffb00           call     0x141c64a40
0000000140cababb  0f286c2420           movaps   xmm5, xmmword ptr [rsp + 0x20]
0000000140cabac0  0f28442450           movaps   xmm0, xmmword ptr [rsp + 0x50]
0000000140cabac5  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cabaca  0f105d00             movups   xmm3, xmmword ptr [rbp]
0000000140cabace  0f28d6               movaps   xmm2, xmm6
0000000140cabad1  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000140cabad6  0f5cd8               subps    xmm3, xmm0
0000000140cabad9  0fc6d6c9             shufps   xmm2, xmm6, 0xc9
0000000140cabadd  b001                 mov      al, 1
0000000140cabadf  0fc6f6d2             shufps   xmm6, xmm6, 0xd2
0000000140cabae3  0f28cb               movaps   xmm1, xmm3
0000000140cabae6  0f28c3               movaps   xmm0, xmm3
0000000140cabae9  0fc6c3d2             shufps   xmm0, xmm3, 0xd2
0000000140cabaed  0f59c2               mulps    xmm0, xmm2
0000000140cabaf0  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000140cabaf4  0f59ce               mulps    xmm1, xmm6
0000000140cabaf7  0f5cc8               subps    xmm1, xmm0
0000000140cabafa  f30f1044244c         movss    xmm0, dword ptr [rsp + 0x4c]
0000000140cabb00  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cabb04  0f59c3               mulps    xmm0, xmm3
0000000140cabb07  0f58c8               addps    xmm1, xmm0
0000000140cabb0a  0f28e1               movaps   xmm4, xmm1
0000000140cabb0d  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000140cabb11  0fc6c9d2             shufps   xmm1, xmm1, 0xd2
0000000140cabb15  0f59ca               mulps    xmm1, xmm2
0000000140cabb18  0f28d5               movaps   xmm2, xmm5
0000000140cabb1b  0f59e6               mulps    xmm4, xmm6
0000000140cabb1e  0fc6d5d2             shufps   xmm2, xmm5, 0xd2
0000000140cabb22  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000140cabb26  0f5ce1               subps    xmm4, xmm1
0000000140cabb29  0f592550125e02       mulps    xmm4, xmmword ptr [rip + 0x25e1250]
0000000140cabb30  0f58e3               addps    xmm4, xmm3
0000000140cabb33  0f28cc               movaps   xmm1, xmm4
0000000140cabb36  0f116500             movups   xmmword ptr [rbp], xmm4
0000000140cabb3a  0fc6ccd2             shufps   xmm1, xmm4, 0xd2
0000000140cabb3e  0f28c4               movaps   xmm0, xmm4
0000000140cabb41  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000140cabb45  0f59c2               mulps    xmm0, xmm2
0000000140cabb48  0f59cd               mulps    xmm1, xmm5
0000000140cabb4b  0f5cc8               subps    xmm1, xmm0
0000000140cabb4e  f30f1044242c         movss    xmm0, dword ptr [rsp + 0x2c]
0000000140cabb54  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cabb58  0f59c4               mulps    xmm0, xmm4
0000000140cabb5b  0f58c8               addps    xmm1, xmm0
0000000140cabb5e  0f28c1               movaps   xmm0, xmm1
0000000140cabb61  0fc6c1d2             shufps   xmm0, xmm1, 0xd2
0000000140cabb65  0f59c5               mulps    xmm0, xmm5
0000000140cabb68  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000140cabb6c  0f59ca               mulps    xmm1, xmm2
0000000140cabb6f  0f5cc1               subps    xmm0, xmm1
0000000140cabb72  0f590507125e02       mulps    xmm0, xmmword ptr [rip + 0x25e1207]
0000000140cabb79  0f58c4               addps    xmm0, xmm4
0000000140cabb7c  0f58442430           addps    xmm0, xmmword ptr [rsp + 0x30]
0000000140cabb81  0f114500             movups   xmmword ptr [rbp], xmm0
0000000140cabb85  eb02                 jmp      0x140cabb89
0000000140cabb87  32c0                 xor      al, al
0000000140cabb89  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000140cabb8e  4c8d9c2480000000     lea      r11, [rsp + 0x80]
0000000140cabb96  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140cabb9a  498b6b18             mov      rbp, qword ptr [r11 + 0x18]
0000000140cabb9e  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000140cabba2  498b7b28             mov      rdi, qword ptr [r11 + 0x28]
0000000140cabba6  498be3               mov      rsp, r11
0000000140cabba9  415e                 pop      r14
0000000140cabbab  c3                   ret      
