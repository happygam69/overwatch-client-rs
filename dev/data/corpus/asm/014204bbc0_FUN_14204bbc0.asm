; 0x14204bbc0..0x14204bfe5 linear .pdata disassembly
000000014204bbc0  4056                 push     rsi
000000014204bbc2  4883ec40             sub      rsp, 0x40
000000014204bbc6  4883b99000000000     cmp      qword ptr [rcx + 0x90], 0
000000014204bbce  488bf1               mov      rsi, rcx
000000014204bbd1  0f8408040000         je       0x14204bfdf
000000014204bbd7  48895c2438           mov      qword ptr [rsp + 0x38], rbx
000000014204bbdc  48897c2430           mov      qword ptr [rsp + 0x30], rdi
000000014204bbe1  e84a0faeff           call     0x141b2cb30
000000014204bbe6  488b8e98000000       mov      rcx, qword ptr [rsi + 0x98]
000000014204bbed  84c0                 test     al, al
000000014204bbef  0f84eb010000         je       0x14204bde0
000000014204bbf5  4885c9               test     rcx, rcx
000000014204bbf8  0f85d7030000         jne      0x14204bfd5
000000014204bbfe  8b86b0000000         mov      eax, dword ptr [rsi + 0xb0]
000000014204bc04  ba10000000           mov      edx, 0x10
000000014204bc09  488b9e90000000       mov      rbx, qword ptr [rsi + 0x90]
000000014204bc10  8d0c40               lea      ecx, [rax + rax*2]
000000014204bc13  c1e105               shl      ecx, 5
000000014204bc16  e8c544b6ff           call     0x141bb00e0
000000014204bc1b  4c6386b0000000       movsxd   r8, dword ptr [rsi + 0xb0]
000000014204bc22  488bc8               mov      rcx, rax
000000014204bc25  48898690000000       mov      qword ptr [rsi + 0x90], rax
000000014204bc2c  488986a0000000       mov      qword ptr [rsi + 0xa0], rax
000000014204bc33  4b8d1440             lea      rdx, [r8 + r8*2]
000000014204bc37  48c1e204             shl      rdx, 4
000000014204bc3b  478d0440             lea      r8d, [r8 + r8*2]
000000014204bc3f  4803d0               add      rdx, rax
000000014204bc42  41c1e004             shl      r8d, 4
000000014204bc46  48899698000000       mov      qword ptr [rsi + 0x98], rdx
000000014204bc4d  488bd3               mov      rdx, rbx
000000014204bc50  e89b76bdff           call     0x141c232f0
000000014204bc55  8b86b0000000         mov      eax, dword ptr [rsi + 0xb0]
000000014204bc5b  488bd3               mov      rdx, rbx
000000014204bc5e  488b8e98000000       mov      rcx, qword ptr [rsi + 0x98]
000000014204bc65  448d0440             lea      r8d, [rax + rax*2]
000000014204bc69  41c1e004             shl      r8d, 4
000000014204bc6d  e87e76bdff           call     0x141c232f0
000000014204bc72  488bcb               mov      rcx, rbx
000000014204bc75  e81643b6ff           call     0x141baff90
000000014204bc7a  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014204bc7e  4c8d4c2450           lea      r9, [rsp + 0x50]
000000014204bc83  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204bc8d  4c8d442458           lea      r8, [rsp + 0x58]
000000014204bc92  4803d8               add      rbx, rax
000000014204bc95  488d542420           lea      rdx, [rsp + 0x20]
000000014204bc9a  48c1cb22             ror      rbx, 0x22
000000014204bc9e  488d4c2468           lea      rcx, [rsp + 0x68]
000000014204bca3  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204bcad  4833d8               xor      rbx, rax
000000014204bcb0  48c1cb2b             ror      rbx, 0x2b
000000014204bcb4  e8c762fbff           call     0x142001f80
000000014204bcb9  448b442450           mov      r8d, dword ptr [rsp + 0x50]
000000014204bcbe  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
000000014204bcc2  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204bcca  488bfa               mov      rdi, rdx
000000014204bccd  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204bcd2  48237c2468           and      rdi, qword ptr [rsp + 0x68]
000000014204bcd7  488bc2               mov      rax, rdx
000000014204bcda  48d1e8               shr      rax, 1
000000014204bcdd  48d3ef               shr      rdi, cl
000000014204bce0  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204bcea  4823c1               and      rax, rcx
000000014204bced  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204bcf7  482bd0               sub      rdx, rax
000000014204bcfa  488bc2               mov      rax, rdx
000000014204bcfd  4823d1               and      rdx, rcx
000000014204bd00  48c1e802             shr      rax, 2
000000014204bd04  4823c1               and      rax, rcx
000000014204bd07  4803c2               add      rax, rdx
000000014204bd0a  488bc8               mov      rcx, rax
000000014204bd0d  48c1e904             shr      rcx, 4
000000014204bd11  4803c8               add      rcx, rax
000000014204bd14  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204bd1e  4823c8               and      rcx, rax
000000014204bd21  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204bd2b  480fafc8             imul     rcx, rax
000000014204bd2f  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204bd38  48c1e938             shr      rcx, 0x38
000000014204bd3c  4803c8               add      rcx, rax
000000014204bd3f  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204bd46  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204bd4a  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204bd54  48c1ca38             ror      rdx, 0x38
000000014204bd58  488d4c2460           lea      rcx, [rsp + 0x60]
000000014204bd5d  4803d0               add      rdx, rax
000000014204bd60  488b0531d8b201       mov      rax, qword ptr [rip + 0x1b2d831]
000000014204bd67  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204bd6e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204bd78  4833d0               xor      rdx, rax
000000014204bd7b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204bd85  482bd0               sub      rdx, rax
000000014204bd88  0fb60564c37f01       movzx    eax, byte ptr [rip + 0x17fc364]
000000014204bd8f  4833d0               xor      rdx, rax
000000014204bd92  4889542460           mov      qword ptr [rsp + 0x60], rdx
000000014204bd97  e8a4764ffe           call     0x140543440
000000014204bd9c  0f1f4000             nop      dword ptr [rax]
000000014204bda0  7836                 js       0x14204bdd8
000000014204bda2  c0fe00               sar      dh, 0
000000014204bda5  792a                 jns      0x14204bdd1
000000014204bda7  90                   nop      
000000014204bda8  90                   nop      
000000014204bda9  0f89781e0000         jns      0x14204dc27
000000014204bdaf  c7c334e85965         mov      ebx, 0x6559e834
000000014204bdb5  55                   push     rbp
000000014204bdb6  5b                   pop      rbx
000000014204bdb7  7725                 ja       0x14204bdde
000000014204bdb9  5c                   pop      rsp
000000014204bdba  5c                   pop      rsp
000000014204bdbb  80eee6               sub      dh, 0xe6
000000014204bdbe  e8874a0000           call     0x14205084a
000000014204bdc3  e80fc80100           call     0x1420685d7
000000014204bdc8  0f31                 rdtsc    
000000014204bdca  e8780e0100           call     0x14205cc47
000000014204bdcf  0f8b79080100         jnp      0x14205c64e
000000014204bdd5  69b8f69078d0e9cb0100 imul     edi, dword ptr [rax - 0x2f876f0a], 0x1cbe9
000000014204bddf  004885               add      byte ptr [rax - 0x7b], cl
000000014204bde2  c9                   leave    
000000014204bde3  0f84ec010000         je       0x14204bfd5
000000014204bde9  8b86b0000000         mov      eax, dword ptr [rsi + 0xb0]
000000014204bdef  ba10000000           mov      edx, 0x10
000000014204bdf4  488bbe90000000       mov      rdi, qword ptr [rsi + 0x90]
000000014204bdfb  488b9ea0000000       mov      rbx, qword ptr [rsi + 0xa0]
000000014204be02  8d0c40               lea      ecx, [rax + rax*2]
000000014204be05  c1e104               shl      ecx, 4
000000014204be08  e8d342b6ff           call     0x141bb00e0
000000014204be0d  448b86b0000000       mov      r8d, dword ptr [rsi + 0xb0]
000000014204be14  488bd3               mov      rdx, rbx
000000014204be17  488bc8               mov      rcx, rax
000000014204be1a  48898690000000       mov      qword ptr [rsi + 0x90], rax
000000014204be21  488986a0000000       mov      qword ptr [rsi + 0xa0], rax
000000014204be28  48c7869800000000000000 mov      qword ptr [rsi + 0x98], 0
000000014204be33  478d0440             lea      r8d, [r8 + r8*2]
000000014204be37  41c1e004             shl      r8d, 4
000000014204be3b  e8b074bdff           call     0x141c232f0
000000014204be40  488bcf               mov      rcx, rdi
000000014204be43  e84841b6ff           call     0x141baff90
000000014204be48  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014204be4c  4c8d4c2450           lea      r9, [rsp + 0x50]
000000014204be51  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204be5b  4c8d442458           lea      r8, [rsp + 0x58]
000000014204be60  4803d8               add      rbx, rax
000000014204be63  488d542420           lea      rdx, [rsp + 0x20]
000000014204be68  48c1cb22             ror      rbx, 0x22
000000014204be6c  488d4c2468           lea      rcx, [rsp + 0x68]
000000014204be71  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204be7b  4833d8               xor      rbx, rax
000000014204be7e  48c1cb2b             ror      rbx, 0x2b
000000014204be82  e8f960fbff           call     0x142001f80
000000014204be87  448b442450           mov      r8d, dword ptr [rsp + 0x50]
000000014204be8c  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
000000014204be90  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204be98  488bfa               mov      rdi, rdx
000000014204be9b  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204bea0  48237c2468           and      rdi, qword ptr [rsp + 0x68]
000000014204bea5  488bc2               mov      rax, rdx
000000014204bea8  48d1e8               shr      rax, 1
000000014204beab  48d3ef               shr      rdi, cl
000000014204beae  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204beb8  4823c1               and      rax, rcx
000000014204bebb  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204bec5  482bd0               sub      rdx, rax
000000014204bec8  488bc2               mov      rax, rdx
000000014204becb  4823d1               and      rdx, rcx
000000014204bece  48c1e802             shr      rax, 2
000000014204bed2  4823c1               and      rax, rcx
000000014204bed5  4803c2               add      rax, rdx
000000014204bed8  488bc8               mov      rcx, rax
000000014204bedb  48c1e904             shr      rcx, 4
000000014204bedf  4803c8               add      rcx, rax
000000014204bee2  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204beec  4823c8               and      rcx, rax
000000014204beef  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204bef9  480fafc8             imul     rcx, rax
000000014204befd  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204bf06  48c1e938             shr      rcx, 0x38
000000014204bf0a  4803c8               add      rcx, rax
000000014204bf0d  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204bf14  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204bf18  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204bf22  48c1ca38             ror      rdx, 0x38
000000014204bf26  488d4c2460           lea      rcx, [rsp + 0x60]
000000014204bf2b  4803d0               add      rdx, rax
000000014204bf2e  488b0563d6b201       mov      rax, qword ptr [rip + 0x1b2d663]
000000014204bf35  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204bf3c  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204bf46  4833d0               xor      rdx, rax
000000014204bf49  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204bf53  482bd0               sub      rdx, rax
000000014204bf56  0fb60596c17f01       movzx    eax, byte ptr [rip + 0x17fc196]
000000014204bf5d  4833d0               xor      rdx, rax
000000014204bf60  4889542460           mov      qword ptr [rsp + 0x60], rdx
000000014204bf65  e8d6744ffe           call     0x140543440
000000014204bf6a  660f1f440000         nop      word ptr [rax + rax]
000000014204bf70  80e1ff               and      cl, 0xff
000000014204bf73  86ed                 xchg     ch, ch
000000014204bf75  7322                 jae      0x14204bf99
000000014204bf77  c6c53b               mov      ch, 0x3b
000000014204bf7a  0f31                 rdtsc    
000000014204bf7c  80c02b               add      al, 0x2b
000000014204bf7f  f6de                 neg      dh
000000014204bf81  80c73e               add      bh, 0x3e
000000014204bf84  f6db                 neg      bl
000000014204bf86  f6d8                 neg      al
000000014204bf88  81c2e388c502         add      edx, 0x2c588e3
000000014204bf8e  0f86c9150000         jbe      0x14204d55d
000000014204bf94  6ab8                 push     -0x48
000000014204bf96  c7c5cfeb1033         mov      ebp, 0x3310ebcf
000000014204bf9c  80c02e               add      al, 0x2e
000000014204bf9f  81ed6f8d5fa5         sub      ebp, 0xa55f8d6f
000000014204bfa5  496bb4b31e0e488b44   imul     rsi, qword ptr [r11 + rsi*4 - 0x74b7f1e2], 0x44
000000014204bfae  2460                 and      al, 0x60
000000014204bfb0  f7df                 neg      edi
000000014204bfb2  488bd0               mov      rdx, rax
000000014204bfb5  488bce               mov      rcx, rsi
000000014204bfb8  48c1e22b             shl      rdx, 0x2b
000000014204bfbc  48c1e815             shr      rax, 0x15
000000014204bfc0  480bd0               or       rdx, rax
000000014204bfc3  4863c7               movsxd   rax, edi
000000014204bfc6  4823d0               and      rdx, rax
000000014204bfc9  4c8b8250020000       mov      r8, qword ptr [rdx + 0x250]
000000014204bfd0  e84be9ffff           call     0x14204a920
000000014204bfd5  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
000000014204bfda  488b7c2430           mov      rdi, qword ptr [rsp + 0x30]
000000014204bfdf  4883c440             add      rsp, 0x40
000000014204bfe3  5e                   pop      rsi
000000014204bfe4  c3                   ret      
