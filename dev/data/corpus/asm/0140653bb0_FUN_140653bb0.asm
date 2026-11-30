; 0x140653bb0..0x140653dea linear .pdata disassembly
0000000140653bb0  4053                 push     rbx
0000000140653bb2  55                   push     rbp
0000000140653bb3  56                   push     rsi
0000000140653bb4  57                   push     rdi
0000000140653bb5  4883ec38             sub      rsp, 0x38
0000000140653bb9  488bda               mov      rbx, rdx
0000000140653bbc  4c8d4c2470           lea      r9, [rsp + 0x70]
0000000140653bc1  488be9               mov      rbp, rcx
0000000140653bc4  488d542428           lea      rdx, [rsp + 0x28]
0000000140653bc9  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140653bce  4c8d442478           lea      r8, [rsp + 0x78]
0000000140653bd3  e8a8776200           call     0x140c7b380
0000000140653bd8  448b4c2470           mov      r9d, dword ptr [rsp + 0x70]
0000000140653bdd  8b4c2478             mov      ecx, dword ptr [rsp + 0x78]
0000000140653be1  4e8b84cb10010000     mov      r8, qword ptr [rbx + r9*8 + 0x110]
0000000140653be9  498bf8               mov      rdi, r8
0000000140653bec  4c23442428           and      r8, qword ptr [rsp + 0x28]
0000000140653bf1  48237c2420           and      rdi, qword ptr [rsp + 0x20]
0000000140653bf6  498bc0               mov      rax, r8
0000000140653bf9  48d1e8               shr      rax, 1
0000000140653bfc  48d3ef               shr      rdi, cl
0000000140653bff  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140653c09  4823c1               and      rax, rcx
0000000140653c0c  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140653c16  4c2bc0               sub      r8, rax
0000000140653c19  498bc0               mov      rax, r8
0000000140653c1c  4c23c1               and      r8, rcx
0000000140653c1f  48c1e802             shr      rax, 2
0000000140653c23  4823c1               and      rax, rcx
0000000140653c26  4903c0               add      rax, r8
0000000140653c29  488bc8               mov      rcx, rax
0000000140653c2c  48c1e904             shr      rcx, 4
0000000140653c30  4803c8               add      rcx, rax
0000000140653c33  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140653c3d  4823c8               and      rcx, rax
0000000140653c40  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140653c4a  480fafc8             imul     rcx, rax
0000000140653c4e  410fb6841930010000   movzx    eax, byte ptr [r9 + rbx + 0x130]
0000000140653c57  48c1e938             shr      rcx, 0x38
0000000140653c5b  4803c8               add      rcx, rax
0000000140653c5e  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140653c65  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140653c69  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140653c73  48c1ca38             ror      rdx, 0x38
0000000140653c77  488d4c2468           lea      rcx, [rsp + 0x68]
0000000140653c7c  4803d0               add      rdx, rax
0000000140653c7f  488b0512595203       mov      rax, qword ptr [rip + 0x3525912]
0000000140653c86  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140653c8d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140653c97  4833d0               xor      rdx, rax
0000000140653c9a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140653ca4  482bd0               sub      rdx, rax
0000000140653ca7  0fb60545441f03       movzx    eax, byte ptr [rip + 0x31f4445]
0000000140653cae  4833d0               xor      rdx, rax
0000000140653cb1  4889542468           mov      qword ptr [rsp + 0x68], rdx
0000000140653cb6  e885f7eeff           call     0x140543440
0000000140653cbb  0f1f440000           nop      dword ptr [rax + rax]
0000000140653cc0  7c33                 jl       0x140653cf5
0000000140653cc2  8af6                 mov      dh, dh
0000000140653cc4  7d21                 jge      0x140653ce7
0000000140653cc6  90                   nop      
0000000140653cc7  90                   nop      
0000000140653cc8  0f8343120000         jae      0x140654f11
0000000140653cce  6a4b                 push     0x4b
0000000140653cd0  c7c20391f576         mov      edx, 0x76f59103
0000000140653cd6  57                   push     rdi
0000000140653cd7  55                   push     rbp
0000000140653cd8  0f31                 rdtsc    
0000000140653cda  c7c12df8f97a         mov      ecx, 0x7af9f82d
0000000140653ce0  68a00e29ad           push     -0x52d6f160
0000000140653ce5  0f8c7d120000         jl       0x140654f68
0000000140653ceb  e871ac0100           call     0x14066e961
0000000140653cf0  80c7c0               add      bh, 0xc0
0000000140653cf3  81ef86e47c02         sub      edi, 0x27ce486
0000000140653cf9  19a0488b4424         sbb      dword ptr [rax + 0x24448b48], esp
0000000140653cff  68f7df488b           push     -0x74b72009
0000000140653d04  f0                   .byte    0xf0
0000000140653d05  48c1e815             shr      rax, 0x15
0000000140653d09  48c1e62b             shl      rsi, 0x2b
0000000140653d0d  480bf0               or       rsi, rax
0000000140653d10  4863c7               movsxd   rax, edi
0000000140653d13  4823f0               and      rsi, rax
0000000140653d16  0f84c5000000         je       0x140653de1
0000000140653d1c  488b5d08             mov      rbx, qword ptr [rbp + 8]
0000000140653d20  488d15496e5203       lea      rdx, [rip + 0x3526e49]
0000000140653d27  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140653d31  4c89742430           mov      qword ptr [rsp + 0x30], r14
0000000140653d36  4803d8               add      rbx, rax
0000000140653d39  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
0000000140653d43  4833d8               xor      rbx, rax
0000000140653d46  488bcb               mov      rcx, rbx
0000000140653d49  488b03               mov      rax, qword ptr [rbx]
0000000140653d4c  ff5008               call     qword ptr [rax + 8]
0000000140653d4f  4533f6               xor      r14d, r14d
0000000140653d52  488d4c2468           lea      rcx, [rsp + 0x68]
0000000140653d57  84c0                 test     al, al
0000000140653d59  418bfe               mov      edi, r14d
0000000140653d5c  480f45fb             cmovne   rdi, rbx
0000000140653d60  e84b291800           call     0x1407d66b0
0000000140653d65  4c8b8760010000       mov      r8, qword ptr [rdi + 0x160]
0000000140653d6c  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140653d76  4c03c1               add      r8, rcx
0000000140653d79  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140653d83  49c1c81f             ror      r8, 0x1f
0000000140653d87  0fb610               movzx    edx, byte ptr [rax]
0000000140653d8a  4c33c1               xor      r8, rcx
0000000140653d8d  49c1c829             ror      r8, 0x29
0000000140653d91  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
0000000140653d9b  4903c0               add      rax, r8
0000000140653d9e  488bcf               mov      rcx, rdi
0000000140653da1  488b14d0             mov      rdx, qword ptr [rax + rdx*8]
0000000140653da5  488b4218             mov      rax, qword ptr [rdx + 0x18]
0000000140653da9  4885c0               test     rax, rax
0000000140653dac  488da850010000       lea      rbp, [rax + 0x150]
0000000140653db3  490f44ee             cmove    rbp, r14
0000000140653db7  e8346eefff           call     0x14054abf0
0000000140653dbc  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000140653dc1  4885ed               test     rbp, rbp
0000000140653dc4  741b                 je       0x140653de1
0000000140653dc6  488b5828             mov      rbx, qword ptr [rax + 0x28]
0000000140653dca  488bce               mov      rcx, rsi
0000000140653dcd  e8ae69efff           call     0x14054a780
0000000140653dd2  488d4d18             lea      rcx, [rbp + 0x18]
0000000140653dd6  4c8bc3               mov      r8, rbx
0000000140653dd9  488bd0               mov      rdx, rax
0000000140653ddc  e8ff261800           call     0x1407d64e0
0000000140653de1  4883c438             add      rsp, 0x38
0000000140653de5  5f                   pop      rdi
0000000140653de6  5e                   pop      rsi
0000000140653de7  5d                   pop      rbp
0000000140653de8  5b                   pop      rbx
0000000140653de9  c3                   ret      
