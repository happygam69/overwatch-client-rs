; 0x140653a30..0x140653ba7 linear .pdata disassembly
0000000140653a30  4053                 push     rbx
0000000140653a32  55                   push     rbp
0000000140653a33  56                   push     rsi
0000000140653a34  57                   push     rdi
0000000140653a35  4883ec38             sub      rsp, 0x38
0000000140653a39  488b4118             mov      rax, qword ptr [rcx + 0x18]
0000000140653a3d  488d7118             lea      rsi, [rcx + 0x18]
0000000140653a41  488bda               mov      rbx, rdx
0000000140653a44  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000140653a49  4c8d442468           lea      r8, [rsp + 0x68]
0000000140653a4e  488d542420           lea      rdx, [rsp + 0x20]
0000000140653a53  488b28               mov      rbp, qword ptr [rax]
0000000140653a56  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140653a5b  e820796200           call     0x140c7b380
0000000140653a60  448b4c2460           mov      r9d, dword ptr [rsp + 0x60]
0000000140653a65  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
0000000140653a69  4e8b84cb10010000     mov      r8, qword ptr [rbx + r9*8 + 0x110]
0000000140653a71  498bf8               mov      rdi, r8
0000000140653a74  4c23442420           and      r8, qword ptr [rsp + 0x20]
0000000140653a79  48237c2478           and      rdi, qword ptr [rsp + 0x78]
0000000140653a7e  498bc0               mov      rax, r8
0000000140653a81  48d1e8               shr      rax, 1
0000000140653a84  48d3ef               shr      rdi, cl
0000000140653a87  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140653a91  4823c1               and      rax, rcx
0000000140653a94  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140653a9e  4c2bc0               sub      r8, rax
0000000140653aa1  498bc0               mov      rax, r8
0000000140653aa4  4c23c1               and      r8, rcx
0000000140653aa7  48c1e802             shr      rax, 2
0000000140653aab  4823c1               and      rax, rcx
0000000140653aae  4903c0               add      rax, r8
0000000140653ab1  488bc8               mov      rcx, rax
0000000140653ab4  48c1e904             shr      rcx, 4
0000000140653ab8  4803c8               add      rcx, rax
0000000140653abb  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140653ac5  4823c8               and      rcx, rax
0000000140653ac8  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140653ad2  480fafc8             imul     rcx, rax
0000000140653ad6  410fb6841930010000   movzx    eax, byte ptr [r9 + rbx + 0x130]
0000000140653adf  48c1e938             shr      rcx, 0x38
0000000140653ae3  4803c8               add      rcx, rax
0000000140653ae6  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140653aed  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140653af1  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140653afb  48c1ca38             ror      rdx, 0x38
0000000140653aff  488d4c2470           lea      rcx, [rsp + 0x70]
0000000140653b04  4803d0               add      rdx, rax
0000000140653b07  488b058a5a5203       mov      rax, qword ptr [rip + 0x3525a8a]
0000000140653b0e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140653b15  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140653b1f  4833d0               xor      rdx, rax
0000000140653b22  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140653b2c  482bd0               sub      rdx, rax
0000000140653b2f  0fb605bd451f03       movzx    eax, byte ptr [rip + 0x31f45bd]
0000000140653b36  4833d0               xor      rdx, rax
0000000140653b39  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000140653b3e  e8fdf8eeff           call     0x140543440
0000000140653b43  80c900               or       cl, 0
0000000140653b46  c0f100               sal      cl, 0
0000000140653b49  7115                 jno      0x140653b60
0000000140653b4b  e8a1460000           call     0x1406581f1
0000000140653b50  e869970100           call     0x14066d2be
0000000140653b55  80c5c4               add      ch, 0xc4
0000000140653b58  80ea8e               sub      dl, 0x8e
0000000140653b5b  0f31                 rdtsc    
0000000140653b5d  81ee04711989         sub      esi, 0x89197104
0000000140653b63  80c1ab               add      cl, 0xab
0000000140653b66  81ee8fc2631a         sub      esi, 0x1a63c28f
0000000140653b6c  80c6f6               add      dh, 0xf6
0000000140653b6f  83c0b7               add      eax, -0x49
0000000140653b72  7cd9                 jl       0x140653b4d
0000000140653b74  c6c773               mov      bh, 0x73
0000000140653b77  f6df                 neg      bh
0000000140653b79  c19f71010b488b       rcr      dword ptr [rdi + 0x480b0171], 0x8b
0000000140653b80  442470               and      al, 0x70
0000000140653b83  f7df                 neg      edi
0000000140653b85  488bd0               mov      rdx, rax
0000000140653b88  488bce               mov      rcx, rsi
0000000140653b8b  48c1e22b             shl      rdx, 0x2b
0000000140653b8f  48c1e815             shr      rax, 0x15
0000000140653b93  480bd0               or       rdx, rax
0000000140653b96  4863c7               movsxd   rax, edi
0000000140653b99  4823d0               and      rdx, rax
0000000140653b9c  ffd5                 call     rbp
0000000140653b9e  4883c438             add      rsp, 0x38
0000000140653ba2  5f                   pop      rdi
0000000140653ba3  5e                   pop      rsi
0000000140653ba4  5d                   pop      rbp
0000000140653ba5  5b                   pop      rbx
0000000140653ba6  c3                   ret      
