; 0x14068cf10..0x14068d62c linear .pdata disassembly
000000014068cf10  4055                 push     rbp
000000014068cf12  4155                 push     r13
000000014068cf14  4157                 push     r15
000000014068cf16  488dac24a0fbffff     lea      rbp, [rsp - 0x460]
000000014068cf1e  4881ec60050000       sub      rsp, 0x560
000000014068cf25  488b0514904303       mov      rax, qword ptr [rip + 0x3439014]
000000014068cf2c  4833c4               xor      rax, rsp
000000014068cf2f  48898530040000       mov      qword ptr [rbp + 0x430], rax
000000014068cf36  80bae00d000000       cmp      byte ptr [rdx + 0xde0], 0
000000014068cf3d  4c8bfa               mov      r15, rdx
000000014068cf40  4c8be9               mov      r13, rcx
000000014068cf43  0f84c7060000         je       0x14068d610
000000014068cf49  488bca               mov      rcx, rdx
000000014068cf4c  e88fa60f00           call     0x1407875e0
000000014068cf51  4885c0               test     rax, rax
000000014068cf54  740a                 je       0x14068cf60
000000014068cf56  83783000             cmp      dword ptr [rax + 0x30], 0
000000014068cf5a  0f8fb0060000         jg       0x14068d610
000000014068cf60  498bcf               mov      rcx, r15
000000014068cf63  4889bc2450050000     mov      qword ptr [rsp + 0x550], rdi
000000014068cf6b  e8f0930f00           call     0x140786360
000000014068cf70  488bf8               mov      rdi, rax
000000014068cf73  4885c0               test     rax, rax
000000014068cf76  0f848c060000         je       0x14068d608
000000014068cf7c  48899c2490050000     mov      qword ptr [rsp + 0x590], rbx
000000014068cf84  4c8d4c2448           lea      r9, [rsp + 0x48]
000000014068cf89  4889b42458050000     mov      qword ptr [rsp + 0x558], rsi
000000014068cf91  4c8d44244c           lea      r8, [rsp + 0x4c]
000000014068cf96  488d542478           lea      rdx, [rsp + 0x78]
000000014068cf9b  4c89a42448050000     mov      qword ptr [rsp + 0x548], r12
000000014068cfa3  488d4c2470           lea      rcx, [rsp + 0x70]
000000014068cfa8  e873c26100           call     0x140ca9220
000000014068cfad  448b442448           mov      r8d, dword ptr [rsp + 0x48]
000000014068cfb2  49bc3333333333333333 movabs   r12, 0x3333333333333333
000000014068cfbc  8b4c244c             mov      ecx, dword ptr [rsp + 0x4c]
000000014068cfc0  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014068cfc8  488bda               mov      rbx, rdx
000000014068cfcb  4823542478           and      rdx, qword ptr [rsp + 0x78]
000000014068cfd0  48235c2470           and      rbx, qword ptr [rsp + 0x70]
000000014068cfd5  488bc2               mov      rax, rdx
000000014068cfd8  48d1e8               shr      rax, 1
000000014068cfdb  48d3eb               shr      rbx, cl
000000014068cfde  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068cfe8  4823c1               and      rax, rcx
000000014068cfeb  482bd0               sub      rdx, rax
000000014068cfee  488bc2               mov      rax, rdx
000000014068cff1  4923d4               and      rdx, r12
000000014068cff4  48c1e802             shr      rax, 2
000000014068cff8  4923c4               and      rax, r12
000000014068cffb  4803c2               add      rax, rdx
000000014068cffe  488bc8               mov      rcx, rax
000000014068d001  48c1e904             shr      rcx, 4
000000014068d005  4803c8               add      rcx, rax
000000014068d008  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068d012  4823c8               and      rcx, rax
000000014068d015  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068d01f  480fafc8             imul     rcx, rax
000000014068d023  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014068d02c  48c1e938             shr      rcx, 0x38
000000014068d030  4803c8               add      rcx, rax
000000014068d033  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014068d03a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068d03e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068d048  48c1ca38             ror      rdx, 0x38
000000014068d04c  488d4c2438           lea      rcx, [rsp + 0x38]
000000014068d051  4803d0               add      rdx, rax
000000014068d054  488b053dc54e03       mov      rax, qword ptr [rip + 0x34ec53d]
000000014068d05b  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068d062  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068d06c  4833d0               xor      rdx, rax
000000014068d06f  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068d079  482bd0               sub      rdx, rax
000000014068d07c  0fb60570b01b03       movzx    eax, byte ptr [rip + 0x31bb070]
000000014068d083  4833d0               xor      rdx, rax
000000014068d086  4889542438           mov      qword ptr [rsp + 0x38], rdx
000000014068d08b  e8b063ebff           call     0x140543440
000000014068d090  7f15                 jg       0x14068d0a7
000000014068d092  86c9                 xchg     cl, cl
000000014068d094  7e1c                 jle      0x14068d0b2
000000014068d096  f6d9                 neg      cl
000000014068d098  68ef574cdc           push     -0x23b3a811
000000014068d09d  0f31                 rdtsc    
000000014068d09f  81e8cb62dc94         sub      eax, 0x94dc62cb
000000014068d0a5  0f87eb220100         ja       0x14069f396
000000014068d0ab  e826ae0000           call     0x140697ed6
000000014068d0b0  0f817e170000         jno      0x14068e834
000000014068d0b6  80eb9e               sub      bl, 0x9e
000000014068d0b9  83c6e8               add      esi, -0x18
000000014068d0bc  e8a6250000           call     0x14068f667
000000014068d0c1  7d29                 jge      0x14068d0ec
000000014068d0c3  e84f9d0000           call     0x140696e17
000000014068d0c8  288295488b44         sub      byte ptr [rdx + 0x448b4895], al
000000014068d0ce  2438                 and      al, 0x38
000000014068d0d0  f7db                 neg      ebx
000000014068d0d2  488bf0               mov      rsi, rax
000000014068d0d5  48c1e815             shr      rax, 0x15
000000014068d0d9  48c1e62b             shl      rsi, 0x2b
000000014068d0dd  480bf0               or       rsi, rax
000000014068d0e0  4863c3               movsxd   rax, ebx
000000014068d0e3  4823f0               and      rsi, rax
000000014068d0e6  0f8404050000         je       0x14068d5f0
000000014068d0ec  4c89b42440050000     mov      qword ptr [rsp + 0x540], r14
000000014068d0f4  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068d0fe  4d8b7508             mov      r14, qword ptr [r13 + 8]
000000014068d102  4c03f0               add      r14, rax
000000014068d105  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068d10f  4c33f0               xor      r14, rax
000000014068d112  498bce               mov      rcx, r14
000000014068d115  e8d6daebff           call     0x14054abf0
000000014068d11a  80bef21b000000       cmp      byte ptr [rsi + 0x1bf2], 0
000000014068d121  488b5850             mov      rbx, qword ptr [rax + 0x50]
000000014068d125  7509                 jne      0x14068d130
000000014068d127  4885db               test     rbx, rbx
000000014068d12a  0f8eb8040000         jle      0x14068d5e8
000000014068d130  498b4d08             mov      rcx, qword ptr [r13 + 8]
000000014068d134  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068d13e  4803c8               add      rcx, rax
000000014068d141  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068d14b  4833c8               xor      rcx, rax
000000014068d14e  488b01               mov      rax, qword ptr [rcx]
000000014068d151  ff9098000000         call     qword ptr [rax + 0x98]
000000014068d157  488b08               mov      rcx, qword ptr [rax]
000000014068d15a  4c8b4158             mov      r8, qword ptr [rcx + 0x58]
000000014068d15e  488bc8               mov      rcx, rax
000000014068d161  41ffd0               call     r8
000000014068d164  488d9738010000       lea      rdx, [rdi + 0x138]
000000014068d16b  8b4804               mov      ecx, dword ptr [rax + 4]
000000014068d16e  894d88               mov      dword ptr [rbp - 0x78], ecx
000000014068d171  488bc8               mov      rcx, rax
000000014068d174  48894580             mov      qword ptr [rbp - 0x80], rax
000000014068d178  e8438e5d00           call     0x140c65fc0
000000014068d17d  498bd6               mov      rdx, r14
000000014068d180  488d4da8             lea      rcx, [rbp - 0x58]
000000014068d184  e817061900           call     0x14081d7a0
000000014068d189  488bce               mov      rcx, rsi
000000014068d18c  c786781b000002000000 mov      dword ptr [rsi + 0x1b78], 2
000000014068d196  e8657d6200           call     0x140cb4f00
000000014068d19b  418b8720120000       mov      eax, dword ptr [r15 + 0x1220]
000000014068d1a2  488d5590             lea      rdx, [rbp - 0x70]
000000014068d1a6  410f108710120000     movups   xmm0, xmmword ptr [r15 + 0x1210]
000000014068d1ae  458b87140e0000       mov      r8d, dword ptr [r15 + 0xe14]
000000014068d1b5  488bce               mov      rcx, rsi
000000014068d1b8  4c8b0d494c1e03       mov      r9, qword ptr [rip + 0x31e4c49]
000000014068d1bf  41ffc0               inc      r8d
000000014068d1c2  8945a0               mov      dword ptr [rbp - 0x60], eax
000000014068d1c5  410fb7872a120000     movzx    eax, word ptr [r15 + 0x122a]
000000014068d1cd  0f114590             movups   xmmword ptr [rbp - 0x70], xmm0
000000014068d1d1  66894596             mov      word ptr [rbp - 0x6a], ax
000000014068d1d5  410fb78728120000     movzx    eax, word ptr [r15 + 0x1228]
000000014068d1dd  66894594             mov      word ptr [rbp - 0x6c], ax
000000014068d1e1  c644242000           mov      byte ptr [rsp + 0x20], 0
000000014068d1e6  e875e06200           call     0x140cbb260
000000014068d1eb  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068d1ef  e84c3bf9ff           call     0x140620d40
000000014068d1f4  0f57db               xorps    xmm3, xmm3
000000014068d1f7  488d9640150000       lea      rdx, [rsi + 0x1540]
000000014068d1fe  0f57c0               xorps    xmm0, xmm0
000000014068d201  4c8d86d0100000       lea      r8, [rsi + 0x10d0]
000000014068d208  f3480f2a05f74b1e03   cvtsi2ss xmm0, qword ptr [rip + 0x31e4bf7]
000000014068d211  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068d215  f3480f2adb           cvtsi2ss xmm3, rbx
000000014068d21a  f30f5ed8             divss    xmm3, xmm0
000000014068d21e  e89d316100           call     0x140ca03c0
000000014068d223  488d542460           lea      rdx, [rsp + 0x60]
000000014068d228  488d8ed0100000       lea      rcx, [rsi + 0x10d0]
000000014068d22f  e82c106100           call     0x140c9e260
000000014068d234  488bd0               mov      rdx, rax
000000014068d237  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068d23b  e8a0516100           call     0x140ca23e0
000000014068d240  488d8ed0100000       lea      rcx, [rsi + 0x10d0]
000000014068d247  e8240d6100           call     0x140c9df70
000000014068d24c  0f28c8               movaps   xmm1, xmm0
000000014068d24f  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068d253  e8e84c6100           call     0x140ca1f40
000000014068d258  488d55c0             lea      rdx, [rbp - 0x40]
000000014068d25c  488d8ed0100000       lea      rcx, [rsi + 0x10d0]
000000014068d263  e8085cfcff           call     0x140652e70
000000014068d268  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014068d26c  4c8d4c2430           lea      r9, [rsp + 0x30]
000000014068d271  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068d27b  4c8d442438           lea      r8, [rsp + 0x38]
000000014068d280  4803d8               add      rbx, rax
000000014068d283  488d542458           lea      rdx, [rsp + 0x58]
000000014068d288  48c1cb22             ror      rbx, 0x22
000000014068d28c  488d4c2450           lea      rcx, [rsp + 0x50]
000000014068d291  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068d29b  4833d8               xor      rbx, rax
000000014068d29e  48c1cb2b             ror      rbx, 0x2b
000000014068d2a2  e8e9b69801           call     0x142018990
000000014068d2a7  448b442430           mov      r8d, dword ptr [rsp + 0x30]
000000014068d2ac  8b4c2438             mov      ecx, dword ptr [rsp + 0x38]
000000014068d2b0  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068d2b8  488bfa               mov      rdi, rdx
000000014068d2bb  48237c2450           and      rdi, qword ptr [rsp + 0x50]
000000014068d2c0  48d3ef               shr      rdi, cl
000000014068d2c3  4823542458           and      rdx, qword ptr [rsp + 0x58]
000000014068d2c8  49be5555555555555555 movabs   r14, 0x5555555555555555
000000014068d2d2  488bc2               mov      rax, rdx
000000014068d2d5  49bf0f0f0f0f0f0f0f0f movabs   r15, 0xf0f0f0f0f0f0f0f
000000014068d2df  48d1e8               shr      rax, 1
000000014068d2e2  49bd0101010101010101 movabs   r13, 0x101010101010101
000000014068d2ec  4923c6               and      rax, r14
000000014068d2ef  482bd0               sub      rdx, rax
000000014068d2f2  488bc2               mov      rax, rdx
000000014068d2f5  4923d4               and      rdx, r12
000000014068d2f8  48c1e802             shr      rax, 2
000000014068d2fc  4923c4               and      rax, r12
000000014068d2ff  4803c2               add      rax, rdx
000000014068d302  488bc8               mov      rcx, rax
000000014068d305  48c1e904             shr      rcx, 4
000000014068d309  4803c8               add      rcx, rax
000000014068d30c  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068d315  4923cf               and      rcx, r15
000000014068d318  490fafcd             imul     rcx, r13
000000014068d31c  48c1e938             shr      rcx, 0x38
000000014068d320  4803c8               add      rcx, rax
000000014068d323  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068d32a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068d32e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068d338  48c1ca38             ror      rdx, 0x38
000000014068d33c  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068d341  4803d0               add      rdx, rax
000000014068d344  488b054dc24e03       mov      rax, qword ptr [rip + 0x34ec24d]
000000014068d34b  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068d352  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068d35c  4833d0               xor      rdx, rax
000000014068d35f  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068d369  482bd0               sub      rdx, rax
000000014068d36c  0fb60580ad1b03       movzx    eax, byte ptr [rip + 0x31bad80]
000000014068d373  4833d0               xor      rdx, rax
000000014068d376  4889542440           mov      qword ptr [rsp + 0x40], rdx
000000014068d37b  e8c060ebff           call     0x140543440
000000014068d380  3400                 xor      al, 0
000000014068d382  8ac9                 mov      cl, cl
000000014068d384  7112                 jno      0x14068d398
000000014068d386  6690                 nop      
000000014068d388  6690                 nop      
000000014068d38a  c6c29b               mov      dl, 0x9b
000000014068d38d  0f8bc9b70100         jnp      0x1406a8b5c
000000014068d393  83c6c4               add      esi, -0x3c
000000014068d396  0f8371210100         jae      0x14069f50d
000000014068d39c  81c3ae11c3ab         add      ebx, 0xabc311ae
000000014068d3a2  c6c375               mov      bl, 0x75
000000014068d3a5  790a                 jns      0x14068d3b1
000000014068d3a7  80c201               add      dl, 1
000000014068d3aa  e89b4a0100           call     0x1406a1e4a
000000014068d3af  83c5a9               add      ebp, -0x57
000000014068d3b2  81c6b3e35d4f         add      esi, 0x4f5de3b3
000000014068d3b8  49318a488b4424       xor      qword ptr [r10 + 0x24448b48], rcx
000000014068d3bf  40f7df               neg      edi
000000014068d3c2  488bc8               mov      rcx, rax
000000014068d3c5  48c1e815             shr      rax, 0x15
000000014068d3c9  48c1e12b             shl      rcx, 0x2b
000000014068d3cd  480bc8               or       rcx, rax
000000014068d3d0  4863c7               movsxd   rax, edi
000000014068d3d3  4823c8               and      rcx, rax
000000014068d3d6  742a                 je       0x14068d402
000000014068d3d8  488b9928010000       mov      rbx, qword ptr [rcx + 0x128]
000000014068d3df  4885db               test     rbx, rbx
000000014068d3e2  741e                 je       0x14068d402
000000014068d3e4  488bcb               mov      rcx, rbx
000000014068d3e7  e8149b9f01           call     0x142086f00
000000014068d3ec  83f802               cmp      eax, 2
000000014068d3ef  7511                 jne      0x14068d402
000000014068d3f1  488bcb               mov      rcx, rbx
000000014068d3f4  e8879a9f01           call     0x142086e80
000000014068d3f9  83f802               cmp      eax, 2
000000014068d3fc  0f857d010000         jne      0x14068d57f
000000014068d402  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014068d406  4c8d4c2438           lea      r9, [rsp + 0x38]
000000014068d40b  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068d415  4c8d442430           lea      r8, [rsp + 0x30]
000000014068d41a  4803d8               add      rbx, rax
000000014068d41d  488d542450           lea      rdx, [rsp + 0x50]
000000014068d422  48c1cb22             ror      rbx, 0x22
000000014068d426  488d4c2458           lea      rcx, [rsp + 0x58]
000000014068d42b  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068d435  4833d8               xor      rbx, rax
000000014068d438  48c1cb2b             ror      rbx, 0x2b
000000014068d43c  e83f4b9701           call     0x142001f80
000000014068d441  448b442438           mov      r8d, dword ptr [rsp + 0x38]
000000014068d446  8b4c2430             mov      ecx, dword ptr [rsp + 0x30]
000000014068d44a  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068d452  488bfa               mov      rdi, rdx
000000014068d455  4823542450           and      rdx, qword ptr [rsp + 0x50]
000000014068d45a  48237c2458           and      rdi, qword ptr [rsp + 0x58]
000000014068d45f  488bc2               mov      rax, rdx
000000014068d462  48d1e8               shr      rax, 1
000000014068d465  4923c6               and      rax, r14
000000014068d468  48d3ef               shr      rdi, cl
000000014068d46b  482bd0               sub      rdx, rax
000000014068d46e  488bc2               mov      rax, rdx
000000014068d471  4923d4               and      rdx, r12
000000014068d474  48c1e802             shr      rax, 2
000000014068d478  4923c4               and      rax, r12
000000014068d47b  4803c2               add      rax, rdx
000000014068d47e  488bc8               mov      rcx, rax
000000014068d481  48c1e904             shr      rcx, 4
000000014068d485  4803c8               add      rcx, rax
000000014068d488  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068d491  4923cf               and      rcx, r15
000000014068d494  490fafcd             imul     rcx, r13
000000014068d498  48c1e938             shr      rcx, 0x38
000000014068d49c  4803c8               add      rcx, rax
000000014068d49f  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068d4a6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068d4aa  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068d4b4  48c1ca38             ror      rdx, 0x38
000000014068d4b8  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068d4bd  4803d0               add      rdx, rax
000000014068d4c0  488b05d1c04e03       mov      rax, qword ptr [rip + 0x34ec0d1]
000000014068d4c7  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068d4ce  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068d4d8  4833d0               xor      rdx, rax
000000014068d4db  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068d4e5  482bd0               sub      rdx, rax
000000014068d4e8  0fb60504ac1b03       movzx    eax, byte ptr [rip + 0x31bac04]
000000014068d4ef  4833d0               xor      rdx, rax
000000014068d4f2  4889542440           mov      qword ptr [rsp + 0x40], rdx
000000014068d4f7  e8445febff           call     0x140543440
000000014068d4fc  0f1f4000             nop      dword ptr [rax]
000000014068d500  782c                 js       0x14068d52e
000000014068d502  86f6                 xchg     dh, dh
000000014068d504  7916                 jns      0x14068d51c
000000014068d506  90                   nop      
000000014068d507  90                   nop      
000000014068d508  68b7b71c26           push     0x261cb7b7
000000014068d50d  81e8471a858c         sub      eax, 0x8c851a47
000000014068d513  f6d9                 neg      cl
000000014068d515  80c722               add      bh, 0x22
000000014068d518  f6da                 neg      dl
000000014068d51a  0f81791b0100         jno      0x14069f099
000000014068d520  0f837b370000         jae      0x140690ca1
000000014068d526  80c1b2               add      cl, 0xb2
000000014068d529  c6c100               mov      cl, 0
000000014068d52c  68aa7802ba           push     -0x45fd8756
000000014068d531  e878070100           call     0x14069dcae
000000014068d536  8198527900f30f1045dc sbb      dword ptr [rax - 0xcff86ae], 0xdc45100f
000000014068d540  488d542460           lea      rdx, [rsp + 0x60]
000000014068d545  488b442440           mov      rax, qword ptr [rsp + 0x40]
000000014068d54a  f7df                 neg      edi
000000014068d54c  488bc8               mov      rcx, rax
000000014068d54f  f30f11442460         movss    dword ptr [rsp + 0x60], xmm0
000000014068d555  48c1e12b             shl      rcx, 0x2b
000000014068d559  48c1e815             shr      rax, 0x15
000000014068d55d  480bc8               or       rcx, rax
000000014068d560  f30f11442464         movss    dword ptr [rsp + 0x64], xmm0
000000014068d566  4863c7               movsxd   rax, edi
000000014068d569  4823c8               and      rcx, rax
000000014068d56c  f30f11442468         movss    dword ptr [rsp + 0x68], xmm0
000000014068d572  c744246c00000000     mov      dword ptr [rsp + 0x6c], 0
000000014068d57a  e8c1449701           call     0x142001a40
000000014068d57f  488bce               mov      rcx, rsi
000000014068d582  e849946200           call     0x140cb69d0
000000014068d587  33db                 xor      ebx, ebx
000000014068d589  488d8d70010000       lea      rcx, [rbp + 0x170]
000000014068d590  899e781b0000         mov      dword ptr [rsi + 0x1b78], ebx
000000014068d596  e84539f9ff           call     0x140620ee0
000000014068d59b  488b9528010000       mov      rdx, qword ptr [rbp + 0x128]
000000014068d5a2  4885d2               test     rdx, rdx
000000014068d5a5  7425                 je       0x14068d5cc
000000014068d5a7  399d34010000         cmp      dword ptr [rbp + 0x134], ebx
000000014068d5ad  7c1d                 jl       0x14068d5cc
000000014068d5af  488d0d62473703       lea      rcx, [rip + 0x3374762]
000000014068d5b6  e8d5abeeff           call     0x140578190
000000014068d5bb  81a53401000000000080 and      dword ptr [rbp + 0x134], 0x80000000
000000014068d5c5  48899d28010000       mov      qword ptr [rbp + 0x128], rbx
000000014068d5cc  488d4da8             lea      rcx, [rbp - 0x58]
000000014068d5d0  899d30010000         mov      dword ptr [rbp + 0x130], ebx
000000014068d5d6  e8c5051900           call     0x14081dba0
000000014068d5db  488b4d80             mov      rcx, qword ptr [rbp - 0x80]
000000014068d5df  488d5588             lea      rdx, [rbp - 0x78]
000000014068d5e3  e8d8895d00           call     0x140c65fc0
000000014068d5e8  4c8bb42440050000     mov      r14, qword ptr [rsp + 0x540]
000000014068d5f0  488b9c2490050000     mov      rbx, qword ptr [rsp + 0x590]
000000014068d5f8  488bb42458050000     mov      rsi, qword ptr [rsp + 0x558]
000000014068d600  4c8ba42448050000     mov      r12, qword ptr [rsp + 0x548]
000000014068d608  488bbc2450050000     mov      rdi, qword ptr [rsp + 0x550]
000000014068d610  488b8d30040000       mov      rcx, qword ptr [rbp + 0x430]
000000014068d617  4833cc               xor      rcx, rsp
000000014068d61a  e821670302           call     0x1426c3d40
000000014068d61f  4881c460050000       add      rsp, 0x560
000000014068d626  415f                 pop      r15
000000014068d628  415d                 pop      r13
000000014068d62a  5d                   pop      rbp
000000014068d62b  c3                   ret      
