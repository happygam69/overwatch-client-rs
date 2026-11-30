; 0x140cbab20..0x140cbacb7 linear .pdata disassembly
0000000140cbab20  4053                 push     rbx
0000000140cbab22  56                   push     rsi
0000000140cbab23  57                   push     rdi
0000000140cbab24  4883ec30             sub      rsp, 0x30
0000000140cbab28  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cbab2c  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000140cbab31  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cbab3b  4c8d442460           lea      r8, [rsp + 0x60]
0000000140cbab40  4803d8               add      rbx, rax
0000000140cbab43  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cbab48  48c1cb22             ror      rbx, 0x22
0000000140cbab4c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cbab56  4833d8               xor      rbx, rax
0000000140cbab59  0fb7f2               movzx    esi, dx
0000000140cbab5c  488d542428           lea      rdx, [rsp + 0x28]
0000000140cbab61  48c1cb2b             ror      rbx, 0x2b
0000000140cbab65  e826de3501           call     0x142018990
0000000140cbab6a  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000140cbab6f  8b4c2460             mov      ecx, dword ptr [rsp + 0x60]
0000000140cbab73  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cbab7b  488bfa               mov      rdi, rdx
0000000140cbab7e  4823542428           and      rdx, qword ptr [rsp + 0x28]
0000000140cbab83  48237c2420           and      rdi, qword ptr [rsp + 0x20]
0000000140cbab88  488bc2               mov      rax, rdx
0000000140cbab8b  48d1e8               shr      rax, 1
0000000140cbab8e  48d3ef               shr      rdi, cl
0000000140cbab91  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cbab9b  4823c1               and      rax, rcx
0000000140cbab9e  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cbaba8  482bd0               sub      rdx, rax
0000000140cbabab  488bc2               mov      rax, rdx
0000000140cbabae  4823d1               and      rdx, rcx
0000000140cbabb1  48c1e802             shr      rax, 2
0000000140cbabb5  4823c1               and      rax, rcx
0000000140cbabb8  4803c2               add      rax, rdx
0000000140cbabbb  488bc8               mov      rcx, rax
0000000140cbabbe  48c1e904             shr      rcx, 4
0000000140cbabc2  4803c8               add      rcx, rax
0000000140cbabc5  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cbabcf  4823c8               and      rcx, rax
0000000140cbabd2  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cbabdc  480fafc8             imul     rcx, rax
0000000140cbabe0  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cbabe9  48c1e938             shr      rcx, 0x38
0000000140cbabed  4803c8               add      rcx, rax
0000000140cbabf0  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cbabf7  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cbabfb  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cbac05  48c1ca38             ror      rdx, 0x38
0000000140cbac09  488d4c2468           lea      rcx, [rsp + 0x68]
0000000140cbac0e  4803d0               add      rdx, rax
0000000140cbac11  488b0580e9eb02       mov      rax, qword ptr [rip + 0x2ebe980]
0000000140cbac18  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cbac1f  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cbac29  4833d0               xor      rdx, rax
0000000140cbac2c  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cbac36  482bd0               sub      rdx, rax
0000000140cbac39  0fb605b3d4b802       movzx    eax, byte ptr [rip + 0x2b8d4b3]
0000000140cbac40  4833d0               xor      rdx, rax
0000000140cbac43  4889542468           mov      qword ptr [rsp + 0x68], rdx
0000000140cbac48  e8f38788ff           call     0x140543440
0000000140cbac4d  0f1f00               nop      dword ptr [rax]
0000000140cbac50  80cb00               or       bl, 0
0000000140cbac53  7125                 jno      0x140cbac7a
0000000140cbac55  6690                 nop      
0000000140cbac57  6690                 nop      
0000000140cbac59  c6c5ce               mov      ch, 0xce
0000000140cbac5c  81c05054522f         add      eax, 0x2f525450
0000000140cbac62  f6da                 neg      dl
0000000140cbac64  68712434f7           push     -0x8cbdb8f
0000000140cbac69  0f31                 rdtsc    
0000000140cbac6b  7d1e                 jge      0x140cbac8b
0000000140cbac6d  81ea16a451c1         sub      edx, 0xc151a416
0000000140cbac73  80eeb4               sub      dh, 0xb4
0000000140cbac76  80c003               add      al, 3
0000000140cbac79  e871e90000           call     0x140cc95ef
0000000140cbac7e  e8a5740000           call     0x140cc2128
0000000140cbac83  c0bcf95a7d31172a     sar      byte ptr [rcx + rdi*8 + 0x17317d5a], 0x2a
0000000140cbac8b  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
0000000140cbac90  f7df                 neg      edi
0000000140cbac92  488bc1               mov      rax, rcx
0000000140cbac95  48c1e915             shr      rcx, 0x15
0000000140cbac99  48c1e02b             shl      rax, 0x2b
0000000140cbac9d  480bc1               or       rax, rcx
0000000140cbaca0  4863cf               movsxd   rcx, edi
0000000140cbaca3  4823c1               and      rax, rcx
0000000140cbaca6  7407                 je       0x140cbacaf
0000000140cbaca8  6689b0bc000000       mov      word ptr [rax + 0xbc], si
0000000140cbacaf  4883c430             add      rsp, 0x30
0000000140cbacb3  5f                   pop      rdi
0000000140cbacb4  5e                   pop      rsi
0000000140cbacb5  5b                   pop      rbx
0000000140cbacb6  c3                   ret      
