; 0x14204e290..0x14204e6d5 linear .pdata disassembly
000000014204e290  4c8bdc               mov      r11, rsp
000000014204e293  53                   push     rbx
000000014204e294  56                   push     rsi
000000014204e295  57                   push     rdi
000000014204e296  4883ec50             sub      rsp, 0x50
000000014204e29a  488b5920             mov      rbx, qword ptr [rcx + 0x20]
000000014204e29e  488bfa               mov      rdi, rdx
000000014204e2a1  488bf1               mov      rsi, rcx
000000014204e2a4  8b83c8000000         mov      eax, dword ptr [rbx + 0xc8]
000000014204e2aa  25ff000000           and      eax, 0xff
000000014204e2af  0f85c2010000         jne      0x14204e477
000000014204e2b5  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204e2b9  4d8d4b08             lea      r9, [r11 + 8]
000000014204e2bd  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204e2c7  4d8d4318             lea      r8, [r11 + 0x18]
000000014204e2cb  4803d8               add      rbx, rax
000000014204e2ce  498d53c0             lea      rdx, [r11 - 0x40]
000000014204e2d2  48c1cb22             ror      rbx, 0x22
000000014204e2d6  498d4bb8             lea      rcx, [r11 - 0x48]
000000014204e2da  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204e2e4  4833d8               xor      rbx, rax
000000014204e2e7  48c1cb2b             ror      rbx, 0x2b
000000014204e2eb  e8903cfbff           call     0x142001f80
000000014204e2f0  448b442470           mov      r8d, dword ptr [rsp + 0x70]
000000014204e2f5  49b95555555555555555 movabs   r9, 0x5555555555555555
000000014204e2ff  8b8c2480000000       mov      ecx, dword ptr [rsp + 0x80]
000000014204e306  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204e30e  488bf2               mov      rsi, rdx
000000014204e311  4823542428           and      rdx, qword ptr [rsp + 0x28]
000000014204e316  4823742420           and      rsi, qword ptr [rsp + 0x20]
000000014204e31b  488bc2               mov      rax, rdx
000000014204e31e  48d1e8               shr      rax, 1
000000014204e321  4923c1               and      rax, r9
000000014204e324  48d3ee               shr      rsi, cl
000000014204e327  482bd0               sub      rdx, rax
000000014204e32a  49b93333333333333333 movabs   r9, 0x3333333333333333
000000014204e334  488bc2               mov      rax, rdx
000000014204e337  4923d1               and      rdx, r9
000000014204e33a  48c1e802             shr      rax, 2
000000014204e33e  4923c1               and      rax, r9
000000014204e341  4803c2               add      rax, rdx
000000014204e344  488bc8               mov      rcx, rax
000000014204e347  48c1e904             shr      rcx, 4
000000014204e34b  4803c8               add      rcx, rax
000000014204e34e  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204e358  4823c8               and      rcx, rax
000000014204e35b  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204e365  480fafc8             imul     rcx, rax
000000014204e369  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204e372  48c1e938             shr      rcx, 0x38
000000014204e376  4803c8               add      rcx, rax
000000014204e379  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204e380  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204e384  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204e38e  48c1ca38             ror      rdx, 0x38
000000014204e392  488d8c2488000000     lea      rcx, [rsp + 0x88]
000000014204e39a  4803d0               add      rdx, rax
000000014204e39d  488b05f4b1b201       mov      rax, qword ptr [rip + 0x1b2b1f4]
000000014204e3a4  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204e3ab  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204e3b5  4833d0               xor      rdx, rax
000000014204e3b8  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204e3c2  482bd0               sub      rdx, rax
000000014204e3c5  0fb605279d7f01       movzx    eax, byte ptr [rip + 0x17f9d27]
000000014204e3cc  4833d0               xor      rdx, rax
000000014204e3cf  4889942488000000     mov      qword ptr [rsp + 0x88], rdx
000000014204e3d7  e864504ffe           call     0x140543440
000000014204e3dc  0f1f4000             nop      dword ptr [rax]
000000014204e3e0  7e36                 jle      0x14204e418
000000014204e3e2  8aed                 mov      ch, ch
000000014204e3e4  7f0c                 jg       0x14204e3f2
000000014204e3e6  57                   push     rdi
000000014204e3e7  81ef7f301a71         sub      edi, 0x711a307f
000000014204e3ed  83c652               add      esi, 0x52
000000014204e3f0  0f807ff50000         jo       0x14205d975
000000014204e3f6  0f81e9830000         jno      0x1420567e5
000000014204e3fc  83c5bf               add      ebp, -0x41
000000014204e3ff  0f31                 rdtsc    
000000014204e401  f6df                 neg      bh
000000014204e403  e8db950000           call     0x1420579e3
000000014204e408  c7c5a0f996d9         mov      ebp, 0xd996f9a0
000000014204e40e  81eb18b9ffc2         sub      ebx, 0xc2ffb918
000000014204e414  81c2594d7e01         add      edx, 0x17e4d59
000000014204e41a  bf0f104710           mov      edi, 0x1047100f
000000014204e41f  f7de                 neg      esi
000000014204e421  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
000000014204e429  488bc8               mov      rcx, rax
000000014204e42c  48c1e815             shr      rax, 0x15
000000014204e430  48c1e12b             shl      rcx, 0x2b
000000014204e434  480bc8               or       rcx, rax
000000014204e437  4863c6               movsxd   rax, esi
000000014204e43a  4823c8               and      rcx, rax
000000014204e43d  b001                 mov      al, 1
000000014204e43f  f30f105150           movss    xmm2, dword ptr [rcx + 0x50]
000000014204e444  0fc6d200             shufps   xmm2, xmm2, 0
000000014204e448  0f585140             addps    xmm2, xmmword ptr [rcx + 0x40]
000000014204e44c  0f5fc2               maxps    xmm0, xmm2
000000014204e44f  0f114710             movups   xmmword ptr [rdi + 0x10], xmm0
000000014204e453  f30f104150           movss    xmm0, dword ptr [rcx + 0x50]
000000014204e458  f30f58c0             addss    xmm0, xmm0
000000014204e45c  0f28c8               movaps   xmm1, xmm0
000000014204e45f  0f1007               movups   xmm0, xmmword ptr [rdi]
000000014204e462  0fc6c900             shufps   xmm1, xmm1, 0
000000014204e466  0f5cd1               subps    xmm2, xmm1
000000014204e469  0f5dc2               minps    xmm0, xmm2
000000014204e46c  0f1107               movups   xmmword ptr [rdi], xmm0
000000014204e46f  4883c450             add      rsp, 0x50
000000014204e473  5f                   pop      rdi
000000014204e474  5e                   pop      rsi
000000014204e475  5b                   pop      rbx
000000014204e476  c3                   ret      
000000014204e477  83f802               cmp      eax, 2
000000014204e47a  0f85c7010000         jne      0x14204e647
000000014204e480  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204e484  4c8d4c2470           lea      r9, [rsp + 0x70]
000000014204e489  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204e493  4c8d842480000000     lea      r8, [rsp + 0x80]
000000014204e49b  4803d8               add      rbx, rax
000000014204e49e  488d542420           lea      rdx, [rsp + 0x20]
000000014204e4a3  48c1cb22             ror      rbx, 0x22
000000014204e4a7  488d4c2428           lea      rcx, [rsp + 0x28]
000000014204e4ac  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204e4b6  4833d8               xor      rbx, rax
000000014204e4b9  48c1cb2b             ror      rbx, 0x2b
000000014204e4bd  e8be3afbff           call     0x142001f80
000000014204e4c2  8b542470             mov      edx, dword ptr [rsp + 0x70]
000000014204e4c6  49b95555555555555555 movabs   r9, 0x5555555555555555
000000014204e4d0  8b8c2480000000       mov      ecx, dword ptr [rsp + 0x80]
000000014204e4d7  488b742428           mov      rsi, qword ptr [rsp + 0x28]
000000014204e4dc  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
000000014204e4e4  4823f0               and      rsi, rax
000000014204e4e7  48d3ee               shr      rsi, cl
000000014204e4ea  488b4c2420           mov      rcx, qword ptr [rsp + 0x20]
000000014204e4ef  4823c8               and      rcx, rax
000000014204e4f2  488bc1               mov      rax, rcx
000000014204e4f5  48d1e8               shr      rax, 1
000000014204e4f8  4923c1               and      rax, r9
000000014204e4fb  49b93333333333333333 movabs   r9, 0x3333333333333333
000000014204e505  482bc8               sub      rcx, rax
000000014204e508  488bc1               mov      rax, rcx
000000014204e50b  4923c9               and      rcx, r9
000000014204e50e  48c1e802             shr      rax, 2
000000014204e512  4923c1               and      rax, r9
000000014204e515  4803c1               add      rax, rcx
000000014204e518  488bc8               mov      rcx, rax
000000014204e51b  48c1e904             shr      rcx, 4
000000014204e51f  4803c8               add      rcx, rax
000000014204e522  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204e52c  4823c8               and      rcx, rax
000000014204e52f  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204e539  480fafc8             imul     rcx, rax
000000014204e53d  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
000000014204e545  48c1e938             shr      rcx, 0x38
000000014204e549  4803c8               add      rcx, rax
000000014204e54c  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204e553  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204e557  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204e561  48c1ca38             ror      rdx, 0x38
000000014204e565  488d8c2488000000     lea      rcx, [rsp + 0x88]
000000014204e56d  4803d0               add      rdx, rax
000000014204e570  488b0521b0b201       mov      rax, qword ptr [rip + 0x1b2b021]
000000014204e577  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204e57e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204e588  4833d0               xor      rdx, rax
000000014204e58b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204e595  482bd0               sub      rdx, rax
000000014204e598  0fb605549b7f01       movzx    eax, byte ptr [rip + 0x17f9b54]
000000014204e59f  4833d0               xor      rdx, rax
000000014204e5a2  4889942488000000     mov      qword ptr [rsp + 0x88], rdx
000000014204e5aa  e8914e4ffe           call     0x140543440
000000014204e5af  90                   nop      
000000014204e5b0  a8a0                 test     al, 0xa0
000000014204e5b2  c0e400               shl      ah, 0
000000014204e5b5  7330                 jae      0x14204e5e7
000000014204e5b7  90                   nop      
000000014204e5b8  90                   nop      
000000014204e5b9  c6c095               mov      al, 0x95
000000014204e5bc  6a93                 push     -0x6d
000000014204e5be  81c1253abbe2         add      ecx, 0xe2bb3a25
000000014204e5c4  5e                   pop      rsi
000000014204e5c5  f6db                 neg      bl
000000014204e5c7  81c3efdb1969         add      ebx, 0x6919dbef
000000014204e5cd  80e9e1               sub      cl, 0xe1
000000014204e5d0  81c390731617         add      ebx, 0x17167390
000000014204e5d6  c6c38c               mov      bl, 0x8c
000000014204e5d9  80c2e1               add      dl, 0xe1
000000014204e5dc  52                   push     rdx
000000014204e5dd  e838760100           call     0x142065c1a
000000014204e5e2  80e9fd               sub      cl, 0xfd
000000014204e5e5  6b868aed73e70f       imul     eax, dword ptr [rsi - 0x188c1276], 0xf
000000014204e5ec  104710               adc      byte ptr [rdi + 0x10], al
000000014204e5ef  f7de                 neg      esi
000000014204e5f1  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
000000014204e5f9  488bc8               mov      rcx, rax
000000014204e5fc  48c1e815             shr      rax, 0x15
000000014204e600  48c1e12b             shl      rcx, 0x2b
000000014204e604  480bc8               or       rcx, rax
000000014204e607  4863c6               movsxd   rax, esi
000000014204e60a  4823c8               and      rcx, rax
000000014204e60d  b001                 mov      al, 1
000000014204e60f  f30f105150           movss    xmm2, dword ptr [rcx + 0x50]
000000014204e614  0fc6d200             shufps   xmm2, xmm2, 0
000000014204e618  0f585140             addps    xmm2, xmmword ptr [rcx + 0x40]
000000014204e61c  0f5fc2               maxps    xmm0, xmm2
000000014204e61f  0f114710             movups   xmmword ptr [rdi + 0x10], xmm0
000000014204e623  f30f104150           movss    xmm0, dword ptr [rcx + 0x50]
000000014204e628  f30f58c0             addss    xmm0, xmm0
000000014204e62c  0f28c8               movaps   xmm1, xmm0
000000014204e62f  0f1007               movups   xmm0, xmmword ptr [rdi]
000000014204e632  0fc6c900             shufps   xmm1, xmm1, 0
000000014204e636  0f5cd1               subps    xmm2, xmm1
000000014204e639  0f5dc2               minps    xmm0, xmm2
000000014204e63c  0f1107               movups   xmmword ptr [rdi], xmm0
000000014204e63f  4883c450             add      rsp, 0x50
000000014204e643  5f                   pop      rdi
000000014204e644  5e                   pop      rsi
000000014204e645  5b                   pop      rbx
000000014204e646  c3                   ret      
000000014204e647  f30f10838c000000     movss    xmm0, dword ptr [rbx + 0x8c]
000000014204e64f  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
000000014204e654  f30f10b3a0000000     movss    xmm6, dword ptr [rbx + 0xa0]
000000014204e65c  f30f58b394000000     addss    xmm6, dword ptr [rbx + 0x94]
000000014204e664  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
000000014204e669  e822036900           call     0x1426de990
000000014204e66e  0f28f8               movaps   xmm7, xmm0
000000014204e671  f30f108390000000     movss    xmm0, dword ptr [rbx + 0x90]
000000014204e679  f30f59fe             mulss    xmm7, xmm6
000000014204e67d  e80e036900           call     0x1426de990
000000014204e682  f30f59c6             mulss    xmm0, xmm6
000000014204e686  0f28cf               movaps   xmm1, xmm7
000000014204e689  c7470800000000       mov      dword ptr [rdi + 8], 0
000000014204e690  0f570d0931f300       xorps    xmm1, xmmword ptr [rip + 0xf33109]
000000014204e697  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
000000014204e69c  f30f110f             movss    dword ptr [rdi], xmm1
000000014204e6a0  0f28c8               movaps   xmm1, xmm0
000000014204e6a3  0f570df630f300       xorps    xmm1, xmmword ptr [rip + 0xf330f6]
000000014204e6aa  f30f117f10           movss    dword ptr [rdi + 0x10], xmm7
000000014204e6af  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
000000014204e6b4  f30f114f04           movss    dword ptr [rdi + 4], xmm1
000000014204e6b9  f30f114714           movss    dword ptr [rdi + 0x14], xmm0
000000014204e6be  488b4620             mov      rax, qword ptr [rsi + 0x20]
000000014204e6c2  8b8894000000         mov      ecx, dword ptr [rax + 0x94]
000000014204e6c8  b001                 mov      al, 1
000000014204e6ca  894f18               mov      dword ptr [rdi + 0x18], ecx
000000014204e6cd  4883c450             add      rsp, 0x50
000000014204e6d1  5f                   pop      rdi
000000014204e6d2  5e                   pop      rsi
000000014204e6d3  5b                   pop      rbx
000000014204e6d4  c3                   ret      
