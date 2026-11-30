; 0x1420442c0..0x1420444a8 linear .pdata disassembly
00000001420442c0  4053                 push     rbx
00000001420442c2  56                   push     rsi
00000001420442c3  57                   push     rdi
00000001420442c4  4883ec30             sub      rsp, 0x30
00000001420442c8  488b5908             mov      rbx, qword ptr [rcx + 8]
00000001420442cc  4c8d4c2450           lea      r9, [rsp + 0x50]
00000001420442d1  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
00000001420442db  66c781b10500000000   mov      word ptr [rcx + 0x5b1], 0
00000001420442e4  4803d8               add      rbx, rax
00000001420442e7  c681b0050000ff       mov      byte ptr [rcx + 0x5b0], 0xff
00000001420442ee  48c1cb22             ror      rbx, 0x22
00000001420442f2  4c8d442460           lea      r8, [rsp + 0x60]
00000001420442f7  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142044301  488d542428           lea      rdx, [rsp + 0x28]
0000000142044306  4833d8               xor      rbx, rax
0000000142044309  488bf9               mov      rdi, rcx
000000014204430c  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142044311  48c1cb2b             ror      rbx, 0x2b
0000000142044315  e866dcfbff           call     0x142001f80
000000014204431a  448b442450           mov      r8d, dword ptr [rsp + 0x50]
000000014204431f  8b4c2460             mov      ecx, dword ptr [rsp + 0x60]
0000000142044323  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204432b  488bf2               mov      rsi, rdx
000000014204432e  4823542428           and      rdx, qword ptr [rsp + 0x28]
0000000142044333  4823742420           and      rsi, qword ptr [rsp + 0x20]
0000000142044338  488bc2               mov      rax, rdx
000000014204433b  48d1e8               shr      rax, 1
000000014204433e  48d3ee               shr      rsi, cl
0000000142044341  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204434b  4823c1               and      rax, rcx
000000014204434e  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142044358  482bd0               sub      rdx, rax
000000014204435b  488bc2               mov      rax, rdx
000000014204435e  4823d1               and      rdx, rcx
0000000142044361  48c1e802             shr      rax, 2
0000000142044365  4823c1               and      rax, rcx
0000000142044368  4803c2               add      rax, rdx
000000014204436b  488bc8               mov      rcx, rax
000000014204436e  48c1e904             shr      rcx, 4
0000000142044372  4803c8               add      rcx, rax
0000000142044375  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204437f  4823c8               and      rcx, rax
0000000142044382  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204438c  480fafc8             imul     rcx, rax
0000000142044390  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142044399  48c1e938             shr      rcx, 0x38
000000014204439d  4803c8               add      rcx, rax
00000001420443a0  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
00000001420443a7  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001420443ab  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
00000001420443b5  48c1ca38             ror      rdx, 0x38
00000001420443b9  488d4c2468           lea      rcx, [rsp + 0x68]
00000001420443be  4803d0               add      rdx, rax
00000001420443c1  488b05d051b301       mov      rax, qword ptr [rip + 0x1b351d0]
00000001420443c8  48339098010000       xor      rdx, qword ptr [rax + 0x198]
00000001420443cf  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
00000001420443d9  4833d0               xor      rdx, rax
00000001420443dc  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
00000001420443e6  482bd0               sub      rdx, rax
00000001420443e9  0fb605033d8001       movzx    eax, byte ptr [rip + 0x1803d03]
00000001420443f0  4833d0               xor      rdx, rax
00000001420443f3  4889542468           mov      qword ptr [rsp + 0x68], rdx
00000001420443f8  e843f04ffe           call     0x140543440
00000001420443fd  0f1f00               nop      dword ptr [rax]
0000000142044400  24ff                 and      al, 0xff
0000000142044402  c0f600               sal      dh, 0
0000000142044405  7326                 jae      0x14204442d
0000000142044407  90                   nop      
0000000142044408  90                   nop      
0000000142044409  80c693               add      dh, 0x93
000000014204440c  5d                   pop      rbp
000000014204440d  80ed4c               sub      ch, 0x4c
0000000142044410  6a4f                 push     0x4f
0000000142044412  75f9                 jne      0x14204440d
0000000142044414  c7c2f8e4169b         mov      edx, 0x9b16e4f8
000000014204441a  54                   push     rsp
000000014204441b  81ed10f2ebcb         sub      ebp, 0xcbebf210
0000000142044421  6a5f                 push     0x5f
0000000142044423  c6c26b               mov      dl, 0x6b
0000000142044426  54                   push     rsp
0000000142044427  c6c031               mov      al, 0x31
000000014204442a  81eeba730c2e         sub      esi, 0x2e0c73ba
0000000142044430  81c58abaeaf8         add      ebp, 0xf8eaba8a
0000000142044436  c1b23ca152488b       sal      dword ptr [rdx + 0x4852a13c], 0x8b
000000014204443d  442468               and      al, 0x68
0000000142044440  f7de                 neg      esi
0000000142044442  488bc8               mov      rcx, rax
0000000142044445  48ba1dbe86fb3331be74 movabs   rdx, 0x74be3133fb86be1d
000000014204444f  48c1e815             shr      rax, 0x15
0000000142044453  48c1e12b             shl      rcx, 0x2b
0000000142044457  480bc8               or       rcx, rax
000000014204445a  4863c6               movsxd   rax, esi
000000014204445d  4823c8               and      rcx, rax
0000000142044460  488bc7               mov      rax, rdi
0000000142044463  48c1c83b             ror      rax, 0x3b
0000000142044467  4833c2               xor      rax, rdx
000000014204446a  48baee0bfad39bd6b73c movabs   rdx, 0x3cb7d69bd3fa0bee
0000000142044474  4803c2               add      rax, rdx
0000000142044477  ba10000000           mov      edx, 0x10
000000014204447c  48898160020000       mov      qword ptr [rcx + 0x260], rax
0000000142044483  48894f18             mov      qword ptr [rdi + 0x18], rcx
0000000142044487  488d8f90050000       lea      rcx, [rdi + 0x590]
000000014204448e  e89defbdff           call     0x141c23430
0000000142044493  b001                 mov      al, 1
0000000142044495  48c787a005000000000000 mov      qword ptr [rdi + 0x5a0], 0
00000001420444a0  4883c430             add      rsp, 0x30
00000001420444a4  5f                   pop      rdi
00000001420444a5  5e                   pop      rsi
00000001420444a6  5b                   pop      rbx
00000001420444a7  c3                   ret      
