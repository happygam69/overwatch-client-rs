; 0x140cbb020..0x140cbb25a linear .pdata disassembly
0000000140cbb020  4057                 push     rdi
0000000140cbb022  4883ec40             sub      rsp, 0x40
0000000140cbb026  488bf9               mov      rdi, rcx
0000000140cbb029  4584c0               test     r8b, r8b
0000000140cbb02c  755c                 jne      0x140cbb08a
0000000140cbb02e  84d2                 test     dl, dl
0000000140cbb030  0f8414020000         je       0x140cbb24a
0000000140cbb036  4584c9               test     r9b, r9b
0000000140cbb039  0f840b020000         je       0x140cbb24a
0000000140cbb03f  f781d01000000c008000 test     dword ptr [rcx + 0x10d0], 0x80000c
0000000140cbb049  0f85fb010000         jne      0x140cbb24a
0000000140cbb04f  8b8120150000         mov      eax, dword ptr [rcx + 0x1520]
0000000140cbb055  3b058dd04c03         cmp      eax, dword ptr [rip + 0x34cd08d]
0000000140cbb05b  7410                 je       0x140cbb06d
0000000140cbb05d  25ffffff1f           and      eax, 0x1fffffff
0000000140cbb062  3dffffff1f           cmp      eax, 0x1fffffff
0000000140cbb067  0f85dd010000         jne      0x140cbb24a
0000000140cbb06d  f30f108194040000     movss    xmm0, dword ptr [rcx + 0x494]
0000000140cbb075  f30f59057b5f2c02     mulss    xmm0, dword ptr [rip + 0x22c5f7b]
0000000140cbb07d  0f2f81f4050000       comiss   xmm0, dword ptr [rcx + 0x5f4]
0000000140cbb084  0f87c0010000         ja       0x140cbb24a
0000000140cbb08a  48895c2458           mov      qword ptr [rsp + 0x58], rbx
0000000140cbb08f  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000140cbb094  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cbb098  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cbb09d  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cbb0a7  4889742468           mov      qword ptr [rsp + 0x68], rsi
0000000140cbb0ac  4803d8               add      rbx, rax
0000000140cbb0af  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbb0b4  48c1cb22             ror      rbx, 0x22
0000000140cbb0b8  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140cbb0bd  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cbb0c7  4833d8               xor      rbx, rax
0000000140cbb0ca  48c1cb2b             ror      rbx, 0x2b
0000000140cbb0ce  e83d1f0900           call     0x140d4d010
0000000140cbb0d3  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000140cbb0d8  8b4c2450             mov      ecx, dword ptr [rsp + 0x50]
0000000140cbb0dc  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cbb0e4  488bf2               mov      rsi, rdx
0000000140cbb0e7  4823542430           and      rdx, qword ptr [rsp + 0x30]
0000000140cbb0ec  4823742428           and      rsi, qword ptr [rsp + 0x28]
0000000140cbb0f1  488bc2               mov      rax, rdx
0000000140cbb0f4  48d1e8               shr      rax, 1
0000000140cbb0f7  48d3ee               shr      rsi, cl
0000000140cbb0fa  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cbb104  4823c1               and      rax, rcx
0000000140cbb107  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cbb111  482bd0               sub      rdx, rax
0000000140cbb114  488bc2               mov      rax, rdx
0000000140cbb117  4823d1               and      rdx, rcx
0000000140cbb11a  48c1e802             shr      rax, 2
0000000140cbb11e  4823c1               and      rax, rcx
0000000140cbb121  4803c2               add      rax, rdx
0000000140cbb124  488bc8               mov      rcx, rax
0000000140cbb127  48c1e904             shr      rcx, 4
0000000140cbb12b  4803c8               add      rcx, rax
0000000140cbb12e  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cbb138  4823c8               and      rcx, rax
0000000140cbb13b  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cbb145  480fafc8             imul     rcx, rax
0000000140cbb149  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cbb152  48c1e938             shr      rcx, 0x38
0000000140cbb156  4803c8               add      rcx, rax
0000000140cbb159  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cbb160  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cbb164  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cbb16e  48c1ca38             ror      rdx, 0x38
0000000140cbb172  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cbb177  4803d0               add      rdx, rax
0000000140cbb17a  488b0517e4eb02       mov      rax, qword ptr [rip + 0x2ebe417]
0000000140cbb181  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cbb188  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cbb192  4833d0               xor      rdx, rax
0000000140cbb195  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cbb19f  482bd0               sub      rdx, rax
0000000140cbb1a2  0fb6054acfb802       movzx    eax, byte ptr [rip + 0x2b8cf4a]
0000000140cbb1a9  4833d0               xor      rdx, rax
0000000140cbb1ac  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000140cbb1b1  e88a8288ff           call     0x140543440
0000000140cbb1b6  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140cbb1bb  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbb1c0  80e6ff               and      dh, 0xff
0000000140cbb1c3  7319                 jae      0x140cbb1de
0000000140cbb1c5  90                   nop      
0000000140cbb1c6  90                   nop      
0000000140cbb1c7  6690                 nop      
0000000140cbb1c9  c6c691               mov      dh, 0x91
0000000140cbb1cc  80ef5a               sub      bh, 0x5a
0000000140cbb1cf  c6c7ce               mov      bh, 0xce
0000000140cbb1d2  80efb9               sub      bh, 0xb9
0000000140cbb1d5  51                   push     rcx
0000000140cbb1d6  e8860f0000           call     0x140cbc161
0000000140cbb1db  7c99                 jl       0x140cbb176
0000000140cbb1dd  e8731b0000           call     0x140cbcd55
0000000140cbb1e2  80ed93               sub      ch, 0x93
0000000140cbb1e5  81e8479595e3         sub      eax, 0xe3959547
0000000140cbb1eb  0f31                 rdtsc    
0000000140cbb1ed  81ee5ef2711a         sub      esi, 0x1a71f25e
0000000140cbb1f3  80ac9334276abe50     sub      byte ptr [rbx + rdx*4 - 0x4195d8cc], 0x50
0000000140cbb1fb  488b442420           mov      rax, qword ptr [rsp + 0x20]
0000000140cbb200  f7de                 neg      esi
0000000140cbb202  488bc8               mov      rcx, rax
0000000140cbb205  48c1e815             shr      rax, 0x15
0000000140cbb209  48c1e12b             shl      rcx, 0x2b
0000000140cbb20d  480bc8               or       rcx, rax
0000000140cbb210  4863c6               movsxd   rax, esi
0000000140cbb213  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000140cbb218  4823c8               and      rcx, rax
0000000140cbb21b  7435                 je       0x140cbb252
0000000140cbb21d  80b9410d000000       cmp      byte ptr [rcx + 0xd41], 0
0000000140cbb224  7524                 jne      0x140cbb24a
0000000140cbb226  488d81600c0000       lea      rax, [rcx + 0xc60]
0000000140cbb22d  4885c0               test     rax, rax
0000000140cbb230  7406                 je       0x140cbb238
0000000140cbb232  f6403001             test     byte ptr [rax + 0x30], 1
0000000140cbb236  7512                 jne      0x140cbb24a
0000000140cbb238  8b87d8100000         mov      eax, dword ptr [rdi + 0x10d8]
0000000140cbb23e  394160               cmp      dword ptr [rcx + 0x60], eax
0000000140cbb241  0f94c0               sete     al
0000000140cbb244  4883c440             add      rsp, 0x40
0000000140cbb248  5f                   pop      rdi
0000000140cbb249  c3                   ret      
0000000140cbb24a  32c0                 xor      al, al
0000000140cbb24c  4883c440             add      rsp, 0x40
0000000140cbb250  5f                   pop      rdi
0000000140cbb251  c3                   ret      
0000000140cbb252  b001                 mov      al, 1
0000000140cbb254  4883c440             add      rsp, 0x40
0000000140cbb258  5f                   pop      rdi
0000000140cbb259  c3                   ret      
