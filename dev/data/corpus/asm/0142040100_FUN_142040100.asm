; 0x142040100..0x14204045e linear .pdata disassembly
0000000142040100  4053                 push     rbx
0000000142040102  56                   push     rsi
0000000142040103  4156                 push     r14
0000000142040105  4883ec30             sub      rsp, 0x30
0000000142040109  488bd9               mov      rbx, rcx
000000014204010c  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000142040116  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
0000000142040120  410fb6f0             movzx    esi, r8b
0000000142040124  48030d5dee9601       add      rcx, qword ptr [rip + 0x196ee5d]
000000014204012b  440fb6f2             movzx    r14d, dl
000000014204012f  4833c8               xor      rcx, rax
0000000142040132  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014204013c  4803c8               add      rcx, rax
000000014204013f  488b01               mov      rax, qword ptr [rcx]
0000000142040142  ff9098080000         call     qword ptr [rax + 0x898]
0000000142040148  84c0                 test     al, al
000000014204014a  0f8405030000         je       0x142040455
0000000142040150  4883bb0808000000     cmp      qword ptr [rbx + 0x808], 0
0000000142040158  0f84f7020000         je       0x142040455
000000014204015e  8b8310080000         mov      eax, dword ptr [rbx + 0x810]
0000000142040164  90                   nop      
0000000142040165  85c0                 test     eax, eax
0000000142040167  0f84e8020000         je       0x142040455
000000014204016d  80bb1207000000       cmp      byte ptr [rbx + 0x712], 0
0000000142040174  0f85db020000         jne      0x142040455
000000014204017a  488b8308080000       mov      rax, qword ptr [rbx + 0x808]
0000000142040181  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000142040186  33ed                 xor      ebp, ebp
0000000142040188  4c6380a0000000       movsxd   r8, dword ptr [rax + 0xa0]
000000014204018f  8b90a8000000         mov      edx, dword ptr [rax + 0xa8]
0000000142040195  4239ac8360050000     cmp      dword ptr [rbx + r8*4 + 0x560], ebp
000000014204019d  7508                 jne      0x1420401a7
000000014204019f  85d2                 test     edx, edx
00000001420401a1  0f8ea3020000         jle      0x14204044a
00000001420401a7  488b8380050000       mov      rax, qword ptr [rbx + 0x580]
00000001420401ae  4a8b8cc348050000     mov      rcx, qword ptr [rbx + r8*8 + 0x548]
00000001420401b6  4a8984c348050000     mov      qword ptr [rbx + r8*8 + 0x548], rax
00000001420401be  48898b80050000       mov      qword ptr [rbx + 0x580], rcx
00000001420401c5  b980050000           mov      ecx, 0x580
00000001420401ca  428b848360050000     mov      eax, dword ptr [rbx + r8*4 + 0x560]
00000001420401d2  898390050000         mov      dword ptr [rbx + 0x590], eax
00000001420401d8  b8f0040000           mov      eax, 0x4f0
00000001420401dd  42ff84836c050000     inc      dword ptr [rbx + r8*4 + 0x56c]
00000001420401e5  48897c2458           mov      qword ptr [rsp + 0x58], rdi
00000001420401ea  85d2                 test     edx, edx
00000001420401ec  4c89642460           mov      qword ptr [rsp + 0x60], r12
00000001420401f1  0f4ec1               cmovle   eax, ecx
00000001420401f4  4289ac8360050000     mov      dword ptr [rbx + r8*4 + 0x560], ebp
00000001420401fc  4c897c2468           mov      qword ptr [rsp + 0x68], r15
0000000142040201  b990050000           mov      ecx, 0x590
0000000142040206  4c8b3c18             mov      r15, qword ptr [rax + rbx]
000000014204020a  b8f8040000           mov      eax, 0x4f8
000000014204020f  0f4ec1               cmovle   eax, ecx
0000000142040212  8b3c18               mov      edi, dword ptr [rax + rbx]
0000000142040215  e8a647beff           call     0x141c249c0
000000014204021a  8bcd                 mov      ecx, ebp
000000014204021c  878bd8040000         xchg     dword ptr [rbx + 0x4d8], ecx
0000000142040222  8d5001               lea      edx, [rax + 1]
0000000142040225  4584f6               test     r14b, r14b
0000000142040228  0f84c9000000         je       0x1420402f7
000000014204022e  80bb1507000001       cmp      byte ptr [rbx + 0x715], 1
0000000142040235  0f85bc000000         jne      0x1420402f7
000000014204023b  8d0412               lea      eax, [rdx + rdx]
000000014204023e  3bf8                 cmp      edi, eax
0000000142040240  0f86b1000000         jbe      0x1420402f7
0000000142040246  85d2                 test     edx, edx
0000000142040248  0f84e1010000         je       0x14204042f
000000014204024e  448d77ff             lea      r14d, [rdi - 1]
0000000142040252  8bfa                 mov      edi, edx
0000000142040254  4c8d259503a601       lea      r12, [rip + 0x1a60395]
000000014204025b  0f1f440000           nop      dword ptr [rax + rax]
0000000142040260  40382d9403a601       cmp      byte ptr [rip + 0x1a60394], bpl
0000000142040267  7441                 je       0x1420402aa
0000000142040269  f7058503a601ffffff00 test     dword ptr [rip + 0x1a60385], 0xffffff
0000000142040273  8bc5                 mov      eax, ebp
0000000142040275  762c                 jbe      0x1420402a3
0000000142040277  660f1f840000000000   nop      word ptr [rax + rax]
0000000142040280  8bc8                 mov      ecx, eax
0000000142040282  ffc0                 inc      eax
0000000142040284  4a8d1421             lea      rdx, [rcx + r12]
0000000142040288  83e107               and      ecx, 7
000000014204028b  420fb60c21           movzx    ecx, byte ptr [rcx + r12]
0000000142040290  304a0c               xor      byte ptr [rdx + 0xc], cl
0000000142040293  8b0d5f03a601         mov      ecx, dword ptr [rip + 0x1a6035f]
0000000142040299  81e1ffffff00         and      ecx, 0xffffff
000000014204029f  3bc1                 cmp      eax, ecx
00000001420402a1  72dd                 jb       0x142040280
00000001420402a3  40882d5103a601       mov      byte ptr [rip + 0x1a60351], bpl
00000001420402aa  4c8d054b03a601       lea      r8, [rip + 0x1a6034b]
00000001420402b1  ba18000000           mov      edx, 0x18
00000001420402b6  488d0d73ebfeff       lea      rcx, [rip - 0x1148d]
00000001420402bd  e8ce46beff           call     0x141c24990
00000001420402c2  488bd0               mov      rdx, rax
00000001420402c5  488b4808             mov      rcx, qword ptr [rax + 8]
00000001420402c9  488919               mov      qword ptr [rcx], rbx
00000001420402cc  4c897908             mov      qword ptr [rcx + 8], r15
00000001420402d0  40886915             mov      byte ptr [rcx + 0x15], bpl
00000001420402d4  44897110             mov      dword ptr [rcx + 0x10], r14d
00000001420402d8  40887114             mov      byte ptr [rcx + 0x14], sil
00000001420402dc  488b8b78070000       mov      rcx, qword ptr [rbx + 0x778]
00000001420402e3  e80887c2ff           call     0x141c689f0
00000001420402e8  4883ef01             sub      rdi, 1
00000001420402ec  0f856effffff         jne      0x142040260
00000001420402f2  e938010000           jmp      0x14204042f
00000001420402f7  488b83a8060000       mov      rax, qword ptr [rbx + 0x6a8]
00000001420402fe  48b93c5c868c8656be4b movabs   rcx, 0x4bbe56868c865c3c
0000000142040308  482bc1               sub      rax, rcx
000000014204030b  48b98e000c5cd2fc064d movabs   rcx, 0x4d06fcd25c0c008e
0000000142040315  4833c1               xor      rax, rcx
0000000142040318  48b96a3e573863a13a6c movabs   rcx, 0x6c3aa16338573e6a
0000000142040322  4803c8               add      rcx, rax
0000000142040325  7422                 je       0x142040349
0000000142040327  483929               cmp      qword ptr [rcx], rbp
000000014204032a  741d                 je       0x142040349
000000014204032c  448d47ff             lea      r8d, [rdi - 1]
0000000142040330  40886c2420           mov      byte ptr [rsp + 0x20], bpl
0000000142040335  440fb6ce             movzx    r9d, sil
0000000142040339  498bd7               mov      rdx, r15
000000014204033c  488bcb               mov      rcx, rbx
000000014204033f  e89c65feff           call     0x1420268e0
0000000142040344  e9e6000000           jmp      0x14204042f
0000000142040349  b801000000           mov      eax, 1
000000014204034e  f00fc183d8040000     lock xadd dword ptr [rbx + 0x4d8], eax
0000000142040356  448d77ff             lea      r14d, [rdi - 1]
000000014204035a  413bc6               cmp      eax, r14d
000000014204035d  0f8fcc000000         jg       0x14204042f
0000000142040363  41bcffff0000         mov      r12d, 0xffff
0000000142040369  0f1f8000000000       nop      dword ptr [rax]
0000000142040370  4898                 cdqe     
0000000142040372  498b3cc7             mov      rdi, qword ptr [r15 + rax*8]
0000000142040376  4885ff               test     rdi, rdi
0000000142040379  0f849a000000         je       0x142040419
000000014204037f  440fb78f2c020000     movzx    r9d, word ptr [rdi + 0x22c]
0000000142040387  66453bcc             cmp      r9w, r12w
000000014204038b  0f8488000000         je       0x142040419
0000000142040391  4c8b8308080000       mov      r8, qword ptr [rbx + 0x808]
0000000142040398  496388a0000000       movsxd   rcx, dword ptr [r8 + 0xa0]
000000014204039f  488d1489             lea      rdx, [rcx + rcx*4]
00000001420403a3  498b44d028           mov      rax, qword ptr [r8 + rdx*8 + 0x28]
00000001420403a8  4d8d1cd0             lea      r11, [r8 + rdx*8]
00000001420403ac  4b8d1449             lea      rdx, [r9 + r9*2]
00000001420403b0  4c8d1490             lea      r10, [rax + rdx*4]
00000001420403b4  b801000000           mov      eax, 1
00000001420403b9  418b5204             mov      edx, dword ptr [r10 + 4]
00000001420403bd  448bca               mov      r9d, edx
00000001420403c0  d3e0                 shl      eax, cl
00000001420403c2  41c1e918             shr      r9d, 0x18
00000001420403c6  4423c8               and      r9d, eax
00000001420403c9  41f7c10f000000       test     r9d, 0xf
00000001420403d0  410f94c0             sete     r8b
00000001420403d4  c1e018               shl      eax, 0x18
00000001420403d7  0bc2                 or       eax, edx
00000001420403d9  81e2fffffff0         and      edx, 0xf0ffffff
00000001420403df  250000000f           and      eax, 0xf000000
00000001420403e4  33c2                 xor      eax, edx
00000001420403e6  418b12               mov      edx, dword ptr [r10]
00000001420403e9  c1e207               shl      edx, 7
00000001420403ec  41894204             mov      dword ptr [r10 + 4], eax
00000001420403f0  49035338             add      rdx, qword ptr [r11 + 0x38]
00000001420403f4  41f7c10f000000       test     r9d, 0xf
00000001420403fb  7410                 je       0x14204040d
00000001420403fd  488b87e0010000       mov      rax, qword ptr [rdi + 0x1e0]
0000000142040404  483982b0000000       cmp      qword ptr [rdx + 0xb0], rax
000000014204040b  740c                 je       0x142040419
000000014204040d  440fb6ce             movzx    r9d, sil
0000000142040411  488bcf               mov      rcx, rdi
0000000142040414  e8b769fcff           call     0x142006dd0
0000000142040419  b801000000           mov      eax, 1
000000014204041e  f00fc183d8040000     lock xadd dword ptr [rbx + 0x4d8], eax
0000000142040426  413bc6               cmp      eax, r14d
0000000142040429  0f8e41ffffff         jle      0x142040370
000000014204042f  4c8b7c2468           mov      r15, qword ptr [rsp + 0x68]
0000000142040434  4c8b642460           mov      r12, qword ptr [rsp + 0x60]
0000000142040439  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
000000014204043e  4080fe01             cmp      sil, 1
0000000142040442  7506                 jne      0x14204044a
0000000142040444  89ab90050000         mov      dword ptr [rbx + 0x590], ebp
000000014204044a  87ab10080000         xchg     dword ptr [rbx + 0x810], ebp
0000000142040450  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000142040455  4883c430             add      rsp, 0x30
0000000142040459  415e                 pop      r14
000000014204045b  5e                   pop      rsi
000000014204045c  5b                   pop      rbx
000000014204045d  c3                   ret      
