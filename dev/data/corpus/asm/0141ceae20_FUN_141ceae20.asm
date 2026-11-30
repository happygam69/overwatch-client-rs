; 0x141ceae20..0x141ceb280 linear .pdata disassembly
0000000141ceae20  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141ceae25  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000141ceae2a  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141ceae2f  55                   push     rbp
0000000141ceae30  4154                 push     r12
0000000141ceae32  4155                 push     r13
0000000141ceae34  4156                 push     r14
0000000141ceae36  4157                 push     r15
0000000141ceae38  488bec               mov      rbp, rsp
0000000141ceae3b  4883ec60             sub      rsp, 0x60
0000000141ceae3f  0f57c0               xorps    xmm0, xmm0
0000000141ceae42  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000141ceae47  33f6                 xor      esi, esi
0000000141ceae49  0f1102               movups   xmmword ptr [rdx], xmm0
0000000141ceae4c  4d8bf1               mov      r14, r9
0000000141ceae4f  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000141ceae54  4d8be8               mov      r13, r8
0000000141ceae57  4c8bfa               mov      r15, rdx
0000000141ceae5a  488bd9               mov      rbx, rcx
0000000141ceae5d  41397020             cmp      dword ptr [r8 + 0x20], esi
0000000141ceae61  0f8650030000         jbe      0x141ceb1b7
0000000141ceae67  488b7d50             mov      rdi, qword ptr [rbp + 0x50]
0000000141ceae6b  4c8d258e5131fe       lea      r12, [rip - 0x1ceae72]
0000000141ceae72  f30f103546e92901     movss    xmm6, dword ptr [rip + 0x129e946]
0000000141ceae7a  41bb00020000         mov      r11d, 0x200
0000000141ceae80  0f57ff               xorps    xmm7, xmm7
0000000141ceae83  0f1f4000             nop      dword ptr [rax]
0000000141ceae87  660f1f840000000000   nop      word ptr [rax + rax]
0000000141ceae90  498b4510             mov      rax, qword ptr [r13 + 0x10]
0000000141ceae94  4c8b4b18             mov      r9, qword ptr [rbx + 0x18]
0000000141ceae98  0fb71470             movzx    edx, word ptr [rax + rsi*2]
0000000141ceae9c  498b4108             mov      rax, qword ptr [r9 + 8]
0000000141ceaea0  448b1490             mov      r10d, dword ptr [rax + rdx*4]
0000000141ceaea4  4d03d1               add      r10, r9
0000000141ceaea7  450fb6420e           movzx    r8d, byte ptr [r10 + 0xe]
0000000141ceaeac  4584c0               test     r8b, r8b
0000000141ceaeaf  753c                 jne      0x141ceaeed
0000000141ceaeb1  41f6420c02           test     byte ptr [r10 + 0xc], 2
0000000141ceaeb6  7427                 je       0x141ceaedf
0000000141ceaeb8  410f105220           movups   xmm2, xmmword ptr [r10 + 0x20]
0000000141ceaebd  410f5c5210           subps    xmm2, xmmword ptr [r10 + 0x10]
0000000141ceaec2  f30f108324020000     movss    xmm0, dword ptr [rbx + 0x224]
0000000141ceaeca  0fc6c000             shufps   xmm0, xmm0, 0
0000000141ceaece  0f59d0               mulps    xmm2, xmm0
0000000141ceaed1  410f585210           addps    xmm2, xmmword ptr [r10 + 0x10]
0000000141ceaed6  0f2955d0             movaps   xmmword ptr [rbp - 0x30], xmm2
0000000141ceaeda  e968020000           jmp      0x141ceb147
0000000141ceaedf  410f104210           movups   xmm0, xmmword ptr [r10 + 0x10]
0000000141ceaee4  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000141ceaee8  e95a020000           jmp      0x141ceb147
0000000141ceaeed  4180f80a             cmp      r8b, 0xa
0000000141ceaef1  0f85ab000000         jne      0x141ceafa2
0000000141ceaef7  418b4a10             mov      ecx, dword ptr [r10 + 0x10]
0000000141ceaefb  83e907               sub      ecx, 7
0000000141ceaefe  0f848c000000         je       0x141ceaf90
0000000141ceaf04  83e901               sub      ecx, 1
0000000141ceaf07  7475                 je       0x141ceaf7e
0000000141ceaf09  83e902               sub      ecx, 2
0000000141ceaf0c  7449                 je       0x141ceaf57
0000000141ceaf0e  83e90d               sub      ecx, 0xd
0000000141ceaf11  7432                 je       0x141ceaf45
0000000141ceaf13  83f93e               cmp      ecx, 0x3e
0000000141ceaf16  0f8586000000         jne      0x141ceafa2
0000000141ceaf1c  49634944             movsxd   rcx, dword ptr [r9 + 0x44]
0000000141ceaf20  48634338             movsxd   rax, dword ptr [rbx + 0x38]
0000000141ceaf24  48c1e00c             shl      rax, 0xc
0000000141ceaf28  4899                 cqo      
0000000141ceaf2a  48f7f9               idiv     rcx
0000000141ceaf2d  660f6ec0             movd     xmm0, eax
0000000141ceaf31  0f5bc8               cvtdq2ps xmm1, xmm0
0000000141ceaf34  f30f59ce             mulss    xmm1, xmm6
0000000141ceaf38  0fc6c900             shufps   xmm1, xmm1, 0
0000000141ceaf3c  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000141ceaf40  e902020000           jmp      0x141ceb147
0000000141ceaf45  f30f104718           movss    xmm0, dword ptr [rdi + 0x18]
0000000141ceaf4a  0fc6c000             shufps   xmm0, xmm0, 0
0000000141ceaf4e  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000141ceaf52  e9f0010000           jmp      0x141ceb147
0000000141ceaf57  4c8bc7               mov      r8, rdi
0000000141ceaf5a  488d5538             lea      rdx, [rbp + 0x38]
0000000141ceaf5e  488bcb               mov      rcx, rbx
0000000141ceaf61  e81a70eafe           call     0x140b91f80
0000000141ceaf66  660f6e00             movd     xmm0, dword ptr [rax]
0000000141ceaf6a  0f5bc8               cvtdq2ps xmm1, xmm0
0000000141ceaf6d  f30f59ce             mulss    xmm1, xmm6
0000000141ceaf71  0fc6c900             shufps   xmm1, xmm1, 0
0000000141ceaf75  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000141ceaf79  e9c3010000           jmp      0x141ceb141
0000000141ceaf7e  f30f104340           movss    xmm0, dword ptr [rbx + 0x40]
0000000141ceaf83  0fc6c000             shufps   xmm0, xmm0, 0
0000000141ceaf87  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000141ceaf8b  e9b7010000           jmp      0x141ceb147
0000000141ceaf90  f30f104344           movss    xmm0, dword ptr [rbx + 0x44]
0000000141ceaf95  0fc6c000             shufps   xmm0, xmm0, 0
0000000141ceaf99  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000141ceaf9d  e9a5010000           jmp      0x141ceb147
0000000141ceafa2  418bc8               mov      ecx, r8d
0000000141ceafa5  458bc8               mov      r9d, r8d
0000000141ceafa8  83e90a               sub      ecx, 0xa
0000000141ceafab  745e                 je       0x141ceb00b
0000000141ceafad  83e901               sub      ecx, 1
0000000141ceafb0  743d                 je       0x141ceafef
0000000141ceafb2  83e909               sub      ecx, 9
0000000141ceafb5  7421                 je       0x141ceafd8
0000000141ceafb7  83f902               cmp      ecx, 2
0000000141ceafba  7571                 jne      0x141ceb02d
0000000141ceafbc  4d8bce               mov      r9, r14
0000000141ceafbf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141ceafc4  4d8bc2               mov      r8, r10
0000000141ceafc7  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceafcb  488bcb               mov      rcx, rbx
0000000141ceafce  e8bd2d0000           call     0x141cedd90
0000000141ceafd3  e961010000           jmp      0x141ceb139
0000000141ceafd8  4d8bce               mov      r9, r14
0000000141ceafdb  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceafdf  4d8bc2               mov      r8, r10
0000000141ceafe2  488bcb               mov      rcx, rbx
0000000141ceafe5  e846f0ffff           call     0x141cea030
0000000141ceafea  e94a010000           jmp      0x141ceb139
0000000141ceafef  4d8bce               mov      r9, r14
0000000141ceaff2  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141ceaff7  4d8bc2               mov      r8, r10
0000000141ceaffa  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceaffe  488bcb               mov      rcx, rbx
0000000141ceb001  e80ae1ffff           call     0x141ce9110
0000000141ceb006  e92e010000           jmp      0x141ceb139
0000000141ceb00b  458b4210             mov      r8d, dword ptr [r10 + 0x10]
0000000141ceb00f  4183f809             cmp      r8d, 9
0000000141ceb013  0f8414010000         je       0x141ceb12d
0000000141ceb019  4183f818             cmp      r8d, 0x18
0000000141ceb01d  0f84f1000000         je       0x141ceb114
0000000141ceb023  4183f84a             cmp      r8d, 0x4a
0000000141ceb027  0f8400010000         je       0x141ceb12d
0000000141ceb02d  418d41fa             lea      eax, [r9 - 6]
0000000141ceb031  83f815               cmp      eax, 0x15
0000000141ceb034  0f87c1000000         ja       0x141ceb0fb
0000000141ceb03a  4898                 cdqe     
0000000141ceb03c  410fb6840404b2ce01   movzx    eax, byte ptr [r12 + rax + 0x1ceb204]
0000000141ceb045  418b8c84e8b1ce01     mov      ecx, dword ptr [r12 + rax*4 + 0x1ceb1e8]
0000000141ceb04d  4903cc               add      rcx, r12
0000000141ceb050  ffe1                 jmp      rcx
0000000141ceb052  4d8bc2               mov      r8, r10
0000000141ceb055  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb059  488bcb               mov      rcx, rbx
0000000141ceb05c  e81f0cebfe           call     0x140b9bc80
0000000141ceb061  e9d3000000           jmp      0x141ceb139
0000000141ceb066  4d8bc2               mov      r8, r10
0000000141ceb069  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb06d  488bcb               mov      rcx, rbx
0000000141ceb070  e8cb0debfe           call     0x140b9be40
0000000141ceb075  e9bf000000           jmp      0x141ceb139
0000000141ceb07a  4d8bce               mov      r9, r14
0000000141ceb07d  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141ceb082  4d8bc2               mov      r8, r10
0000000141ceb085  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb089  488bcb               mov      rcx, rbx
0000000141ceb08c  e88f340000           call     0x141cee520
0000000141ceb091  e9a3000000           jmp      0x141ceb139
0000000141ceb096  4c8d4b60             lea      r9, [rbx + 0x60]
0000000141ceb09a  48897c2428           mov      qword ptr [rsp + 0x28], rdi
0000000141ceb09f  4d8d4210             lea      r8, [r10 + 0x10]
0000000141ceb0a3  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000141ceb0a8  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb0ac  488bcb               mov      rcx, rbx
0000000141ceb0af  e8bcddffff           call     0x141ce8e70
0000000141ceb0b4  e980000000           jmp      0x141ceb139
0000000141ceb0b9  4d634210             movsxd   r8, dword ptr [r10 + 0x10]
0000000141ceb0bd  4183f85b             cmp      r8d, 0x5b
0000000141ceb0c1  7738                 ja       0x141ceb0fb
0000000141ceb0c3  430fb6840424b2ce01   movzx    eax, byte ptr [r12 + r8 + 0x1ceb224]
0000000141ceb0cc  418b8c841cb2ce01     mov      ecx, dword ptr [r12 + rax*4 + 0x1ceb21c]
0000000141ceb0d4  4903cc               add      rcx, r12
0000000141ceb0d7  ffe1                 jmp      rcx
0000000141ceb0d9  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb0dd  488bcb               mov      rcx, rbx
0000000141ceb0e0  e82b0eebfe           call     0x140b9bf10
0000000141ceb0e5  eb52                 jmp      0x141ceb139
0000000141ceb0e7  4c8bcf               mov      r9, rdi
0000000141ceb0ea  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb0ee  4d8bc2               mov      r8, r10
0000000141ceb0f1  488bcb               mov      rcx, rbx
0000000141ceb0f4  e8570f0000           call     0x141cec050
0000000141ceb0f9  eb3e                 jmp      0x141ceb139
0000000141ceb0fb  4d8bce               mov      r9, r14
0000000141ceb0fe  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141ceb103  4d8bc2               mov      r8, r10
0000000141ceb106  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb10a  488bcb               mov      rcx, rbx
0000000141ceb10d  e8aecbffff           call     0x141ce7cc0
0000000141ceb112  eb25                 jmp      0x141ceb139
0000000141ceb114  f3410f104628         movss    xmm0, dword ptr [r14 + 0x28]
0000000141ceb11a  0f2fc7               comiss   xmm0, xmm7
0000000141ceb11d  0f86be000000         jbe      0x141ceb1e1
0000000141ceb123  0fc6c000             shufps   xmm0, xmm0, 0
0000000141ceb127  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000141ceb12b  eb1a                 jmp      0x141ceb147
0000000141ceb12d  488d55d0             lea      rdx, [rbp - 0x30]
0000000141ceb131  488bcb               mov      rcx, rbx
0000000141ceb134  e8a7fcffff           call     0x141ceade0
0000000141ceb139  84c0                 test     al, al
0000000141ceb13b  0f84a0000000         je       0x141ceb1e1
0000000141ceb141  41bb00020000         mov      r11d, 0x200
0000000141ceb147  498b4518             mov      rax, qword ptr [r13 + 0x18]
0000000141ceb14b  0fb71470             movzx    edx, word ptr [rax + rsi*2]
0000000141ceb14f  660fbae208           bt       dx, 8
0000000141ceb154  8bca                 mov      ecx, edx
0000000141ceb156  730c                 jae      0x141ceb164
0000000141ceb158  8bc2                 mov      eax, edx
0000000141ceb15a  83e003               and      eax, 3
0000000141ceb15d  8b4485d0             mov      eax, dword ptr [rbp + rax*4 - 0x30]
0000000141ceb161  418907               mov      dword ptr [r15], eax
0000000141ceb164  664185d3             test     r11w, dx
0000000141ceb168  7412                 je       0x141ceb17c
0000000141ceb16a  488bc1               mov      rax, rcx
0000000141ceb16d  48c1e802             shr      rax, 2
0000000141ceb171  83e003               and      eax, 3
0000000141ceb174  8b4485d0             mov      eax, dword ptr [rbp + rax*4 - 0x30]
0000000141ceb178  41894704             mov      dword ptr [r15 + 4], eax
0000000141ceb17c  660fbae20a           bt       dx, 0xa
0000000141ceb181  7312                 jae      0x141ceb195
0000000141ceb183  488bc1               mov      rax, rcx
0000000141ceb186  48c1e804             shr      rax, 4
0000000141ceb18a  83e003               and      eax, 3
0000000141ceb18d  8b4485d0             mov      eax, dword ptr [rbp + rax*4 - 0x30]
0000000141ceb191  41894708             mov      dword ptr [r15 + 8], eax
0000000141ceb195  660fbae20b           bt       dx, 0xb
0000000141ceb19a  730f                 jae      0x141ceb1ab
0000000141ceb19c  48c1e906             shr      rcx, 6
0000000141ceb1a0  83e103               and      ecx, 3
0000000141ceb1a3  8b448dd0             mov      eax, dword ptr [rbp + rcx*4 - 0x30]
0000000141ceb1a7  4189470c             mov      dword ptr [r15 + 0xc], eax
0000000141ceb1ab  ffc6                 inc      esi
0000000141ceb1ad  413b7520             cmp      esi, dword ptr [r13 + 0x20]
0000000141ceb1b1  0f82d9fcffff         jb       0x141ceae90
0000000141ceb1b7  b001                 mov      al, 1
0000000141ceb1b9  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000141ceb1be  4c8d5c2460           lea      r11, [rsp + 0x60]
0000000141ceb1c3  498b5b30             mov      rbx, qword ptr [r11 + 0x30]
0000000141ceb1c7  498b7340             mov      rsi, qword ptr [r11 + 0x40]
0000000141ceb1cb  498b7b48             mov      rdi, qword ptr [r11 + 0x48]
0000000141ceb1cf  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000141ceb1d4  498be3               mov      rsp, r11
0000000141ceb1d7  415f                 pop      r15
0000000141ceb1d9  415e                 pop      r14
0000000141ceb1db  415d                 pop      r13
0000000141ceb1dd  415c                 pop      r12
0000000141ceb1df  5d                   pop      rbp
0000000141ceb1e0  c3                   ret      
0000000141ceb1e1  32c0                 xor      al, al
0000000141ceb1e3  ebd4                 jmp      0x141ceb1b9
0000000141ceb1e5  0f1f00               nop      dword ptr [rax]
0000000141ceb1e8  52                   push     rdx
0000000141ceb1e9  b0ce                 mov      al, 0xce
0000000141ceb1eb  01b9b0ce0196         add      dword ptr [rcx - 0x69fe3150], edi
0000000141ceb1f1  b0ce                 mov      al, 0xce
0000000141ceb1f3  017ab0               add      dword ptr [rdx - 0x50], edi
0000000141ceb1f6  ce                   .byte    0xce
0000000141ceb1f7  0166b0               add      dword ptr [rsi - 0x50], esp
0000000141ceb1fa  ce                   .byte    0xce
0000000141ceb1fb  01e7                 add      edi, esp
0000000141ceb1fd  b0ce                 mov      al, 0xce
0000000141ceb1ff  01fb                 add      ebx, edi
0000000141ceb201  b0ce                 mov      al, 0xce
0000000141ceb203  0100                 add      dword ptr [rax], eax
0000000141ceb205  06                   .byte    0x06
0000000141ceb206  06                   .byte    0x06
0000000141ceb207  06                   .byte    0x06
0000000141ceb208  0102                 add      dword ptr [rdx], eax
0000000141ceb20a  06                   .byte    0x06
0000000141ceb20b  06                   .byte    0x06
0000000141ceb20c  06                   .byte    0x06
0000000141ceb20d  06                   .byte    0x06
0000000141ceb20e  0306                 add      eax, dword ptr [rsi]
0000000141ceb210  06                   .byte    0x06
0000000141ceb211  06                   .byte    0x06
0000000141ceb212  06                   .byte    0x06
0000000141ceb213  0406                 add      al, 6
0000000141ceb215  06                   .byte    0x06
0000000141ceb216  06                   .byte    0x06
0000000141ceb217  06                   .byte    0x06
0000000141ceb218  06                   .byte    0x06
0000000141ceb219  056690d9b0           add      eax, 0xb0d99066
0000000141ceb21e  ce                   .byte    0xce
0000000141ceb21f  01fb                 add      ebx, edi
0000000141ceb221  b0ce                 mov      al, 0xce
0000000141ceb223  0100                 add      dword ptr [rax], eax
0000000141ceb225  0000                 add      byte ptr [rax], al
0000000141ceb227  0000                 add      byte ptr [rax], al
0000000141ceb229  0000                 add      byte ptr [rax], al
0000000141ceb22b  0101                 add      dword ptr [rcx], eax
0000000141ceb22d  0101                 add      dword ptr [rcx], eax
0000000141ceb22f  0101                 add      dword ptr [rcx], eax
0000000141ceb231  0101                 add      dword ptr [rcx], eax
0000000141ceb233  0101                 add      dword ptr [rcx], eax
0000000141ceb235  0101                 add      dword ptr [rcx], eax
0000000141ceb237  0101                 add      dword ptr [rcx], eax
0000000141ceb239  0101                 add      dword ptr [rcx], eax
0000000141ceb23b  0101                 add      dword ptr [rcx], eax
0000000141ceb23d  0000                 add      byte ptr [rax], al
0000000141ceb23f  0000                 add      byte ptr [rax], al
0000000141ceb241  0000                 add      byte ptr [rax], al
0000000141ceb243  0101                 add      dword ptr [rcx], eax
0000000141ceb245  0101                 add      dword ptr [rcx], eax
0000000141ceb247  0101                 add      dword ptr [rcx], eax
0000000141ceb249  0101                 add      dword ptr [rcx], eax
0000000141ceb24b  0101                 add      dword ptr [rcx], eax
0000000141ceb24d  0101                 add      dword ptr [rcx], eax
0000000141ceb24f  0101                 add      dword ptr [rcx], eax
0000000141ceb251  0101                 add      dword ptr [rcx], eax
0000000141ceb253  0101                 add      dword ptr [rcx], eax
0000000141ceb255  0101                 add      dword ptr [rcx], eax
0000000141ceb257  0101                 add      dword ptr [rcx], eax
0000000141ceb259  0101                 add      dword ptr [rcx], eax
0000000141ceb25b  0101                 add      dword ptr [rcx], eax
0000000141ceb25d  0101                 add      dword ptr [rcx], eax
0000000141ceb25f  0101                 add      dword ptr [rcx], eax
0000000141ceb261  0101                 add      dword ptr [rcx], eax
0000000141ceb263  0101                 add      dword ptr [rcx], eax
0000000141ceb265  0101                 add      dword ptr [rcx], eax
0000000141ceb267  0101                 add      dword ptr [rcx], eax
0000000141ceb269  0101                 add      dword ptr [rcx], eax
0000000141ceb26b  0101                 add      dword ptr [rcx], eax
0000000141ceb26d  0101                 add      dword ptr [rcx], eax
0000000141ceb26f  0101                 add      dword ptr [rcx], eax
0000000141ceb271  0101                 add      dword ptr [rcx], eax
0000000141ceb273  0101                 add      dword ptr [rcx], eax
0000000141ceb275  0101                 add      dword ptr [rcx], eax
0000000141ceb277  0101                 add      dword ptr [rcx], eax
0000000141ceb279  0101                 add      dword ptr [rcx], eax
0000000141ceb27b  0101                 add      dword ptr [rcx], eax
0000000141ceb27d  0101                 add      dword ptr [rcx], eax
0000000141ceb27f  00                   .byte    0x00
