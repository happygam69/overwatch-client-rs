; 0x142046fe0..0x142047072 linear .pdata disassembly
0000000142046fe0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142046fe5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142046fea  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142046fef  57                   push     rdi
0000000142046ff0  4883ec20             sub      rsp, 0x20
0000000142046ff4  488baa50020000       mov      rbp, qword ptr [rdx + 0x250]
0000000142046ffb  48b80000000040000000 movabs   rax, 0x4000000000
0000000142047005  488bda               mov      rbx, rdx
0000000142047008  488bf9               mov      rdi, rcx
000000014204700b  48858230020000       test     qword ptr [rdx + 0x230], rax
0000000142047012  751b                 jne      0x14204702f
0000000142047014  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000142047018  4885c9               test     rcx, rcx
000000014204701b  741f                 je       0x14204703c
000000014204701d  e81ea00800           call     0x1420d1040
0000000142047022  84c0                 test     al, al
0000000142047024  7509                 jne      0x14204702f
0000000142047026  f7475000000200       test     dword ptr [rdi + 0x50], 0x20000
000000014204702d  740d                 je       0x14204703c
000000014204702f  ba04000000           mov      edx, 4
0000000142047034  488bcb               mov      rcx, rbx
0000000142047037  e8748dfbff           call     0x141fffdb0
000000014204703c  48837f1800           cmp      qword ptr [rdi + 0x18], 0
0000000142047041  740f                 je       0x142047052
0000000142047043  4c8bc5               mov      r8, rbp
0000000142047046  488d4fe0             lea      rcx, [rdi - 0x20]
000000014204704a  488bd3               mov      rdx, rbx
000000014204704d  e8ce380000           call     0x14204a920
0000000142047052  488bd3               mov      rdx, rbx
0000000142047055  488d4fe0             lea      rcx, [rdi - 0x20]
0000000142047059  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204705e  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142047063  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142047068  4883c420             add      rsp, 0x20
000000014204706c  5f                   pop      rdi
000000014204706d  e95e230000           jmp      0x1420493d0
