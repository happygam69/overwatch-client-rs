; 0x14204b4b0..0x14204bbb7 linear .pdata disassembly
000000014204b4b0  4053                 push     rbx
000000014204b4b2  57                   push     rdi
000000014204b4b3  4155                 push     r13
000000014204b4b5  4156                 push     r14
000000014204b4b7  4883ec48             sub      rsp, 0x48
000000014204b4bb  488bd9               mov      rbx, rcx
000000014204b4be  450fb6e8             movzx    r13d, r8b
000000014204b4c2  488b4930             mov      rcx, qword ptr [rcx + 0x30]
000000014204b4c6  4c8bf2               mov      r14, rdx
000000014204b4c9  807b2900             cmp      byte ptr [rbx + 0x29], 0
000000014204b4cd  0f840c020000         je       0x14204b6df
000000014204b4d3  4885c9               test     rcx, rcx
000000014204b4d6  0f840e060000         je       0x14204baea
000000014204b4dc  4c8b83a8000000       mov      r8, qword ptr [rbx + 0xa8]
000000014204b4e3  488b93a0000000       mov      rdx, qword ptr [rbx + 0xa0]
000000014204b4ea  e8315b0800           call     0x1420d1020
000000014204b4ef  e83c16aeff           call     0x141b2cb30
000000014204b4f4  84c0                 test     al, al
000000014204b4f6  0f84ee050000         je       0x14204baea
000000014204b4fc  488b8b98000000       mov      rcx, qword ptr [rbx + 0x98]
000000014204b503  4885c9               test     rcx, rcx
000000014204b506  7512                 jne      0x14204b51a
000000014204b508  488bcb               mov      rcx, rbx
000000014204b50b  4883c448             add      rsp, 0x48
000000014204b50f  415e                 pop      r14
000000014204b511  415d                 pop      r13
000000014204b513  5f                   pop      rdi
000000014204b514  5b                   pop      rbx
000000014204b515  e9a6060000           jmp      0x14204bbc0
000000014204b51a  4584ed               test     r13b, r13b
000000014204b51d  0f8498010000         je       0x14204b6bb
000000014204b523  488b5b08             mov      rbx, qword ptr [rbx + 8]
000000014204b527  4c8d4c2470           lea      r9, [rsp + 0x70]
000000014204b52c  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204b536  4c8d442420           lea      r8, [rsp + 0x20]
000000014204b53b  4803d8               add      rbx, rax
000000014204b53e  488d542438           lea      rdx, [rsp + 0x38]
000000014204b543  48c1cb22             ror      rbx, 0x22
000000014204b547  488d4c2430           lea      rcx, [rsp + 0x30]
000000014204b54c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204b556  4833d8               xor      rbx, rax
000000014204b559  48c1cb2b             ror      rbx, 0x2b
000000014204b55d  e81e6afbff           call     0x142001f80
000000014204b562  448b442470           mov      r8d, dword ptr [rsp + 0x70]
000000014204b567  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
000000014204b56b  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204b573  488bfa               mov      rdi, rdx
000000014204b576  4823542438           and      rdx, qword ptr [rsp + 0x38]
000000014204b57b  48237c2430           and      rdi, qword ptr [rsp + 0x30]
000000014204b580  488bc2               mov      rax, rdx
000000014204b583  48d1e8               shr      rax, 1
000000014204b586  48d3ef               shr      rdi, cl
000000014204b589  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204b593  4823c1               and      rax, rcx
000000014204b596  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204b5a0  482bd0               sub      rdx, rax
000000014204b5a3  488bc2               mov      rax, rdx
000000014204b5a6  4823d1               and      rdx, rcx
000000014204b5a9  48c1e802             shr      rax, 2
000000014204b5ad  4823c1               and      rax, rcx
000000014204b5b0  4803c2               add      rax, rdx
000000014204b5b3  488bc8               mov      rcx, rax
000000014204b5b6  48c1e904             shr      rcx, 4
000000014204b5ba  4803c8               add      rcx, rax
000000014204b5bd  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204b5c7  4823c8               and      rcx, rax
000000014204b5ca  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204b5d4  480fafc8             imul     rcx, rax
000000014204b5d8  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204b5e1  48c1e938             shr      rcx, 0x38
000000014204b5e5  4803c8               add      rcx, rax
000000014204b5e8  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204b5ef  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204b5f3  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204b5fd  48c1ca38             ror      rdx, 0x38
000000014204b601  488d4c2428           lea      rcx, [rsp + 0x28]
000000014204b606  4803d0               add      rdx, rax
000000014204b609  488b0588dfb201       mov      rax, qword ptr [rip + 0x1b2df88]
000000014204b610  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204b617  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204b621  4833d0               xor      rdx, rax
000000014204b624  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204b62e  482bd0               sub      rdx, rax
000000014204b631  0fb605bbca7f01       movzx    eax, byte ptr [rip + 0x17fcabb]
000000014204b638  4833d0               xor      rdx, rax
000000014204b63b  4889542428           mov      qword ptr [rsp + 0x28], rdx
000000014204b640  e8fb7d4ffe           call     0x140543440
000000014204b645  6666660f1f840000000000 nop      word ptr [rax + rax]
000000014204b650  7f36                 jg       0x14204b688
000000014204b652  c0e800               shr      al, 0
000000014204b655  7e10                 jle      0x14204b667
000000014204b657  0f8d7e300100         jge      0x14205e6db
000000014204b65d  0f81c4910000         jno      0x142054827
000000014204b663  81c2d0517e18         add      edx, 0x187e51d0
000000014204b669  c7c3cd60e782         mov      ebx, 0x82e760cd
000000014204b66f  7970                 jns      0x14204b6e1
000000014204b671  e8d6270100           call     0x14205de4c
000000014204b676  80c6d4               add      dh, 0xd4
000000014204b679  0f31                 rdtsc    
000000014204b67b  c6c787               mov      bh, 0x87
000000014204b67e  c7c1bc907ed5         mov      ecx, 0xd57e90bc
000000014204b684  6a3c                 push     0x3c
000000014204b686  81a97f019b488b442428 sub      dword ptr [rcx + 0x489b017f], 0x2824448b
000000014204b690  f7df                 neg      edi
000000014204b692  488bc8               mov      rcx, rax
000000014204b695  ba04000000           mov      edx, 4
000000014204b69a  48c1e12b             shl      rcx, 0x2b
000000014204b69e  48c1e815             shr      rax, 0x15
000000014204b6a2  480bc8               or       rcx, rax
000000014204b6a5  4863c7               movsxd   rax, edi
000000014204b6a8  4823c8               and      rcx, rax
000000014204b6ab  e80047fbff           call     0x141fffdb0
000000014204b6b0  4883c448             add      rsp, 0x48
000000014204b6b4  415e                 pop      r14
000000014204b6b6  415d                 pop      r13
000000014204b6b8  5f                   pop      rdi
000000014204b6b9  5b                   pop      rbx
000000014204b6ba  c3                   ret      
000000014204b6bb  8b83b4000000         mov      eax, dword ptr [rbx + 0xb4]
000000014204b6c1  488b93a0000000       mov      rdx, qword ptr [rbx + 0xa0]
000000014204b6c8  448d0440             lea      r8d, [rax + rax*2]
000000014204b6cc  41c1e004             shl      r8d, 4
000000014204b6d0  4883c448             add      rsp, 0x48
000000014204b6d4  415e                 pop      r14
000000014204b6d6  415d                 pop      r13
000000014204b6d8  5f                   pop      rdi
000000014204b6d9  5b                   pop      rbx
000000014204b6da  e9117cbdff           jmp      0x141c232f0
000000014204b6df  4885c9               test     rcx, rcx
000000014204b6e2  7515                 jne      0x14204b6f9
000000014204b6e4  4533c0               xor      r8d, r8d
000000014204b6e7  448983b4000000       mov      dword ptr [rbx + 0xb4], r8d
000000014204b6ee  4883c448             add      rsp, 0x48
000000014204b6f2  415e                 pop      r14
000000014204b6f4  415d                 pop      r13
000000014204b6f6  5f                   pop      rdi
000000014204b6f7  5b                   pop      rbx
000000014204b6f8  c3                   ret      
000000014204b6f9  4c89a42488000000     mov      qword ptr [rsp + 0x88], r12
000000014204b701  448ba3b4000000       mov      r12d, dword ptr [rbx + 0xb4]
000000014204b708  e883a487fe           call     0x1408c5b90
000000014204b70d  8983b4000000         mov      dword ptr [rbx + 0xb4], eax
000000014204b713  e81814aeff           call     0x141b2cb30
000000014204b718  84c0                 test     al, al
000000014204b71a  0f84f4030000         je       0x14204bb14
000000014204b720  8b83b0000000         mov      eax, dword ptr [rbx + 0xb0]
000000014204b726  48896c2478           mov      qword ptr [rsp + 0x78], rbp
000000014204b72b  4889b42480000000     mov      qword ptr [rsp + 0x80], rsi
000000014204b733  4c897c2440           mov      qword ptr [rsp + 0x40], r15
000000014204b738  3983b4000000         cmp      dword ptr [rbx + 0xb4], eax
000000014204b73e  0f8e30010000         jle      0x14204b874
000000014204b744  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
000000014204b74b  c783b0000000ff000000 mov      dword ptr [rbx + 0xb0], 0xff
000000014204b755  e83648b6ff           call     0x141baff90
000000014204b75a  8b8bb0000000         mov      ecx, dword ptr [rbx + 0xb0]
000000014204b760  ba10000000           mov      edx, 0x10
000000014204b765  c1e105               shl      ecx, 5
000000014204b768  e87349b6ff           call     0x141bb00e0
000000014204b76d  488bb390000000       mov      rsi, qword ptr [rbx + 0x90]
000000014204b774  4c8dbba0000000       lea      r15, [rbx + 0xa0]
000000014204b77b  498b3f               mov      rdi, qword ptr [r15]
000000014204b77e  ba10000000           mov      edx, 0x10
000000014204b783  488983a8000000       mov      qword ptr [rbx + 0xa8], rax
000000014204b78a  8b83b0000000         mov      eax, dword ptr [rbx + 0xb0]
000000014204b790  8d0c40               lea      ecx, [rax + rax*2]
000000014204b793  c1e105               shl      ecx, 5
000000014204b796  e84549b6ff           call     0x141bb00e0
000000014204b79b  48638bb0000000       movsxd   rcx, dword ptr [rbx + 0xb0]
000000014204b7a2  488dab98000000       lea      rbp, [rbx + 0x98]
000000014204b7a9  458bc4               mov      r8d, r12d
000000014204b7ac  48898390000000       mov      qword ptr [rbx + 0x90], rax
000000014204b7b3  498907               mov      qword ptr [r15], rax
000000014204b7b6  488d1449             lea      rdx, [rcx + rcx*2]
000000014204b7ba  488b4b30             mov      rcx, qword ptr [rbx + 0x30]
000000014204b7be  48c1e204             shl      rdx, 4
000000014204b7c2  4803d0               add      rdx, rax
000000014204b7c5  48895500             mov      qword ptr [rbp], rdx
000000014204b7c9  498bd6               mov      rdx, r14
000000014204b7cc  e80f590800           call     0x1420d10e0
000000014204b7d1  4585e4               test     r12d, r12d
000000014204b7d4  7e65                 jle      0x14204b83b
000000014204b7d6  4533c0               xor      r8d, r8d
000000014204b7d9  443983b4000000       cmp      dword ptr [rbx + 0xb4], r8d
000000014204b7e0  7e59                 jle      0x14204b83b
000000014204b7e2  458bd0               mov      r10d, r8d
000000014204b7e5  458bc8               mov      r9d, r8d
000000014204b7e8  0f1f840000000000     nop      dword ptr [rax + rax]
000000014204b7f0  498b06               mov      rax, qword ptr [r14]
000000014204b7f3  490fbf0c01           movsx    rcx, word ptr [r9 + rax]
000000014204b7f8  6683f9ff             cmp      cx, -1
000000014204b7fc  7429                 je       0x14204b827
000000014204b7fe  498b17               mov      rdx, qword ptr [r15]
000000014204b801  488d0c49             lea      rcx, [rcx + rcx*2]
000000014204b805  4803c9               add      rcx, rcx
000000014204b808  0f1004cf             movups   xmm0, xmmword ptr [rdi + rcx*8]
000000014204b80c  420f110412           movups   xmmword ptr [rdx + r10], xmm0
000000014204b811  0f104ccf10           movups   xmm1, xmmword ptr [rdi + rcx*8 + 0x10]
000000014204b816  420f114c1210         movups   xmmword ptr [rdx + r10 + 0x10], xmm1
000000014204b81c  0f1044cf20           movups   xmm0, xmmword ptr [rdi + rcx*8 + 0x20]
000000014204b821  420f11441220         movups   xmmword ptr [rdx + r10 + 0x20], xmm0
000000014204b827  41ffc0               inc      r8d
000000014204b82a  4983c102             add      r9, 2
000000014204b82e  4983c230             add      r10, 0x30
000000014204b832  443b83b4000000       cmp      r8d, dword ptr [rbx + 0xb4]
000000014204b839  7cb5                 jl       0x14204b7f0
000000014204b83b  488bce               mov      rcx, rsi
000000014204b83e  e84d47b6ff           call     0x141baff90
000000014204b843  488bfd               mov      rdi, rbp
000000014204b846  498bf7               mov      rsi, r15
000000014204b849  4585e4               test     r12d, r12d
000000014204b84c  0f84df000000         je       0x14204b931
000000014204b852  4584ed               test     r13b, r13b
000000014204b855  0f84d6000000         je       0x14204b931
000000014204b85b  4c8b83a8000000       mov      r8, qword ptr [rbx + 0xa8]
000000014204b862  488b5500             mov      rdx, qword ptr [rbp]
000000014204b866  488b4b30             mov      rcx, qword ptr [rbx + 0x30]
000000014204b86a  e8b1570800           call     0x1420d1020
000000014204b86f  e9d9000000           jmp      0x14204b94d
000000014204b874  488dbb98000000       lea      rdi, [rbx + 0x98]
000000014204b87b  488b0f               mov      rcx, qword ptr [rdi]
000000014204b87e  4885c9               test     rcx, rcx
000000014204b881  7514                 jne      0x14204b897
000000014204b883  488bcb               mov      rcx, rbx
000000014204b886  e835030000           call     0x14204bbc0
000000014204b88b  488bef               mov      rbp, rdi
000000014204b88e  4c8dbba0000000       lea      r15, [rbx + 0xa0]
000000014204b895  ebac                 jmp      0x14204b843
000000014204b897  488db3a0000000       lea      rsi, [rbx + 0xa0]
000000014204b89e  458bc4               mov      r8d, r12d
000000014204b8a1  488b06               mov      rax, qword ptr [rsi]
000000014204b8a4  498bd6               mov      rdx, r14
000000014204b8a7  488907               mov      qword ptr [rdi], rax
000000014204b8aa  48890e               mov      qword ptr [rsi], rcx
000000014204b8ad  488b4b30             mov      rcx, qword ptr [rbx + 0x30]
000000014204b8b1  e82a580800           call     0x1420d10e0
000000014204b8b6  488bef               mov      rbp, rdi
000000014204b8b9  4c8bfe               mov      r15, rsi
000000014204b8bc  4585e4               test     r12d, r12d
000000014204b8bf  7e82                 jle      0x14204b843
000000014204b8c1  4533c0               xor      r8d, r8d
000000014204b8c4  443983b4000000       cmp      dword ptr [rbx + 0xb4], r8d
000000014204b8cb  0f8e72ffffff         jle      0x14204b843
000000014204b8d1  458bd0               mov      r10d, r8d
000000014204b8d4  458bc8               mov      r9d, r8d
000000014204b8d7  660f1f840000000000   nop      word ptr [rax + rax]
000000014204b8e0  498b06               mov      rax, qword ptr [r14]
000000014204b8e3  490fbf0c01           movsx    rcx, word ptr [r9 + rax]
000000014204b8e8  6683f9ff             cmp      cx, -1
000000014204b8ec  742a                 je       0x14204b918
000000014204b8ee  488b06               mov      rax, qword ptr [rsi]
000000014204b8f1  488d1449             lea      rdx, [rcx + rcx*2]
000000014204b8f5  48c1e204             shl      rdx, 4
000000014204b8f9  480317               add      rdx, qword ptr [rdi]
000000014204b8fc  0f1002               movups   xmm0, xmmword ptr [rdx]
000000014204b8ff  420f110410           movups   xmmword ptr [rax + r10], xmm0
000000014204b904  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
000000014204b908  420f114c1010         movups   xmmword ptr [rax + r10 + 0x10], xmm1
000000014204b90e  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
000000014204b912  420f11441020         movups   xmmword ptr [rax + r10 + 0x20], xmm0
000000014204b918  41ffc0               inc      r8d
000000014204b91b  4983c102             add      r9, 2
000000014204b91f  4983c230             add      r10, 0x30
000000014204b923  443b83b4000000       cmp      r8d, dword ptr [rbx + 0xb4]
000000014204b92a  7cb4                 jl       0x14204b8e0
000000014204b92c  e921ffffff           jmp      0x14204b852
000000014204b931  4c8b83a8000000       mov      r8, qword ptr [rbx + 0xa8]
000000014204b938  488b16               mov      rdx, qword ptr [rsi]
000000014204b93b  488b4b30             mov      rcx, qword ptr [rbx + 0x30]
000000014204b93f  e8dc560800           call     0x1420d1020
000000014204b944  4584ed               test     r13b, r13b
000000014204b947  0f84a8010000         je       0x14204baf5
000000014204b94d  488b5b08             mov      rbx, qword ptr [rbx + 8]
000000014204b951  4c8d4c2470           lea      r9, [rsp + 0x70]
000000014204b956  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204b960  4c8d442420           lea      r8, [rsp + 0x20]
000000014204b965  4803d8               add      rbx, rax
000000014204b968  488d542430           lea      rdx, [rsp + 0x30]
000000014204b96d  48c1cb22             ror      rbx, 0x22
000000014204b971  488d4c2438           lea      rcx, [rsp + 0x38]
000000014204b976  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204b980  4833d8               xor      rbx, rax
000000014204b983  48c1cb2b             ror      rbx, 0x2b
000000014204b987  e8f465fbff           call     0x142001f80
000000014204b98c  448b442470           mov      r8d, dword ptr [rsp + 0x70]
000000014204b991  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
000000014204b995  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204b99d  488bfa               mov      rdi, rdx
000000014204b9a0  4823542430           and      rdx, qword ptr [rsp + 0x30]
000000014204b9a5  48237c2438           and      rdi, qword ptr [rsp + 0x38]
000000014204b9aa  488bc2               mov      rax, rdx
000000014204b9ad  48d1e8               shr      rax, 1
000000014204b9b0  48d3ef               shr      rdi, cl
000000014204b9b3  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204b9bd  4823c1               and      rax, rcx
000000014204b9c0  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204b9ca  482bd0               sub      rdx, rax
000000014204b9cd  488bc2               mov      rax, rdx
000000014204b9d0  4823d1               and      rdx, rcx
000000014204b9d3  48c1e802             shr      rax, 2
000000014204b9d7  4823c1               and      rax, rcx
000000014204b9da  4803c2               add      rax, rdx
000000014204b9dd  488bc8               mov      rcx, rax
000000014204b9e0  48c1e904             shr      rcx, 4
000000014204b9e4  4803c8               add      rcx, rax
000000014204b9e7  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204b9f1  4823c8               and      rcx, rax
000000014204b9f4  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204b9fe  480fafc8             imul     rcx, rax
000000014204ba02  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204ba0b  48c1e938             shr      rcx, 0x38
000000014204ba0f  4803c8               add      rcx, rax
000000014204ba12  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204ba19  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204ba1d  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204ba27  48c1ca38             ror      rdx, 0x38
000000014204ba2b  488d4c2428           lea      rcx, [rsp + 0x28]
000000014204ba30  4803d0               add      rdx, rax
000000014204ba33  488b055edbb201       mov      rax, qword ptr [rip + 0x1b2db5e]
000000014204ba3a  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204ba41  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204ba4b  4833d0               xor      rdx, rax
000000014204ba4e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204ba58  482bd0               sub      rdx, rax
000000014204ba5b  0fb60591c67f01       movzx    eax, byte ptr [rip + 0x17fc691]
000000014204ba62  4833d0               xor      rdx, rax
000000014204ba65  4889542428           mov      qword ptr [rsp + 0x28], rdx
000000014204ba6a  e8d1794ffe           call     0x140543440
000000014204ba6f  90                   nop      
000000014204ba70  a8da                 test     al, 0xda
000000014204ba72  86f6                 xchg     dh, dh
000000014204ba74  7111                 jno      0x14204ba87
000000014204ba76  52                   push     rdx
000000014204ba77  6adb                 push     -0x25
000000014204ba79  f6d8                 neg      al
000000014204ba7b  0f31                 rdtsc    
000000014204ba7d  81c3111d34d9         add      ebx, 0xd9341d11
000000014204ba83  c7c54ef17122         mov      ebp, 0x2271f14e
000000014204ba89  0f8013c10100         jo       0x142067ba2
000000014204ba8f  81ed8619243d         sub      ebp, 0x3d241986
000000014204ba95  0f826a890000         jb       0x142054405
000000014204ba9b  81c7b8890fa9         add      edi, 0xa90f89b8
000000014204baa1  c7c79037458a         mov      edi, 0x8a453790
000000014204baa7  6ba0ae5c488b44       imul     esp, dword ptr [rax - 0x74b7a352], 0x44
000000014204baae  2428                 and      al, 0x28
000000014204bab0  f7df                 neg      edi
000000014204bab2  488bc8               mov      rcx, rax
000000014204bab5  ba04000000           mov      edx, 4
000000014204baba  48c1e12b             shl      rcx, 0x2b
000000014204babe  48c1e815             shr      rax, 0x15
000000014204bac2  480bc8               or       rcx, rax
000000014204bac5  4863c7               movsxd   rax, edi
000000014204bac8  4823c8               and      rcx, rax
000000014204bacb  e8e042fbff           call     0x141fffdb0
000000014204bad0  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
000000014204bad5  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
000000014204badd  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
000000014204bae2  4c8ba42488000000     mov      r12, qword ptr [rsp + 0x88]
000000014204baea  4883c448             add      rsp, 0x48
000000014204baee  415e                 pop      r14
000000014204baf0  415d                 pop      r13
000000014204baf2  5f                   pop      rdi
000000014204baf3  5b                   pop      rbx
000000014204baf4  c3                   ret      
000000014204baf5  8b83b4000000         mov      eax, dword ptr [rbx + 0xb4]
000000014204bafb  85c0                 test     eax, eax
000000014204bafd  7ed1                 jle      0x14204bad0
000000014204baff  488b16               mov      rdx, qword ptr [rsi]
000000014204bb02  448d0440             lea      r8d, [rax + rax*2]
000000014204bb06  488b0f               mov      rcx, qword ptr [rdi]
000000014204bb09  41c1e004             shl      r8d, 4
000000014204bb0d  e8de77bdff           call     0x141c232f0
000000014204bb12  ebbc                 jmp      0x14204bad0
000000014204bb14  488b4b30             mov      rcx, qword ptr [rbx + 0x30]
000000014204bb18  458bc4               mov      r8d, r12d
000000014204bb1b  498bd6               mov      rdx, r14
000000014204bb1e  e8bd550800           call     0x1420d10e0
000000014204bb23  8b83b0000000         mov      eax, dword ptr [rbx + 0xb0]
000000014204bb29  3983b4000000         cmp      dword ptr [rbx + 0xb4], eax
000000014204bb2f  7e6a                 jle      0x14204bb9b
000000014204bb31  488b8b90000000       mov      rcx, qword ptr [rbx + 0x90]
000000014204bb38  c783b0000000ff000000 mov      dword ptr [rbx + 0xb0], 0xff
000000014204bb42  e84944b6ff           call     0x141baff90
000000014204bb47  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
000000014204bb4e  e83d44b6ff           call     0x141baff90
000000014204bb53  8b83b0000000         mov      eax, dword ptr [rbx + 0xb0]
000000014204bb59  ba10000000           mov      edx, 0x10
000000014204bb5e  8d0c40               lea      ecx, [rax + rax*2]
000000014204bb61  c1e104               shl      ecx, 4
000000014204bb64  e87745b6ff           call     0x141bb00e0
000000014204bb69  8b8bb0000000         mov      ecx, dword ptr [rbx + 0xb0]
000000014204bb6f  4533c0               xor      r8d, r8d
000000014204bb72  c1e105               shl      ecx, 5
000000014204bb75  ba10000000           mov      edx, 0x10
000000014204bb7a  48898390000000       mov      qword ptr [rbx + 0x90], rax
000000014204bb81  488983a0000000       mov      qword ptr [rbx + 0xa0], rax
000000014204bb88  4c898398000000       mov      qword ptr [rbx + 0x98], r8
000000014204bb8f  e84c45b6ff           call     0x141bb00e0
000000014204bb94  488983a8000000       mov      qword ptr [rbx + 0xa8], rax
000000014204bb9b  4c8b83a8000000       mov      r8, qword ptr [rbx + 0xa8]
000000014204bba2  488b93a0000000       mov      rdx, qword ptr [rbx + 0xa0]
000000014204bba9  488b4b30             mov      rcx, qword ptr [rbx + 0x30]
000000014204bbad  e86e540800           call     0x1420d1020
000000014204bbb2  e92bffffff           jmp      0x14204bae2
