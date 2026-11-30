; 0x14204ad40..0x14204af35 linear .pdata disassembly
000000014204ad40  4053                 push     rbx
000000014204ad42  55                   push     rbp
000000014204ad43  56                   push     rsi
000000014204ad44  57                   push     rdi
000000014204ad45  4156                 push     r14
000000014204ad47  4883ec30             sub      rsp, 0x30
000000014204ad4b  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204ad4f  4c8d4c2460           lea      r9, [rsp + 0x60]
000000014204ad54  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204ad5e  4c8d442468           lea      r8, [rsp + 0x68]
000000014204ad63  4803d8               add      rbx, rax
000000014204ad66  4c8bf2               mov      r14, rdx
000000014204ad69  48c1cb22             ror      rbx, 0x22
000000014204ad6d  488d542428           lea      rdx, [rsp + 0x28]
000000014204ad72  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204ad7c  488bf1               mov      rsi, rcx
000000014204ad7f  4833d8               xor      rbx, rax
000000014204ad82  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204ad87  48c1cb2b             ror      rbx, 0x2b
000000014204ad8b  e8f071fbff           call     0x142001f80
000000014204ad90  448b442460           mov      r8d, dword ptr [rsp + 0x60]
000000014204ad95  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
000000014204ad99  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204ada1  488bea               mov      rbp, rdx
000000014204ada4  4823542428           and      rdx, qword ptr [rsp + 0x28]
000000014204ada9  48236c2420           and      rbp, qword ptr [rsp + 0x20]
000000014204adae  488bc2               mov      rax, rdx
000000014204adb1  48d1e8               shr      rax, 1
000000014204adb4  48d3ed               shr      rbp, cl
000000014204adb7  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204adc1  4823c1               and      rax, rcx
000000014204adc4  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204adce  482bd0               sub      rdx, rax
000000014204add1  488bc2               mov      rax, rdx
000000014204add4  4823d1               and      rdx, rcx
000000014204add7  48c1e802             shr      rax, 2
000000014204addb  4823c1               and      rax, rcx
000000014204adde  4803c2               add      rax, rdx
000000014204ade1  488bc8               mov      rcx, rax
000000014204ade4  48c1e904             shr      rcx, 4
000000014204ade8  4803c8               add      rcx, rax
000000014204adeb  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204adf5  4823c8               and      rcx, rax
000000014204adf8  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204ae02  480fafc8             imul     rcx, rax
000000014204ae06  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204ae0f  48c1e938             shr      rcx, 0x38
000000014204ae13  4803c8               add      rcx, rax
000000014204ae16  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204ae1d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204ae21  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204ae2b  48c1ca38             ror      rdx, 0x38
000000014204ae2f  488d4c2478           lea      rcx, [rsp + 0x78]
000000014204ae34  4803d0               add      rdx, rax
000000014204ae37  488b055ae7b201       mov      rax, qword ptr [rip + 0x1b2e75a]
000000014204ae3e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204ae45  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204ae4f  4833d0               xor      rdx, rax
000000014204ae52  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204ae5c  482bd0               sub      rdx, rax
000000014204ae5f  0fb6058dd27f01       movzx    eax, byte ptr [rip + 0x17fd28d]
000000014204ae66  4833d0               xor      rdx, rax
000000014204ae69  4889542478           mov      qword ptr [rsp + 0x78], rdx
000000014204ae6e  e8cd854ffe           call     0x140543440
000000014204ae73  80e7ff               and      bh, 0xff
000000014204ae76  c0e100               shl      cl, 0
000000014204ae79  731c                 jae      0x14204ae97
000000014204ae7b  90                   nop      
000000014204ae7c  90                   nop      
000000014204ae7d  81c76f9f6b25         add      edi, 0x256b9f6f
000000014204ae83  f6da                 neg      dl
000000014204ae85  80c512               add      ch, 0x12
000000014204ae88  e83d390100           call     0x14205e7ca
000000014204ae8d  83c6db               add      esi, -0x25
000000014204ae90  81c021a862e6         add      eax, 0xe662a821
000000014204ae96  e873150000           call     0x14204c40e
000000014204ae9b  e8df5b0000           call     0x142050a7f
000000014204aea0  c7c55114b4cb         mov      ebp, 0xcbb41451
000000014204aea6  58                   pop      rax
000000014204aea7  6b9f927484a3c6       imul     ebx, dword ptr [rdi - 0x5c7b8b6e], -0x3a
000000014204aeae  488b442478           mov      rax, qword ptr [rsp + 0x78]
000000014204aeb3  f7dd                 neg      ebp
000000014204aeb5  488bf8               mov      rdi, rax
000000014204aeb8  48c1e815             shr      rax, 0x15
000000014204aebc  48c1e72b             shl      rdi, 0x2b
000000014204aec0  480bf8               or       rdi, rax
000000014204aec3  4863c5               movsxd   rax, ebp
000000014204aec6  4823f8               and      rdi, rax
000000014204aec9  48837e3800           cmp      qword ptr [rsi + 0x38], 0
000000014204aece  7424                 je       0x14204aef4
000000014204aed0  488b9fa8020000       mov      rbx, qword ptr [rdi + 0x2a8]
000000014204aed7  4885db               test     rbx, rbx
000000014204aeda  7418                 je       0x14204aef4
000000014204aedc  0f1f4000             nop      dword ptr [rax]
000000014204aee0  488bcb               mov      rcx, rbx
000000014204aee3  e8c84afbff           call     0x141fff9b0
000000014204aee8  488b9ba0020000       mov      rbx, qword ptr [rbx + 0x2a0]
000000014204aeef  4885db               test     rbx, rbx
000000014204aef2  75ec                 jne      0x14204aee0
000000014204aef4  488b8ee8000000       mov      rcx, qword ptr [rsi + 0xe8]
000000014204aefb  4885c9               test     rcx, rcx
000000014204aefe  7405                 je       0x14204af05
000000014204af00  e8cba2adff           call     0x141b251d0
000000014204af05  834e7001             or       dword ptr [rsi + 0x70], 1
000000014204af09  4c89b6e8000000       mov      qword ptr [rsi + 0xe8], r14
000000014204af10  4885ff               test     rdi, rdi
000000014204af13  7415                 je       0x14204af2a
000000014204af15  488bcf               mov      rcx, rdi
000000014204af18  e8034ffbff           call     0x141fffe20
000000014204af1d  ba01000000           mov      edx, 1
000000014204af22  488bcf               mov      rcx, rdi
000000014204af25  e8a61258fe           call     0x1405cc1d0
000000014204af2a  4883c430             add      rsp, 0x30
000000014204af2e  415e                 pop      r14
000000014204af30  5f                   pop      rdi
000000014204af31  5e                   pop      rsi
000000014204af32  5d                   pop      rbp
000000014204af33  5b                   pop      rbx
000000014204af34  c3                   ret      
