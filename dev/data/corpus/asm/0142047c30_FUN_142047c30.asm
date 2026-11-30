; 0x142047c30..0x142047dca linear .pdata disassembly
0000000142047c30  4053                 push     rbx
0000000142047c32  56                   push     rsi
0000000142047c33  57                   push     rdi
0000000142047c34  4883ec30             sub      rsp, 0x30
0000000142047c38  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000142047c3c  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000142047c41  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142047c4b  4c8d442458           lea      r8, [rsp + 0x58]
0000000142047c50  4803d8               add      rbx, rax
0000000142047c53  488d542420           lea      rdx, [rsp + 0x20]
0000000142047c58  48c1cb22             ror      rbx, 0x22
0000000142047c5c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142047c66  4833d8               xor      rbx, rax
0000000142047c69  488bf1               mov      rsi, rcx
0000000142047c6c  488d4c2468           lea      rcx, [rsp + 0x68]
0000000142047c71  48c1cb2b             ror      rbx, 0x2b
0000000142047c75  e806a3fbff           call     0x142001f80
0000000142047c7a  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000142047c7f  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
0000000142047c83  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000142047c8b  488bfa               mov      rdi, rdx
0000000142047c8e  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142047c93  48237c2468           and      rdi, qword ptr [rsp + 0x68]
0000000142047c98  488bc2               mov      rax, rdx
0000000142047c9b  48d1e8               shr      rax, 1
0000000142047c9e  48d3ef               shr      rdi, cl
0000000142047ca1  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142047cab  4823c1               and      rax, rcx
0000000142047cae  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142047cb8  482bd0               sub      rdx, rax
0000000142047cbb  488bc2               mov      rax, rdx
0000000142047cbe  4823d1               and      rdx, rcx
0000000142047cc1  48c1e802             shr      rax, 2
0000000142047cc5  4823c1               and      rax, rcx
0000000142047cc8  4803c2               add      rax, rdx
0000000142047ccb  488bc8               mov      rcx, rax
0000000142047cce  48c1e904             shr      rcx, 4
0000000142047cd2  4803c8               add      rcx, rax
0000000142047cd5  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142047cdf  4823c8               and      rcx, rax
0000000142047ce2  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142047cec  480fafc8             imul     rcx, rax
0000000142047cf0  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142047cf9  48c1e938             shr      rcx, 0x38
0000000142047cfd  4803c8               add      rcx, rax
0000000142047d00  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142047d07  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142047d0b  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142047d15  48c1ca38             ror      rdx, 0x38
0000000142047d19  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142047d1e  4803d0               add      rdx, rax
0000000142047d21  488b057018b301       mov      rax, qword ptr [rip + 0x1b31870]
0000000142047d28  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142047d2f  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142047d39  4833d0               xor      rdx, rax
0000000142047d3c  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142047d46  482bd0               sub      rdx, rax
0000000142047d49  0fb605a3038001       movzx    eax, byte ptr [rip + 0x18003a3]
0000000142047d50  4833d0               xor      rdx, rax
0000000142047d53  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142047d58  e8e3b64ffe           call     0x140543440
0000000142047d5d  0f1f00               nop      dword ptr [rax]
0000000142047d60  721d                 jb       0x142047d7f
0000000142047d62  8ae4                 mov      ah, ah
0000000142047d64  732b                 jae      0x142047d91
0000000142047d66  6690                 nop      
0000000142047d68  6690                 nop      
0000000142047d6a  c6c2c9               mov      dl, 0xc9
0000000142047d6d  68695231b6           push     -0x49cead97
0000000142047d72  0f31                 rdtsc    
0000000142047d74  80c7c2               add      bh, 0xc2
0000000142047d77  c6c50e               mov      ch, 0xe
0000000142047d7a  80c7bd               add      bh, 0xbd
0000000142047d7d  0f81eb0b0100         jno      0x14205896e
0000000142047d83  80c7b0               add      bh, 0xb0
0000000142047d86  0f31                 rdtsc    
0000000142047d88  81c31c4d720d         add      ebx, 0xd724d1c
0000000142047d8e  81e9f67308a4         sub      ecx, 0xa40873f6
0000000142047d94  83a09ee5ec5d4d       and      dword ptr [rax + 0x5dece59e], 0x4d
0000000142047d9b  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142047da0  f7df                 neg      edi
0000000142047da2  488bc8               mov      rcx, rax
0000000142047da5  48c1e815             shr      rax, 0x15
0000000142047da9  48c1e12b             shl      rcx, 0x2b
0000000142047dad  480bc8               or       rcx, rax
0000000142047db0  4863c7               movsxd   rax, edi
0000000142047db3  4823c8               and      rcx, rax
0000000142047db6  e86580fbff           call     0x141fffe20
0000000142047dbb  814e7000000100       or       dword ptr [rsi + 0x70], 0x10000
0000000142047dc2  4883c430             add      rsp, 0x30
0000000142047dc6  5f                   pop      rdi
0000000142047dc7  5e                   pop      rsi
0000000142047dc8  5b                   pop      rbx
0000000142047dc9  c3                   ret      
