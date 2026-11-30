; 0x1420432d0..0x142043654 linear .pdata disassembly
00000001420432d0  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001420432d5  56                   push     rsi
00000001420432d6  4156                 push     r14
00000001420432d8  4157                 push     r15
00000001420432da  4883ec20             sub      rsp, 0x20
00000001420432de  488b8250020000       mov      rax, qword ptr [rdx + 0x250]
00000001420432e5  4032ed               xor      bpl, bpl
00000001420432e8  488bf1               mov      rsi, rcx
00000001420432eb  448b80d8060000       mov      r8d, dword ptr [rax + 0x6d8]
00000001420432f2  448981ac050000       mov      dword ptr [rcx + 0x5ac], r8d
00000001420432f9  448981a8050000       mov      dword ptr [rcx + 0x5a8], r8d
0000000142043300  4c8b8258020000       mov      r8, qword ptr [rdx + 0x258]
0000000142043307  ff82e4010000         inc      dword ptr [rdx + 0x1e4]
000000014204330d  41386830             cmp      byte ptr [r8 + 0x30], bpl
0000000142043311  0f84b7000000         je       0x1420433ce
0000000142043317  f6824802000001       test     byte ptr [rdx + 0x248], 1
000000014204331e  0f85aa000000         jne      0x1420433ce
0000000142043324  48b80000000000000008 movabs   rax, 0x800000000000000
000000014204332e  48858230020000       test     qword ptr [rdx + 0x230], rax
0000000142043335  0f8493000000         je       0x1420433ce
000000014204333b  418b4024             mov      eax, dword ptr [r8 + 0x24]
000000014204333f  41b901000000         mov      r9d, 1
0000000142043345  398214020000         cmp      dword ptr [rdx + 0x214], eax
000000014204334b  7423                 je       0x142043370
000000014204334d  418bc9               mov      ecx, r9d
0000000142043350  f0410fc14818         lock xadd dword ptr [r8 + 0x18], ecx
0000000142043356  418b4024             mov      eax, dword ptr [r8 + 0x24]
000000014204335a  4863c9               movsxd   rcx, ecx
000000014204335d  898a10020000         mov      dword ptr [rdx + 0x210], ecx
0000000142043363  898214020000         mov      dword ptr [rdx + 0x214], eax
0000000142043369  498b00               mov      rax, qword ptr [r8]
000000014204336c  488914c8             mov      qword ptr [rax + rcx*8], rdx
0000000142043370  418b4028             mov      eax, dword ptr [r8 + 0x28]
0000000142043374  39821c020000         cmp      dword ptr [rdx + 0x21c], eax
000000014204337a  7424                 je       0x1420433a0
000000014204337c  418bc9               mov      ecx, r9d
000000014204337f  f0410fc1481c         lock xadd dword ptr [r8 + 0x1c], ecx
0000000142043385  418b4028             mov      eax, dword ptr [r8 + 0x28]
0000000142043389  4863c9               movsxd   rcx, ecx
000000014204338c  898a18020000         mov      dword ptr [rdx + 0x218], ecx
0000000142043392  89821c020000         mov      dword ptr [rdx + 0x21c], eax
0000000142043398  498b4008             mov      rax, qword ptr [r8 + 8]
000000014204339c  488914c8             mov      qword ptr [rax + rcx*8], rdx
00000001420433a0  418b402c             mov      eax, dword ptr [r8 + 0x2c]
00000001420433a4  398224020000         cmp      dword ptr [rdx + 0x224], eax
00000001420433aa  7422                 je       0x1420433ce
00000001420433ac  f0450fc14820         lock xadd dword ptr [r8 + 0x20], r9d
00000001420433b2  418b402c             mov      eax, dword ptr [r8 + 0x2c]
00000001420433b6  898224020000         mov      dword ptr [rdx + 0x224], eax
00000001420433bc  44898a20020000       mov      dword ptr [rdx + 0x220], r9d
00000001420433c3  498b4010             mov      rax, qword ptr [r8 + 0x10]
00000001420433c7  4963c9               movsxd   rcx, r9d
00000001420433ca  488914c8             mov      qword ptr [rax + rcx*8], rdx
00000001420433ce  4c8b7608             mov      r14, qword ptr [rsi + 8]
00000001420433d2  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
00000001420433dc  4c63bef8020000       movsxd   r15, dword ptr [rsi + 0x2f8]
00000001420433e3  4c03f0               add      r14, rax
00000001420433e6  49c1ce22             ror      r14, 0x22
00000001420433ea  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
00000001420433f4  4c33f0               xor      r14, rax
00000001420433f7  49c1ce2b             ror      r14, 0x2b
00000001420433fb  4d85ff               test     r15, r15
00000001420433fe  0f8e3d020000         jle      0x142043641
0000000142043404  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142043409  48897c2448           mov      qword ptr [rsp + 0x48], rdi
000000014204340e  33ff                 xor      edi, edi
0000000142043410  488b9ef0020000       mov      rbx, qword ptr [rsi + 0x2f0]
0000000142043417  488b1cfb             mov      rbx, qword ptr [rbx + rdi*8]
000000014204341b  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
0000000142043422  4885c9               test     rcx, rcx
0000000142043425  0f8400020000         je       0x14204362b
000000014204342b  488b01               mov      rax, qword ptr [rcx]
000000014204342e  4c8bc3               mov      r8, rbx
0000000142043431  498bd6               mov      rdx, r14
0000000142043434  ff5010               call     qword ptr [rax + 0x10]
0000000142043437  0fb683b2000000       movzx    eax, byte ptr [rbx + 0xb2]
000000014204343e  84c0                 test     al, al
0000000142043440  0f84b9010000         je       0x1420435ff
0000000142043446  a801                 test     al, 1
0000000142043448  742d                 je       0x142043477
000000014204344a  8b8b80000000         mov      ecx, dword ptr [rbx + 0x80]
0000000142043450  e8ab1ecaff           call     0x141ce5300
0000000142043455  4885c0               test     rax, rax
0000000142043458  740f                 je       0x142043469
000000014204345a  80781400             cmp      byte ptr [rax + 0x14], 0
000000014204345e  7409                 je       0x142043469
0000000142043460  c683a000000004       mov      byte ptr [rbx + 0xa0], 4
0000000142043467  eb0e                 jmp      0x142043477
0000000142043469  8b9380000000         mov      edx, dword ptr [rbx + 0x80]
000000014204346f  488bcb               mov      rcx, rbx
0000000142043472  e8b907caff           call     0x141ce3c30
0000000142043477  f683b200000002       test     byte ptr [rbx + 0xb2], 2
000000014204347e  742e                 je       0x1420434ae
0000000142043480  8b8b84000000         mov      ecx, dword ptr [rbx + 0x84]
0000000142043486  e8751ecaff           call     0x141ce5300
000000014204348b  4885c0               test     rax, rax
000000014204348e  740f                 je       0x14204349f
0000000142043490  80781400             cmp      byte ptr [rax + 0x14], 0
0000000142043494  7409                 je       0x14204349f
0000000142043496  c683a100000004       mov      byte ptr [rbx + 0xa1], 4
000000014204349d  eb0f                 jmp      0x1420434ae
000000014204349f  8b9384000000         mov      edx, dword ptr [rbx + 0x84]
00000001420434a5  488d4b10             lea      rcx, [rbx + 0x10]
00000001420434a9  e88207caff           call     0x141ce3c30
00000001420434ae  f683b200000004       test     byte ptr [rbx + 0xb2], 4
00000001420434b5  742e                 je       0x1420434e5
00000001420434b7  8b8b88000000         mov      ecx, dword ptr [rbx + 0x88]
00000001420434bd  e83e1ecaff           call     0x141ce5300
00000001420434c2  4885c0               test     rax, rax
00000001420434c5  740f                 je       0x1420434d6
00000001420434c7  80781400             cmp      byte ptr [rax + 0x14], 0
00000001420434cb  7409                 je       0x1420434d6
00000001420434cd  c683a200000004       mov      byte ptr [rbx + 0xa2], 4
00000001420434d4  eb0f                 jmp      0x1420434e5
00000001420434d6  8b9388000000         mov      edx, dword ptr [rbx + 0x88]
00000001420434dc  488d4b20             lea      rcx, [rbx + 0x20]
00000001420434e0  e84b07caff           call     0x141ce3c30
00000001420434e5  f683b200000008       test     byte ptr [rbx + 0xb2], 8
00000001420434ec  742e                 je       0x14204351c
00000001420434ee  8b8b8c000000         mov      ecx, dword ptr [rbx + 0x8c]
00000001420434f4  e8071ecaff           call     0x141ce5300
00000001420434f9  4885c0               test     rax, rax
00000001420434fc  740f                 je       0x14204350d
00000001420434fe  80781400             cmp      byte ptr [rax + 0x14], 0
0000000142043502  7409                 je       0x14204350d
0000000142043504  c683a300000004       mov      byte ptr [rbx + 0xa3], 4
000000014204350b  eb0f                 jmp      0x14204351c
000000014204350d  8b938c000000         mov      edx, dword ptr [rbx + 0x8c]
0000000142043513  488d4b30             lea      rcx, [rbx + 0x30]
0000000142043517  e81407caff           call     0x141ce3c30
000000014204351c  f683b200000010       test     byte ptr [rbx + 0xb2], 0x10
0000000142043523  742e                 je       0x142043553
0000000142043525  8b8b90000000         mov      ecx, dword ptr [rbx + 0x90]
000000014204352b  e8d01dcaff           call     0x141ce5300
0000000142043530  4885c0               test     rax, rax
0000000142043533  740f                 je       0x142043544
0000000142043535  80781400             cmp      byte ptr [rax + 0x14], 0
0000000142043539  7409                 je       0x142043544
000000014204353b  c683a400000004       mov      byte ptr [rbx + 0xa4], 4
0000000142043542  eb0f                 jmp      0x142043553
0000000142043544  8b9390000000         mov      edx, dword ptr [rbx + 0x90]
000000014204354a  488d4b40             lea      rcx, [rbx + 0x40]
000000014204354e  e8dd06caff           call     0x141ce3c30
0000000142043553  f683b200000020       test     byte ptr [rbx + 0xb2], 0x20
000000014204355a  742e                 je       0x14204358a
000000014204355c  8b8b94000000         mov      ecx, dword ptr [rbx + 0x94]
0000000142043562  e8991dcaff           call     0x141ce5300
0000000142043567  4885c0               test     rax, rax
000000014204356a  740f                 je       0x14204357b
000000014204356c  80781400             cmp      byte ptr [rax + 0x14], 0
0000000142043570  7409                 je       0x14204357b
0000000142043572  c683a500000004       mov      byte ptr [rbx + 0xa5], 4
0000000142043579  eb0f                 jmp      0x14204358a
000000014204357b  8b9394000000         mov      edx, dword ptr [rbx + 0x94]
0000000142043581  488d4b50             lea      rcx, [rbx + 0x50]
0000000142043585  e8a606caff           call     0x141ce3c30
000000014204358a  f683b200000040       test     byte ptr [rbx + 0xb2], 0x40
0000000142043591  742e                 je       0x1420435c1
0000000142043593  8b8b98000000         mov      ecx, dword ptr [rbx + 0x98]
0000000142043599  e8621dcaff           call     0x141ce5300
000000014204359e  4885c0               test     rax, rax
00000001420435a1  740f                 je       0x1420435b2
00000001420435a3  80781400             cmp      byte ptr [rax + 0x14], 0
00000001420435a7  7409                 je       0x1420435b2
00000001420435a9  c683a600000004       mov      byte ptr [rbx + 0xa6], 4
00000001420435b0  eb0f                 jmp      0x1420435c1
00000001420435b2  8b9398000000         mov      edx, dword ptr [rbx + 0x98]
00000001420435b8  488d4b60             lea      rcx, [rbx + 0x60]
00000001420435bc  e86f06caff           call     0x141ce3c30
00000001420435c1  f683b200000080       test     byte ptr [rbx + 0xb2], 0x80
00000001420435c8  742e                 je       0x1420435f8
00000001420435ca  8b8b9c000000         mov      ecx, dword ptr [rbx + 0x9c]
00000001420435d0  e82b1dcaff           call     0x141ce5300
00000001420435d5  4885c0               test     rax, rax
00000001420435d8  740f                 je       0x1420435e9
00000001420435da  80781400             cmp      byte ptr [rax + 0x14], 0
00000001420435de  7409                 je       0x1420435e9
00000001420435e0  c683a700000004       mov      byte ptr [rbx + 0xa7], 4
00000001420435e7  eb0f                 jmp      0x1420435f8
00000001420435e9  8b939c000000         mov      edx, dword ptr [rbx + 0x9c]
00000001420435ef  488d4b70             lea      rcx, [rbx + 0x70]
00000001420435f3  e83806caff           call     0x141ce3c30
00000001420435f8  c683b200000000       mov      byte ptr [rbx + 0xb2], 0
00000001420435ff  80bbb300000000       cmp      byte ptr [rbx + 0xb3], 0
0000000142043606  7416                 je       0x14204361e
0000000142043608  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
000000014204360c  4c8bc6               mov      r8, rsi
000000014204360f  488bd1               mov      rdx, rcx
0000000142043612  488b8950020000       mov      rcx, qword ptr [rcx + 0x250]
0000000142043619  e8f2fcfeff           call     0x142033310
000000014204361e  80bbb000000000       cmp      byte ptr [rbx + 0xb0], 0
0000000142043625  0f97c1               seta     cl
0000000142043628  400ae9               or       bpl, cl
000000014204362b  48ffc7               inc      rdi
000000014204362e  493bff               cmp      rdi, r15
0000000142043631  0f8cd9fdffff         jl       0x142043410
0000000142043637  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
000000014204363c  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142043641  400fb6c5             movzx    eax, bpl
0000000142043645  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
000000014204364a  4883c420             add      rsp, 0x20
000000014204364e  415f                 pop      r15
0000000142043650  415e                 pop      r14
0000000142043652  5e                   pop      rsi
0000000142043653  c3                   ret      
