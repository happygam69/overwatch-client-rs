; 0x140caa400..0x140caa594 linear .pdata disassembly
0000000140caa400  4053                 push     rbx
0000000140caa402  57                   push     rdi
0000000140caa403  4883ec38             sub      rsp, 0x38
0000000140caa407  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140caa40b  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000140caa410  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140caa41a  4c8d442458           lea      r8, [rsp + 0x58]
0000000140caa41f  4803d8               add      rbx, rax
0000000140caa422  488d542420           lea      rdx, [rsp + 0x20]
0000000140caa427  48c1cb22             ror      rbx, 0x22
0000000140caa42b  488d4c2468           lea      rcx, [rsp + 0x68]
0000000140caa430  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140caa43a  4833d8               xor      rbx, rax
0000000140caa43d  48c1cb2b             ror      rbx, 0x2b
0000000140caa441  e84ae53601           call     0x142018990
0000000140caa446  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000140caa44b  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
0000000140caa44f  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140caa457  488bfa               mov      rdi, rdx
0000000140caa45a  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000140caa45f  48237c2468           and      rdi, qword ptr [rsp + 0x68]
0000000140caa464  488bc2               mov      rax, rdx
0000000140caa467  48d1e8               shr      rax, 1
0000000140caa46a  48d3ef               shr      rdi, cl
0000000140caa46d  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140caa477  4823c1               and      rax, rcx
0000000140caa47a  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140caa484  482bd0               sub      rdx, rax
0000000140caa487  488bc2               mov      rax, rdx
0000000140caa48a  4823d1               and      rdx, rcx
0000000140caa48d  48c1e802             shr      rax, 2
0000000140caa491  4823c1               and      rax, rcx
0000000140caa494  4803c2               add      rax, rdx
0000000140caa497  488bc8               mov      rcx, rax
0000000140caa49a  48c1e904             shr      rcx, 4
0000000140caa49e  4803c8               add      rcx, rax
0000000140caa4a1  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140caa4ab  4823c8               and      rcx, rax
0000000140caa4ae  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140caa4b8  480fafc8             imul     rcx, rax
0000000140caa4bc  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140caa4c5  48c1e938             shr      rcx, 0x38
0000000140caa4c9  4803c8               add      rcx, rax
0000000140caa4cc  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140caa4d3  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140caa4d7  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140caa4e1  48c1ca38             ror      rdx, 0x38
0000000140caa4e5  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140caa4ea  4803d0               add      rdx, rax
0000000140caa4ed  488b05a4f0ec02       mov      rax, qword ptr [rip + 0x2ecf0a4]
0000000140caa4f4  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140caa4fb  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140caa505  4833d0               xor      rdx, rax
0000000140caa508  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140caa512  482bd0               sub      rdx, rax
0000000140caa515  0fb605d7dbb902       movzx    eax, byte ptr [rip + 0x2b9dbd7]
0000000140caa51c  4833d0               xor      rdx, rax
0000000140caa51f  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000140caa524  e8178f89ff           call     0x140543440
0000000140caa529  0f1f8000000000       nop      dword ptr [rax]
0000000140caa530  f9                   stc      
0000000140caa531  7222                 jb       0x140caa555
0000000140caa533  90                   nop      
0000000140caa534  90                   nop      
0000000140caa535  e83c040100           call     0x140cba976
0000000140caa53a  e85ae60000           call     0x140cb8b99
0000000140caa53f  f6db                 neg      bl
0000000140caa541  81eb629b317b         sub      ebx, 0x7b319b62
0000000140caa547  0f803c590100         jo       0x140cbfe89
0000000140caa54d  83c618               add      esi, 0x18
0000000140caa550  c6c7c1               mov      bh, 0xc1
0000000140caa553  0f8572140000         jne      0x140cab9cb
0000000140caa559  80c1b3               add      cl, 0xb3
0000000140caa55c  0f31                 rdtsc    
0000000140caa55e  c6c17e               mov      cl, 0x7e
0000000140caa561  c7c5e1f400e0         mov      ebp, 0xe000f4e1
0000000140caa567  f6bdcfee488b         idiv     byte ptr [rbp - 0x74b71131]
0000000140caa56d  442460               and      al, 0x60
0000000140caa570  f7df                 neg      edi
0000000140caa572  488bc8               mov      rcx, rax
0000000140caa575  48c1e815             shr      rax, 0x15
0000000140caa579  48c1e12b             shl      rcx, 0x2b
0000000140caa57d  480bc8               or       rcx, rax
0000000140caa580  4863c7               movsxd   rax, edi
0000000140caa583  4823c8               and      rcx, rax
0000000140caa586  7405                 je       0x140caa58d
0000000140caa588  e873743601           call     0x142011a00
0000000140caa58d  4883c438             add      rsp, 0x38
0000000140caa591  5f                   pop      rdi
0000000140caa592  5b                   pop      rbx
0000000140caa593  c3                   ret      
