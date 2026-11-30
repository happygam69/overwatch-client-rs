; 0x142040c40..0x142040df1 linear .pdata disassembly
0000000142040c40  4053                 push     rbx
0000000142040c42  57                   push     rdi
0000000142040c43  4883ec38             sub      rsp, 0x38
0000000142040c47  488b19               mov      rbx, qword ptr [rcx]
0000000142040c4a  488bfa               mov      rdi, rdx
0000000142040c4d  4885db               test     rbx, rbx
0000000142040c50  0f8492010000         je       0x142040de8
0000000142040c56  8b4a4c               mov      ecx, dword ptr [rdx + 0x4c]
0000000142040c59  e86218c1ff           call     0x141c524c0
0000000142040c5e  4885c0               test     rax, rax
0000000142040c61  7409                 je       0x142040c6c
0000000142040c63  483bc3               cmp      rax, rbx
0000000142040c66  0f857c010000         jne      0x142040de8
0000000142040c6c  8b4f50               mov      ecx, dword ptr [rdi + 0x50]
0000000142040c6f  e84c18c1ff           call     0x141c524c0
0000000142040c74  4885c0               test     rax, rax
0000000142040c77  7409                 je       0x142040c82
0000000142040c79  483bc3               cmp      rax, rbx
0000000142040c7c  0f8466010000         je       0x142040de8
0000000142040c82  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000142040c87  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000142040c8c  4c8d442458           lea      r8, [rsp + 0x58]
0000000142040c91  488d542420           lea      rdx, [rsp + 0x20]
0000000142040c96  488d4c2468           lea      rcx, [rsp + 0x68]
0000000142040c9b  e8f07cfdff           call     0x142018990
0000000142040ca0  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000142040ca5  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
0000000142040ca9  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000142040cb1  488bf2               mov      rsi, rdx
0000000142040cb4  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142040cb9  4823742468           and      rsi, qword ptr [rsp + 0x68]
0000000142040cbe  488bc2               mov      rax, rdx
0000000142040cc1  48d1e8               shr      rax, 1
0000000142040cc4  48d3ee               shr      rsi, cl
0000000142040cc7  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142040cd1  4823c1               and      rax, rcx
0000000142040cd4  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142040cde  482bd0               sub      rdx, rax
0000000142040ce1  488bc2               mov      rax, rdx
0000000142040ce4  4823d1               and      rdx, rcx
0000000142040ce7  48c1e802             shr      rax, 2
0000000142040ceb  4823c1               and      rax, rcx
0000000142040cee  4803c2               add      rax, rdx
0000000142040cf1  488bc8               mov      rcx, rax
0000000142040cf4  48c1e904             shr      rcx, 4
0000000142040cf8  4803c8               add      rcx, rax
0000000142040cfb  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142040d05  4823c8               and      rcx, rax
0000000142040d08  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142040d12  480fafc8             imul     rcx, rax
0000000142040d16  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142040d1f  48c1e938             shr      rcx, 0x38
0000000142040d23  4803c8               add      rcx, rax
0000000142040d26  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142040d2d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142040d31  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142040d3b  48c1ca38             ror      rdx, 0x38
0000000142040d3f  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142040d44  4803d0               add      rdx, rax
0000000142040d47  488b054a88b301       mov      rax, qword ptr [rip + 0x1b3884a]
0000000142040d4e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142040d55  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142040d5f  4833d0               xor      rdx, rax
0000000142040d62  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142040d6c  482bd0               sub      rdx, rax
0000000142040d6f  0fb6057d738001       movzx    eax, byte ptr [rip + 0x180737d]
0000000142040d76  4833d0               xor      rdx, rax
0000000142040d79  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142040d7e  e8bd2650fe           call     0x140543440
0000000142040d83  771b                 ja       0x142040da0
0000000142040d85  8aff                 mov      bh, bh
0000000142040d87  760b                 jbe      0x142040d94
0000000142040d89  90                   nop      
0000000142040d8a  90                   nop      
0000000142040d8b  80eacd               sub      dl, 0xcd
0000000142040d8e  74ef                 je       0x142040d7f
0000000142040d90  80c615               add      dh, 0x15
0000000142040d93  e876280100           call     0x14205360e
0000000142040d98  f6dd                 neg      ch
0000000142040d9a  f6d9                 neg      cl
0000000142040d9c  83c03c               add      eax, 0x3c
0000000142040d9f  e8770c0100           call     0x142051a1b
0000000142040da4  c7c32bbc0192         mov      ebx, 0x9201bc2b
0000000142040daa  80ed16               sub      ch, 0x16
0000000142040dad  e8770e0100           call     0x142051c29
0000000142040db2  7ce6                 jl       0x142040d9a
0000000142040db4  e8ab9b0100           call     0x14205a964
0000000142040db9  4f6b9ebf4c488b44     imul     r11, qword ptr [r14 - 0x74b7b341], 0x44
0000000142040dc1  2460                 and      al, 0x60
0000000142040dc3  f7de                 neg      esi
0000000142040dc5  488bc8               mov      rcx, rax
0000000142040dc8  48c1e815             shr      rax, 0x15
0000000142040dcc  48c1e12b             shl      rcx, 0x2b
0000000142040dd0  480bc8               or       rcx, rax
0000000142040dd3  4863c6               movsxd   rax, esi
0000000142040dd6  488b742430           mov      rsi, qword ptr [rsp + 0x30]
0000000142040ddb  4823c8               and      rcx, rax
0000000142040dde  7408                 je       0x142040de8
0000000142040de0  488bd7               mov      rdx, rdi
0000000142040de3  e8c8b3fcff           call     0x14200c1b0
0000000142040de8  b001                 mov      al, 1
0000000142040dea  4883c438             add      rsp, 0x38
0000000142040dee  5f                   pop      rdi
0000000142040def  5b                   pop      rbx
0000000142040df0  c3                   ret      
