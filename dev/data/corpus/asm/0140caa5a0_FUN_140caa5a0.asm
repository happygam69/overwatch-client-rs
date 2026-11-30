; 0x140caa5a0..0x140caa881 linear .pdata disassembly
0000000140caa5a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140caa5a5  55                   push     rbp
0000000140caa5a6  56                   push     rsi
0000000140caa5a7  57                   push     rdi
0000000140caa5a8  4883ec40             sub      rsp, 0x40
0000000140caa5ac  8b02                 mov      eax, dword ptr [rdx]
0000000140caa5ae  488bfa               mov      rdi, rdx
0000000140caa5b1  3b0531db4d03         cmp      eax, dword ptr [rip + 0x34ddb31]
0000000140caa5b7  488be9               mov      rbp, rcx
0000000140caa5ba  0f84b2020000         je       0x140caa872
0000000140caa5c0  25ffffff1f           and      eax, 0x1fffffff
0000000140caa5c5  3dffffff1f           cmp      eax, 0x1fffffff
0000000140caa5ca  0f84a2020000         je       0x140caa872
0000000140caa5d0  e8ab018aff           call     0x14054a780
0000000140caa5d5  8b08                 mov      ecx, dword ptr [rax]
0000000140caa5d7  390f                 cmp      dword ptr [rdi], ecx
0000000140caa5d9  0f8484020000         je       0x140caa863
0000000140caa5df  488b5d08             mov      rbx, qword ptr [rbp + 8]
0000000140caa5e3  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140caa5e8  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140caa5f2  48be09439125fcebe8b9 movabs   rsi, 0xb9e8ebfc25914309
0000000140caa5fc  4803d8               add      rbx, rax
0000000140caa5ff  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140caa609  48c1cb22             ror      rbx, 0x22
0000000140caa60d  4833d8               xor      rbx, rax
0000000140caa610  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140caa61a  48c1cb2b             ror      rbx, 0x2b
0000000140caa61e  4c8d460c             lea      r8, [rsi + 0xc]
0000000140caa622  488b5b28             mov      rbx, qword ptr [rbx + 0x28]
0000000140caa626  482bd8               sub      rbx, rax
0000000140caa629  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140caa633  4833d8               xor      rbx, rax
0000000140caa636  4c03c3               add      r8, rbx
0000000140caa639  0fb6543308           movzx    edx, byte ptr [rbx + rsi + 8]
0000000140caa63e  e84dcf8bff           call     0x140567590
0000000140caa643  488b4c3318           mov      rcx, qword ptr [rbx + rsi + 0x18]
0000000140caa648  48b872c09b0b3501cc73 movabs   rax, 0x73cc01350b9bc072
0000000140caa652  448b0f               mov      r9d, dword ptr [rdi]
0000000140caa655  4833c8               xor      rcx, rax
0000000140caa658  48b8d35b4c36bd4d4e70 movabs   rax, 0x704e4dbd364c5bd3
0000000140caa662  48ba0c6c111d537a3118 movabs   rdx, 0x18317a531d116c0c
0000000140caa66c  4803c8               add      rcx, rax
0000000140caa66f  4533c0               xor      r8d, r8d
0000000140caa672  418bc1               mov      eax, r9d
0000000140caa675  48c1c926             ror      rcx, 0x26
0000000140caa679  25ff0f0000           and      eax, 0xfff
0000000140caa67e  48c1e004             shl      rax, 4
0000000140caa682  4803c2               add      rax, rdx
0000000140caa685  8b540808             mov      edx, dword ptr [rax + rcx + 8]
0000000140caa689  85d2                 test     edx, edx
0000000140caa68b  7425                 je       0x140caa6b2
0000000140caa68d  488b0408             mov      rax, qword ptr [rax + rcx]
0000000140caa691  ffca                 dec      edx
0000000140caa693  48c1e204             shl      rdx, 4
0000000140caa697  4803d0               add      rdx, rax
0000000140caa69a  483bc2               cmp      rax, rdx
0000000140caa69d  7713                 ja       0x140caa6b2
0000000140caa69f  90                   nop      
0000000140caa6a0  443908               cmp      dword ptr [rax], r9d
0000000140caa6a3  0f84b1010000         je       0x140caa85a
0000000140caa6a9  4883c010             add      rax, 0x10
0000000140caa6ad  483bc2               cmp      rax, rdx
0000000140caa6b0  76ee                 jbe      0x140caa6a0
0000000140caa6b2  498bd8               mov      rbx, r8
0000000140caa6b5  4438442428           cmp      byte ptr [rsp + 0x28], r8b
0000000140caa6ba  7419                 je       0x140caa6d5
0000000140caa6bc  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000140caa6c1  8b01                 mov      eax, dword ptr [rcx]
0000000140caa6c3  90                   nop      
0000000140caa6c4  0500f0ffff           add      eax, 0xfffff000
0000000140caa6c9  a900f0ffff           test     eax, 0xfffff000
0000000140caa6ce  440f45c0             cmovne   r8d, eax
0000000140caa6d2  448701               xchg     dword ptr [rcx], r8d
0000000140caa6d5  4885db               test     rbx, rbx
0000000140caa6d8  0f8485010000         je       0x140caa863
0000000140caa6de  4c8d4c2468           lea      r9, [rsp + 0x68]
0000000140caa6e3  4c8d442470           lea      r8, [rsp + 0x70]
0000000140caa6e8  488d542428           lea      rdx, [rsp + 0x28]
0000000140caa6ed  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140caa6f2  e8890cfdff           call     0x140c7b380
0000000140caa6f7  448b442468           mov      r8d, dword ptr [rsp + 0x68]
0000000140caa6fc  8b4c2470             mov      ecx, dword ptr [rsp + 0x70]
0000000140caa700  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140caa708  488bf2               mov      rsi, rdx
0000000140caa70b  4823542428           and      rdx, qword ptr [rsp + 0x28]
0000000140caa710  4823742420           and      rsi, qword ptr [rsp + 0x20]
0000000140caa715  488bc2               mov      rax, rdx
0000000140caa718  48d1e8               shr      rax, 1
0000000140caa71b  48d3ee               shr      rsi, cl
0000000140caa71e  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140caa728  4823c1               and      rax, rcx
0000000140caa72b  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140caa735  482bd0               sub      rdx, rax
0000000140caa738  488bc2               mov      rax, rdx
0000000140caa73b  4823d1               and      rdx, rcx
0000000140caa73e  48c1e802             shr      rax, 2
0000000140caa742  4823c1               and      rax, rcx
0000000140caa745  4803c2               add      rax, rdx
0000000140caa748  488bc8               mov      rcx, rax
0000000140caa74b  48c1e904             shr      rcx, 4
0000000140caa74f  4803c8               add      rcx, rax
0000000140caa752  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140caa75c  4823c8               and      rcx, rax
0000000140caa75f  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140caa769  480fafc8             imul     rcx, rax
0000000140caa76d  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140caa776  48c1e938             shr      rcx, 0x38
0000000140caa77a  4803c8               add      rcx, rax
0000000140caa77d  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140caa784  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140caa788  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140caa792  48c1ca38             ror      rdx, 0x38
0000000140caa796  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140caa79b  4803d0               add      rdx, rax
0000000140caa79e  488b05f3edec02       mov      rax, qword ptr [rip + 0x2ecedf3]
0000000140caa7a5  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140caa7ac  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140caa7b6  4833d0               xor      rdx, rax
0000000140caa7b9  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140caa7c3  482bd0               sub      rdx, rax
0000000140caa7c6  0fb60526d9b902       movzx    eax, byte ptr [rip + 0x2b9d926]
0000000140caa7cd  4833d0               xor      rdx, rax
0000000140caa7d0  4889542478           mov      qword ptr [rsp + 0x78], rdx
0000000140caa7d5  e8668c89ff           call     0x140543440
0000000140caa7da  660f1f440000         nop      word ptr [rax + rax]
0000000140caa7e0  80c800               or       al, 0
0000000140caa7e3  7130                 jno      0x140caa815
0000000140caa7e5  55                   push     rbp
0000000140caa7e6  83c039               add      eax, 0x39
0000000140caa7e9  0f8ddce40000         jge      0x140cb8ccb
0000000140caa7ef  c6c651               mov      dh, 0x51
0000000140caa7f2  80c32a               add      bl, 0x2a
0000000140caa7f5  e81d0a0100           call     0x140cbb217
0000000140caa7fa  83c201               add      edx, 1
0000000140caa7fd  83c092               add      eax, -0x6e
0000000140caa800  80c670               add      dh, 0x70
0000000140caa803  7bbf                 jnp      0x140caa7c4
0000000140caa805  57                   push     rdi
0000000140caa806  81c72bc16e98         add      edi, 0x986ec12b
0000000140caa80c  e8eb0c0000           call     0x140cab4fc
0000000140caa811  c7c1deab71f6         mov      ecx, 0xf671abde
0000000140caa817  f6a46d6f488b44       mul      byte ptr [rbp + rbp*2 + 0x448b486f]
0000000140caa81e  2478                 and      al, 0x78
0000000140caa820  f7de                 neg      esi
0000000140caa822  488bc8               mov      rcx, rax
0000000140caa825  48c1e815             shr      rax, 0x15
0000000140caa829  48c1e12b             shl      rcx, 0x2b
0000000140caa82d  480bc8               or       rcx, rax
0000000140caa830  4863c6               movsxd   rax, esi
0000000140caa833  4823c8               and      rcx, rax
0000000140caa836  743a                 je       0x140caa872
0000000140caa838  488d9170040000       lea      rdx, [rcx + 0x470]
0000000140caa83f  8b02                 mov      eax, dword ptr [rdx]
0000000140caa841  3907                 cmp      dword ptr [rdi], eax
0000000140caa843  741e                 je       0x140caa863
0000000140caa845  488bcd               mov      rcx, rbp
0000000140caa848  e853fdffff           call     0x140caa5a0
0000000140caa84d  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140caa852  4883c440             add      rsp, 0x40
0000000140caa856  5f                   pop      rdi
0000000140caa857  5e                   pop      rsi
0000000140caa858  5d                   pop      rbp
0000000140caa859  c3                   ret      
0000000140caa85a  488b5808             mov      rbx, qword ptr [rax + 8]
0000000140caa85e  e952feffff           jmp      0x140caa6b5
0000000140caa863  32c0                 xor      al, al
0000000140caa865  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140caa86a  4883c440             add      rsp, 0x40
0000000140caa86e  5f                   pop      rdi
0000000140caa86f  5e                   pop      rsi
0000000140caa870  5d                   pop      rbp
0000000140caa871  c3                   ret      
0000000140caa872  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140caa877  b001                 mov      al, 1
0000000140caa879  4883c440             add      rsp, 0x40
0000000140caa87d  5f                   pop      rdi
0000000140caa87e  5e                   pop      rsi
0000000140caa87f  5d                   pop      rbp
0000000140caa880  c3                   ret      
