; 0x142cdb5c0..0x142cdb972 linear .pdata disassembly
0000000142cdb5c0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cdb5c5  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000142cdb5ca  55                   push     rbp
0000000142cdb5cb  56                   push     rsi
0000000142cdb5cc  57                   push     rdi
0000000142cdb5cd  4154                 push     r12
0000000142cdb5cf  4155                 push     r13
0000000142cdb5d1  4156                 push     r14
0000000142cdb5d3  4157                 push     r15
0000000142cdb5d5  4883ec20             sub      rsp, 0x20
0000000142cdb5d9  498bd8               mov      rbx, r8
0000000142cdb5dc  498d70c0             lea      rsi, [r8 - 0x40]
0000000142cdb5e0  482bda               sub      rbx, rdx
0000000142cdb5e3  482bf2               sub      rsi, rdx
0000000142cdb5e6  48c1fb07             sar      rbx, 7
0000000142cdb5ea  4d8bf9               mov      r15, r9
0000000142cdb5ed  48c1e306             shl      rbx, 6
0000000142cdb5f1  4d8be8               mov      r13, r8
0000000142cdb5f4  4803da               add      rbx, rdx
0000000142cdb5f7  48c1fe06             sar      rsi, 6
0000000142cdb5fb  4c8be2               mov      r12, rdx
0000000142cdb5fe  488bca               mov      rcx, rdx
0000000142cdb601  4883fe28             cmp      rsi, 0x28
0000000142cdb605  7e60                 jle      0x142cdb667
0000000142cdb607  48ffc6               inc      rsi
0000000142cdb60a  48c1fe03             sar      rsi, 3
0000000142cdb60e  488bfe               mov      rdi, rsi
0000000142cdb611  48c1e606             shl      rsi, 6
0000000142cdb615  48c1e707             shl      rdi, 7
0000000142cdb619  488d0416             lea      rax, [rsi + rdx]
0000000142cdb61d  4c8d0417             lea      r8, [rdi + rdx]
0000000142cdb621  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cdb626  488bd0               mov      rdx, rax
0000000142cdb629  e872feffff           call     0x142cdb4a0
0000000142cdb62e  488bcb               mov      rcx, rbx
0000000142cdb631  4c8d041e             lea      r8, [rsi + rbx]
0000000142cdb635  482bce               sub      rcx, rsi
0000000142cdb638  4d8bcf               mov      r9, r15
0000000142cdb63b  488bd3               mov      rdx, rbx
0000000142cdb63e  e85dfeffff           call     0x142cdb4a0
0000000142cdb643  4d8d75c0             lea      r14, [r13 - 0x40]
0000000142cdb647  4d8bcf               mov      r9, r15
0000000142cdb64a  4c2bf6               sub      r14, rsi
0000000142cdb64d  498d4dc0             lea      rcx, [r13 - 0x40]
0000000142cdb651  498bd6               mov      rdx, r14
0000000142cdb654  4d8d45c0             lea      r8, [r13 - 0x40]
0000000142cdb658  482bcf               sub      rcx, rdi
0000000142cdb65b  e840feffff           call     0x142cdb4a0
0000000142cdb660  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
0000000142cdb665  eb04                 jmp      0x142cdb66b
0000000142cdb667  4d8d70c0             lea      r14, [r8 - 0x40]
0000000142cdb66b  4d8bcf               mov      r9, r15
0000000142cdb66e  4d8bc6               mov      r8, r14
0000000142cdb671  488bd3               mov      rdx, rbx
0000000142cdb674  e827feffff           call     0x142cdb4a0
0000000142cdb679  488d7340             lea      rsi, [rbx + 0x40]
0000000142cdb67d  4c3be3               cmp      r12, rbx
0000000142cdb680  732b                 jae      0x142cdb6ad
0000000142cdb682  488d7bc0             lea      rdi, [rbx - 0x40]
0000000142cdb686  488bd3               mov      rdx, rbx
0000000142cdb689  488bcf               mov      rcx, rdi
0000000142cdb68c  41ffd7               call     r15
0000000142cdb68f  84c0                 test     al, al
0000000142cdb691  751a                 jne      0x142cdb6ad
0000000142cdb693  488bd7               mov      rdx, rdi
0000000142cdb696  488bcb               mov      rcx, rbx
0000000142cdb699  41ffd7               call     r15
0000000142cdb69c  84c0                 test     al, al
0000000142cdb69e  750d                 jne      0x142cdb6ad
0000000142cdb6a0  4883eb40             sub      rbx, 0x40
0000000142cdb6a4  4883ef40             sub      rdi, 0x40
0000000142cdb6a8  4c3be3               cmp      r12, rbx
0000000142cdb6ab  72d9                 jb       0x142cdb686
0000000142cdb6ad  493bf5               cmp      rsi, r13
0000000142cdb6b0  7323                 jae      0x142cdb6d5
0000000142cdb6b2  488bd3               mov      rdx, rbx
0000000142cdb6b5  488bce               mov      rcx, rsi
0000000142cdb6b8  41ffd7               call     r15
0000000142cdb6bb  84c0                 test     al, al
0000000142cdb6bd  7516                 jne      0x142cdb6d5
0000000142cdb6bf  488bd6               mov      rdx, rsi
0000000142cdb6c2  488bcb               mov      rcx, rbx
0000000142cdb6c5  41ffd7               call     r15
0000000142cdb6c8  84c0                 test     al, al
0000000142cdb6ca  7509                 jne      0x142cdb6d5
0000000142cdb6cc  4883c640             add      rsi, 0x40
0000000142cdb6d0  493bf5               cmp      rsi, r13
0000000142cdb6d3  72dd                 jb       0x142cdb6b2
0000000142cdb6d5  488bfe               mov      rdi, rsi
0000000142cdb6d8  4c8bf3               mov      r14, rbx
0000000142cdb6db  0f1f440000           nop      dword ptr [rax + rax]
0000000142cdb6e0  493bfd               cmp      rdi, r13
0000000142cdb6e3  7368                 jae      0x142cdb74d
0000000142cdb6e5  488bd7               mov      rdx, rdi
0000000142cdb6e8  488bcb               mov      rcx, rbx
0000000142cdb6eb  41ffd7               call     r15
0000000142cdb6ee  84c0                 test     al, al
0000000142cdb6f0  7552                 jne      0x142cdb744
0000000142cdb6f2  488bd3               mov      rdx, rbx
0000000142cdb6f5  488bcf               mov      rcx, rdi
0000000142cdb6f8  41ffd7               call     r15
0000000142cdb6fb  84c0                 test     al, al
0000000142cdb6fd  754e                 jne      0x142cdb74d
0000000142cdb6ff  483bf7               cmp      rsi, rdi
0000000142cdb702  743c                 je       0x142cdb740
0000000142cdb704  0f2807               movaps   xmm0, xmmword ptr [rdi]
0000000142cdb707  0f2816               movaps   xmm2, xmmword ptr [rsi]
0000000142cdb70a  0f285e10             movaps   xmm3, xmmword ptr [rsi + 0x10]
0000000142cdb70e  0f286620             movaps   xmm4, xmmword ptr [rsi + 0x20]
0000000142cdb712  0f286e30             movaps   xmm5, xmmword ptr [rsi + 0x30]
0000000142cdb716  0f2906               movaps   xmmword ptr [rsi], xmm0
0000000142cdb719  0f284f10             movaps   xmm1, xmmword ptr [rdi + 0x10]
0000000142cdb71d  0f294e10             movaps   xmmword ptr [rsi + 0x10], xmm1
0000000142cdb721  0f284720             movaps   xmm0, xmmword ptr [rdi + 0x20]
0000000142cdb725  0f294620             movaps   xmmword ptr [rsi + 0x20], xmm0
0000000142cdb729  0f284f30             movaps   xmm1, xmmword ptr [rdi + 0x30]
0000000142cdb72d  0f294e30             movaps   xmmword ptr [rsi + 0x30], xmm1
0000000142cdb731  0f2917               movaps   xmmword ptr [rdi], xmm2
0000000142cdb734  0f295f10             movaps   xmmword ptr [rdi + 0x10], xmm3
0000000142cdb738  0f296720             movaps   xmmword ptr [rdi + 0x20], xmm4
0000000142cdb73c  0f296f30             movaps   xmmword ptr [rdi + 0x30], xmm5
0000000142cdb740  4883c640             add      rsi, 0x40
0000000142cdb744  4883c740             add      rdi, 0x40
0000000142cdb748  493bfd               cmp      rdi, r13
0000000142cdb74b  7298                 jb       0x142cdb6e5
0000000142cdb74d  4d3bf4               cmp      r14, r12
0000000142cdb750  7675                 jbe      0x142cdb7c7
0000000142cdb752  498d6ec0             lea      rbp, [r14 - 0x40]
0000000142cdb756  488bd3               mov      rdx, rbx
0000000142cdb759  488bcd               mov      rcx, rbp
0000000142cdb75c  41ffd7               call     r15
0000000142cdb75f  84c0                 test     al, al
0000000142cdb761  7554                 jne      0x142cdb7b7
0000000142cdb763  488bd5               mov      rdx, rbp
0000000142cdb766  488bcb               mov      rcx, rbx
0000000142cdb769  41ffd7               call     r15
0000000142cdb76c  84c0                 test     al, al
0000000142cdb76e  7554                 jne      0x142cdb7c4
0000000142cdb770  4883eb40             sub      rbx, 0x40
0000000142cdb774  483bdd               cmp      rbx, rbp
0000000142cdb777  743e                 je       0x142cdb7b7
0000000142cdb779  0f284500             movaps   xmm0, xmmword ptr [rbp]
0000000142cdb77d  0f2813               movaps   xmm2, xmmword ptr [rbx]
0000000142cdb780  0f285b10             movaps   xmm3, xmmword ptr [rbx + 0x10]
0000000142cdb784  0f286320             movaps   xmm4, xmmword ptr [rbx + 0x20]
0000000142cdb788  0f286b30             movaps   xmm5, xmmword ptr [rbx + 0x30]
0000000142cdb78c  0f2903               movaps   xmmword ptr [rbx], xmm0
0000000142cdb78f  0f284d10             movaps   xmm1, xmmword ptr [rbp + 0x10]
0000000142cdb793  0f294b10             movaps   xmmword ptr [rbx + 0x10], xmm1
0000000142cdb797  0f284520             movaps   xmm0, xmmword ptr [rbp + 0x20]
0000000142cdb79b  0f294320             movaps   xmmword ptr [rbx + 0x20], xmm0
0000000142cdb79f  0f284d30             movaps   xmm1, xmmword ptr [rbp + 0x30]
0000000142cdb7a3  0f294b30             movaps   xmmword ptr [rbx + 0x30], xmm1
0000000142cdb7a7  0f295500             movaps   xmmword ptr [rbp], xmm2
0000000142cdb7ab  0f295d10             movaps   xmmword ptr [rbp + 0x10], xmm3
0000000142cdb7af  0f296520             movaps   xmmword ptr [rbp + 0x20], xmm4
0000000142cdb7b3  0f296d30             movaps   xmmword ptr [rbp + 0x30], xmm5
0000000142cdb7b7  4983ee40             sub      r14, 0x40
0000000142cdb7bb  4883ed40             sub      rbp, 0x40
0000000142cdb7bf  4d3be6               cmp      r12, r14
0000000142cdb7c2  7292                 jb       0x142cdb756
0000000142cdb7c4  4d3bf4               cmp      r14, r12
0000000142cdb7c7  0f8597000000         jne      0x142cdb864
0000000142cdb7cd  493bfd               cmp      rdi, r13
0000000142cdb7d0  0f847b010000         je       0x142cdb951
0000000142cdb7d6  483bf7               cmp      rsi, rdi
0000000142cdb7d9  743c                 je       0x142cdb817
0000000142cdb7db  0f2806               movaps   xmm0, xmmword ptr [rsi]
0000000142cdb7de  0f2813               movaps   xmm2, xmmword ptr [rbx]
0000000142cdb7e1  0f285b10             movaps   xmm3, xmmword ptr [rbx + 0x10]
0000000142cdb7e5  0f286320             movaps   xmm4, xmmword ptr [rbx + 0x20]
0000000142cdb7e9  0f286b30             movaps   xmm5, xmmword ptr [rbx + 0x30]
0000000142cdb7ed  0f2903               movaps   xmmword ptr [rbx], xmm0
0000000142cdb7f0  0f284e10             movaps   xmm1, xmmword ptr [rsi + 0x10]
0000000142cdb7f4  0f294b10             movaps   xmmword ptr [rbx + 0x10], xmm1
0000000142cdb7f8  0f284620             movaps   xmm0, xmmword ptr [rsi + 0x20]
0000000142cdb7fc  0f294320             movaps   xmmword ptr [rbx + 0x20], xmm0
0000000142cdb800  0f284e30             movaps   xmm1, xmmword ptr [rsi + 0x30]
0000000142cdb804  0f294b30             movaps   xmmword ptr [rbx + 0x30], xmm1
0000000142cdb808  0f2916               movaps   xmmword ptr [rsi], xmm2
0000000142cdb80b  0f295e10             movaps   xmmword ptr [rsi + 0x10], xmm3
0000000142cdb80f  0f296620             movaps   xmmword ptr [rsi + 0x20], xmm4
0000000142cdb813  0f296e30             movaps   xmmword ptr [rsi + 0x30], xmm5
0000000142cdb817  0f2807               movaps   xmm0, xmmword ptr [rdi]
0000000142cdb81a  4883c640             add      rsi, 0x40
0000000142cdb81e  0f2813               movaps   xmm2, xmmword ptr [rbx]
0000000142cdb821  0f285b10             movaps   xmm3, xmmword ptr [rbx + 0x10]
0000000142cdb825  0f286320             movaps   xmm4, xmmword ptr [rbx + 0x20]
0000000142cdb829  0f286b30             movaps   xmm5, xmmword ptr [rbx + 0x30]
0000000142cdb82d  0f2903               movaps   xmmword ptr [rbx], xmm0
0000000142cdb830  0f284f10             movaps   xmm1, xmmword ptr [rdi + 0x10]
0000000142cdb834  0f294b10             movaps   xmmword ptr [rbx + 0x10], xmm1
0000000142cdb838  0f284720             movaps   xmm0, xmmword ptr [rdi + 0x20]
0000000142cdb83c  0f294320             movaps   xmmword ptr [rbx + 0x20], xmm0
0000000142cdb840  0f284f30             movaps   xmm1, xmmword ptr [rdi + 0x30]
0000000142cdb844  0f294b30             movaps   xmmword ptr [rbx + 0x30], xmm1
0000000142cdb848  4883c340             add      rbx, 0x40
0000000142cdb84c  0f2917               movaps   xmmword ptr [rdi], xmm2
0000000142cdb84f  0f295f10             movaps   xmmword ptr [rdi + 0x10], xmm3
0000000142cdb853  0f296720             movaps   xmmword ptr [rdi + 0x20], xmm4
0000000142cdb857  0f296f30             movaps   xmmword ptr [rdi + 0x30], xmm5
0000000142cdb85b  4883c740             add      rdi, 0x40
0000000142cdb85f  e97cfeffff           jmp      0x142cdb6e0
0000000142cdb864  4983c6c0             add      r14, -0x40
0000000142cdb868  493bfd               cmp      rdi, r13
0000000142cdb86b  0f8593000000         jne      0x142cdb904
0000000142cdb871  4883eb40             sub      rbx, 0x40
0000000142cdb875  4c3bf3               cmp      r14, rbx
0000000142cdb878  7444                 je       0x142cdb8be
0000000142cdb87a  0f2803               movaps   xmm0, xmmword ptr [rbx]
0000000142cdb87d  410f2816             movaps   xmm2, xmmword ptr [r14]
0000000142cdb881  410f285e10           movaps   xmm3, xmmword ptr [r14 + 0x10]
0000000142cdb886  410f286620           movaps   xmm4, xmmword ptr [r14 + 0x20]
0000000142cdb88b  410f286e30           movaps   xmm5, xmmword ptr [r14 + 0x30]
0000000142cdb890  410f2906             movaps   xmmword ptr [r14], xmm0
0000000142cdb894  0f284b10             movaps   xmm1, xmmword ptr [rbx + 0x10]
0000000142cdb898  410f294e10           movaps   xmmword ptr [r14 + 0x10], xmm1
0000000142cdb89d  0f284320             movaps   xmm0, xmmword ptr [rbx + 0x20]
0000000142cdb8a1  410f294620           movaps   xmmword ptr [r14 + 0x20], xmm0
0000000142cdb8a6  0f284b30             movaps   xmm1, xmmword ptr [rbx + 0x30]
0000000142cdb8aa  410f294e30           movaps   xmmword ptr [r14 + 0x30], xmm1
0000000142cdb8af  0f2913               movaps   xmmword ptr [rbx], xmm2
0000000142cdb8b2  0f295b10             movaps   xmmword ptr [rbx + 0x10], xmm3
0000000142cdb8b6  0f296320             movaps   xmmword ptr [rbx + 0x20], xmm4
0000000142cdb8ba  0f296b30             movaps   xmmword ptr [rbx + 0x30], xmm5
0000000142cdb8be  0f2846c0             movaps   xmm0, xmmword ptr [rsi - 0x40]
0000000142cdb8c2  4883ee40             sub      rsi, 0x40
0000000142cdb8c6  0f2813               movaps   xmm2, xmmword ptr [rbx]
0000000142cdb8c9  0f285b10             movaps   xmm3, xmmword ptr [rbx + 0x10]
0000000142cdb8cd  0f286320             movaps   xmm4, xmmword ptr [rbx + 0x20]
0000000142cdb8d1  0f286b30             movaps   xmm5, xmmword ptr [rbx + 0x30]
0000000142cdb8d5  0f2903               movaps   xmmword ptr [rbx], xmm0
0000000142cdb8d8  0f284e10             movaps   xmm1, xmmword ptr [rsi + 0x10]
0000000142cdb8dc  0f294b10             movaps   xmmword ptr [rbx + 0x10], xmm1
0000000142cdb8e0  0f284620             movaps   xmm0, xmmword ptr [rsi + 0x20]
0000000142cdb8e4  0f294320             movaps   xmmword ptr [rbx + 0x20], xmm0
0000000142cdb8e8  0f284e30             movaps   xmm1, xmmword ptr [rsi + 0x30]
0000000142cdb8ec  0f294b30             movaps   xmmword ptr [rbx + 0x30], xmm1
0000000142cdb8f0  0f2916               movaps   xmmword ptr [rsi], xmm2
0000000142cdb8f3  0f295e10             movaps   xmmword ptr [rsi + 0x10], xmm3
0000000142cdb8f7  0f296620             movaps   xmmword ptr [rsi + 0x20], xmm4
0000000142cdb8fb  0f296e30             movaps   xmmword ptr [rsi + 0x30], xmm5
0000000142cdb8ff  e9dcfdffff           jmp      0x142cdb6e0
0000000142cdb904  410f2806             movaps   xmm0, xmmword ptr [r14]
0000000142cdb908  0f2817               movaps   xmm2, xmmword ptr [rdi]
0000000142cdb90b  0f285f10             movaps   xmm3, xmmword ptr [rdi + 0x10]
0000000142cdb90f  0f286720             movaps   xmm4, xmmword ptr [rdi + 0x20]
0000000142cdb913  0f286f30             movaps   xmm5, xmmword ptr [rdi + 0x30]
0000000142cdb917  0f2907               movaps   xmmword ptr [rdi], xmm0
0000000142cdb91a  410f284e10           movaps   xmm1, xmmword ptr [r14 + 0x10]
0000000142cdb91f  0f294f10             movaps   xmmword ptr [rdi + 0x10], xmm1
0000000142cdb923  410f284620           movaps   xmm0, xmmword ptr [r14 + 0x20]
0000000142cdb928  0f294720             movaps   xmmword ptr [rdi + 0x20], xmm0
0000000142cdb92c  410f284e30           movaps   xmm1, xmmword ptr [r14 + 0x30]
0000000142cdb931  0f294f30             movaps   xmmword ptr [rdi + 0x30], xmm1
0000000142cdb935  4883c740             add      rdi, 0x40
0000000142cdb939  410f2916             movaps   xmmword ptr [r14], xmm2
0000000142cdb93d  410f295e10           movaps   xmmword ptr [r14 + 0x10], xmm3
0000000142cdb942  410f296620           movaps   xmmword ptr [r14 + 0x20], xmm4
0000000142cdb947  410f296e30           movaps   xmmword ptr [r14 + 0x30], xmm5
0000000142cdb94c  e98ffdffff           jmp      0x142cdb6e0
0000000142cdb951  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142cdb956  488918               mov      qword ptr [rax], rbx
0000000142cdb959  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cdb95e  48897008             mov      qword ptr [rax + 8], rsi
0000000142cdb962  4883c420             add      rsp, 0x20
0000000142cdb966  415f                 pop      r15
0000000142cdb968  415e                 pop      r14
0000000142cdb96a  415d                 pop      r13
0000000142cdb96c  415c                 pop      r12
0000000142cdb96e  5f                   pop      rdi
0000000142cdb96f  5e                   pop      rsi
0000000142cdb970  5d                   pop      rbp
0000000142cdb971  c3                   ret      
