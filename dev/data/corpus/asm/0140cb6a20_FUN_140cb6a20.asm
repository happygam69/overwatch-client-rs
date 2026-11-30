; 0x140cb6a20..0x140cb6f89 linear .pdata disassembly
0000000140cb6a20  4c8bdc               mov      r11, rsp
0000000140cb6a23  55                   push     rbp
0000000140cb6a24  53                   push     rbx
0000000140cb6a25  56                   push     rsi
0000000140cb6a26  57                   push     rdi
0000000140cb6a27  4156                 push     r14
0000000140cb6a29  498d6ba1             lea      rbp, [r11 - 0x5f]
0000000140cb6a2d  4881ecd0000000       sub      rsp, 0xd0
0000000140cb6a34  410f2973c8           movaps   xmmword ptr [r11 - 0x38], xmm6
0000000140cb6a39  488b0500f5e002       mov      rax, qword ptr [rip + 0x2e0f500]
0000000140cb6a40  4833c4               xor      rax, rsp
0000000140cb6a43  488945f7             mov      qword ptr [rbp - 9], rax
0000000140cb6a47  8bb9d0100000         mov      edi, dword ptr [rcx + 0x10d0]
0000000140cb6a4d  0fb6f2               movzx    esi, dl
0000000140cb6a50  410f297bb8           movaps   xmmword ptr [r11 - 0x48], xmm7
0000000140cb6a55  0fbae701             bt       edi, 1
0000000140cb6a59  41b001               mov      r8b, 1
0000000140cb6a5c  450f2943a8           movaps   xmmword ptr [r11 - 0x58], xmm8
0000000140cb6a61  0f92c3               setb     bl
0000000140cb6a64  4c8bf1               mov      r14, rcx
0000000140cb6a67  0fb6d3               movzx    edx, bl
0000000140cb6a6a  e85107ffff           call     0x140ca71c0
0000000140cb6a6f  f3440f1005a8292d02   movss    xmm8, dword ptr [rip + 0x22d29a8]
0000000140cb6a78  0f57c9               xorps    xmm1, xmm1
0000000140cb6a7b  f30f10c8             movss    xmm1, xmm0
0000000140cb6a7f  41b001               mov      r8b, 1
0000000140cb6a82  0fb6d3               movzx    edx, bl
0000000140cb6a85  f3440f5fc1           maxss    xmm8, xmm1
0000000140cb6a8a  498bce               mov      rcx, r14
0000000140cb6a8d  e85e06ffff           call     0x140ca70f0
0000000140cb6a92  498b8ed81a0000       mov      rcx, qword ptr [r14 + 0x1ad8]
0000000140cb6a99  488d55c7             lea      rdx, [rbp - 0x39]
0000000140cb6a9d  410f28c8             movaps   xmm1, xmm8
0000000140cb6aa1  c745a700000000       mov      dword ptr [rbp - 0x59], 0
0000000140cb6aa8  f30f590da43a2d02     mulss    xmm1, dword ptr [rip + 0x22d3aa4]
0000000140cb6ab0  0f57d2               xorps    xmm2, xmm2
0000000140cb6ab3  48c745af00000000     mov      qword ptr [rbp - 0x51], 0
0000000140cb6abb  f30f10d0             movss    xmm2, xmm0
0000000140cb6abf  f3440f1145e7         movss    dword ptr [rbp - 0x19], xmm8
0000000140cb6ac5  f3440f1145cb         movss    dword ptr [rbp - 0x35], xmm8
0000000140cb6acb  0f28f9               movaps   xmm7, xmm1
0000000140cb6ace  c745ebffffffff       mov      dword ptr [rbp - 0x15], 0xffffffff
0000000140cb6ad5  0f284da7             movaps   xmm1, xmmword ptr [rbp - 0x59]
0000000140cb6ad9  f30f5ffa             maxss    xmm7, xmm2
0000000140cb6add  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140cb6ae1  c745c700000000       mov      dword ptr [rbp - 0x39], 0
0000000140cb6ae8  48c745cf00000000     mov      qword ptr [rbp - 0x31], 0
0000000140cb6af0  0f28c7               movaps   xmm0, xmm7
0000000140cb6af3  f3410f58c0           addss    xmm0, xmm8
0000000140cb6af8  f30f10c8             movss    xmm1, xmm0
0000000140cb6afc  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140cb6b00  0f294da7             movaps   xmmword ptr [rbp - 0x59], xmm1
0000000140cb6b04  0f294dd7             movaps   xmmword ptr [rbp - 0x29], xmm1
0000000140cb6b08  e853660002           call     0x142cbd160
0000000140cb6b0d  498b06               mov      rax, qword ptr [r14]
0000000140cb6b10  498bce               mov      rcx, r14
0000000140cb6b13  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cb6b19  b9a8050000           mov      ecx, 0x5a8
0000000140cb6b1e  0fbae701             bt       edi, 1
0000000140cb6b22  b8b4050000           mov      eax, 0x5b4
0000000140cb6b27  410f28c8             movaps   xmm1, xmm8
0000000140cb6b2b  0f43c1               cmovae   eax, ecx
0000000140cb6b2e  498bce               mov      rcx, r14
0000000140cb6b31  f3420f103430         movss    xmm6, dword ptr [rax + r14]
0000000140cb6b37  f30f58fe             addss    xmm7, xmm6
0000000140cb6b3b  0f28d7               movaps   xmm2, xmm7
0000000140cb6b3e  e86de3feff           call     0x140ca4eb0
0000000140cb6b43  f30f593dada42c02     mulss    xmm7, dword ptr [rip + 0x22ca4ad]
0000000140cb6b4b  f3410f58f8           addss    xmm7, xmm8
0000000140cb6b50  440f288424a0000000   movaps   xmm8, xmmword ptr [rsp + 0xa0]
0000000140cb6b59  f30f5cfe             subss    xmm7, xmm6
0000000140cb6b5d  f3410f11be701a0000   movss    dword ptr [r14 + 0x1a70], xmm7
0000000140cb6b66  0f28bc24b0000000     movaps   xmm7, xmmword ptr [rsp + 0xb0]
0000000140cb6b6e  4084f6               test     sil, sil
0000000140cb6b71  0f84f0030000         je       0x140cb6f67
0000000140cb6b77  498b5e08             mov      rbx, qword ptr [r14 + 8]
0000000140cb6b7b  4c8d4d87             lea      r9, [rbp - 0x79]
0000000140cb6b7f  4c89a42408010000     mov      qword ptr [rsp + 0x108], r12
0000000140cb6b87  4c8d458b             lea      r8, [rbp - 0x75]
0000000140cb6b8b  48be28a398471a42e201 movabs   rsi, 0x1e2421a4798a328
0000000140cb6b95  4c89ac2410010000     mov      qword ptr [rsp + 0x110], r13
0000000140cb6b9d  4803de               add      rbx, rsi
0000000140cb6ba0  4c89bc2418010000     mov      qword ptr [rsp + 0x118], r15
0000000140cb6ba8  48c1cb22             ror      rbx, 0x22
0000000140cb6bac  488d55a7             lea      rdx, [rbp - 0x59]
0000000140cb6bb0  49bf0d1708b33c9e37e1 movabs   r15, 0xe1379e3cb308170d
0000000140cb6bba  488d4db7             lea      rcx, [rbp - 0x49]
0000000140cb6bbe  4933df               xor      rbx, r15
0000000140cb6bc1  48c1cb2b             ror      rbx, 0x2b
0000000140cb6bc5  e8c61d3601           call     0x142018990
0000000140cb6bca  448b4587             mov      r8d, dword ptr [rbp - 0x79]
0000000140cb6bce  49bc3333333333333333 movabs   r12, 0x3333333333333333
0000000140cb6bd8  8b4d8b               mov      ecx, dword ptr [rbp - 0x75]
0000000140cb6bdb  49bd5555555555555555 movabs   r13, 0x5555555555555555
0000000140cb6be5  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb6bed  488bfa               mov      rdi, rdx
0000000140cb6bf0  482355a7             and      rdx, qword ptr [rbp - 0x59]
0000000140cb6bf4  48237db7             and      rdi, qword ptr [rbp - 0x49]
0000000140cb6bf8  488bc2               mov      rax, rdx
0000000140cb6bfb  48d1e8               shr      rax, 1
0000000140cb6bfe  4923c5               and      rax, r13
0000000140cb6c01  48d3ef               shr      rdi, cl
0000000140cb6c04  482bd0               sub      rdx, rax
0000000140cb6c07  488bc2               mov      rax, rdx
0000000140cb6c0a  4923d4               and      rdx, r12
0000000140cb6c0d  48c1e802             shr      rax, 2
0000000140cb6c11  4923c4               and      rax, r12
0000000140cb6c14  4803c2               add      rax, rdx
0000000140cb6c17  488bc8               mov      rcx, rax
0000000140cb6c1a  48c1e904             shr      rcx, 4
0000000140cb6c1e  4803c8               add      rcx, rax
0000000140cb6c21  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb6c2b  4823c8               and      rcx, rax
0000000140cb6c2e  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb6c38  480fafc8             imul     rcx, rax
0000000140cb6c3c  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb6c45  48c1e938             shr      rcx, 0x38
0000000140cb6c49  4803c8               add      rcx, rax
0000000140cb6c4c  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb6c53  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb6c57  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb6c61  48c1ca38             ror      rdx, 0x38
0000000140cb6c65  488d4d97             lea      rcx, [rbp - 0x69]
0000000140cb6c69  4803d0               add      rdx, rax
0000000140cb6c6c  488b052529ec02       mov      rax, qword ptr [rip + 0x2ec2925]
0000000140cb6c73  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb6c7a  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb6c84  4833d0               xor      rdx, rax
0000000140cb6c87  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb6c91  482bd0               sub      rdx, rax
0000000140cb6c94  0fb6055814b902       movzx    eax, byte ptr [rip + 0x2b91458]
0000000140cb6c9b  4833d0               xor      rdx, rax
0000000140cb6c9e  48895597             mov      qword ptr [rbp - 0x69], rdx
0000000140cb6ca2  e899c788ff           call     0x140543440
0000000140cb6ca7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cb6cb0  7c2d                 jl       0x140cb6cdf
0000000140cb6cb2  7d31                 jge      0x140cb6ce5
0000000140cb6cb4  83c5e4               add      ebp, -0x1c
0000000140cb6cb7  81e86549dc1b         sub      eax, 0x1bdc4965
0000000140cb6cbd  83c1b1               add      ecx, -0x4f
0000000140cb6cc0  5f                   pop      rdi
0000000140cb6cc1  713f                 jno      0x140cb6d02
0000000140cb6cc3  f6dd                 neg      ch
0000000140cb6cc5  80c37c               add      bl, 0x7c
0000000140cb6cc8  c6c6ca               mov      dh, 0xca
0000000140cb6ccb  5a                   pop      rdx
0000000140cb6ccc  58                   pop      rax
0000000140cb6ccd  c6c1d7               mov      cl, 0xd7
0000000140cb6cd0  55                   push     rbp
0000000140cb6cd1  0f807c160100         jo       0x140cc8353
0000000140cb6cd7  0f807d100100         jo       0x140cc7d5a
0000000140cb6cdd  81c77cf28aed         add      edi, 0xed8af27c
0000000140cb6ce3  0f887df20000         js       0x140cc5f66
0000000140cb6ce9  23b0488b4597         and      esi, dword ptr [rax - 0x68ba74b8]
0000000140cb6cef  f7df                 neg      edi
0000000140cb6cf1  488bc8               mov      rcx, rax
0000000140cb6cf4  48c1e815             shr      rax, 0x15
0000000140cb6cf8  48c1e12b             shl      rcx, 0x2b
0000000140cb6cfc  480bc8               or       rcx, rax
0000000140cb6cff  4863c7               movsxd   rax, edi
0000000140cb6d02  4823c8               and      rcx, rax
0000000140cb6d05  742a                 je       0x140cb6d31
0000000140cb6d07  488b9928010000       mov      rbx, qword ptr [rcx + 0x128]
0000000140cb6d0e  4885db               test     rbx, rbx
0000000140cb6d11  741e                 je       0x140cb6d31
0000000140cb6d13  488bcb               mov      rcx, rbx
0000000140cb6d16  e8e5013d01           call     0x142086f00
0000000140cb6d1b  83f802               cmp      eax, 2
0000000140cb6d1e  7511                 jne      0x140cb6d31
0000000140cb6d20  488bcb               mov      rcx, rbx
0000000140cb6d23  e858013d01           call     0x142086e80
0000000140cb6d28  83f802               cmp      eax, 2
0000000140cb6d2b  0f851e020000         jne      0x140cb6f4f
0000000140cb6d31  498b5e08             mov      rbx, qword ptr [r14 + 8]
0000000140cb6d35  4c8d4d8b             lea      r9, [rbp - 0x75]
0000000140cb6d39  4803de               add      rbx, rsi
0000000140cb6d3c  4c8d4587             lea      r8, [rbp - 0x79]
0000000140cb6d40  48c1cb22             ror      rbx, 0x22
0000000140cb6d44  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cb6d48  4933df               xor      rbx, r15
0000000140cb6d4b  488d4da7             lea      rcx, [rbp - 0x59]
0000000140cb6d4f  48c1cb2b             ror      rbx, 0x2b
0000000140cb6d53  e828b23401           call     0x142001f80
0000000140cb6d58  448b458b             mov      r8d, dword ptr [rbp - 0x75]
0000000140cb6d5c  8b4d87               mov      ecx, dword ptr [rbp - 0x79]
0000000140cb6d5f  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb6d67  488bfa               mov      rdi, rdx
0000000140cb6d6a  482355b7             and      rdx, qword ptr [rbp - 0x49]
0000000140cb6d6e  48237da7             and      rdi, qword ptr [rbp - 0x59]
0000000140cb6d72  488bc2               mov      rax, rdx
0000000140cb6d75  48d1e8               shr      rax, 1
0000000140cb6d78  4923c5               and      rax, r13
0000000140cb6d7b  48d3ef               shr      rdi, cl
0000000140cb6d7e  482bd0               sub      rdx, rax
0000000140cb6d81  488bc2               mov      rax, rdx
0000000140cb6d84  4923d4               and      rdx, r12
0000000140cb6d87  48c1e802             shr      rax, 2
0000000140cb6d8b  4923c4               and      rax, r12
0000000140cb6d8e  4803c2               add      rax, rdx
0000000140cb6d91  488bc8               mov      rcx, rax
0000000140cb6d94  48c1e904             shr      rcx, 4
0000000140cb6d98  4803c8               add      rcx, rax
0000000140cb6d9b  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb6da5  4823c8               and      rcx, rax
0000000140cb6da8  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb6db2  480fafc8             imul     rcx, rax
0000000140cb6db6  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb6dbf  48c1e938             shr      rcx, 0x38
0000000140cb6dc3  4803c8               add      rcx, rax
0000000140cb6dc6  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb6dcd  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb6dd1  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb6ddb  48c1ca38             ror      rdx, 0x38
0000000140cb6ddf  488d4d97             lea      rcx, [rbp - 0x69]
0000000140cb6de3  4803d0               add      rdx, rax
0000000140cb6de6  488b05ab27ec02       mov      rax, qword ptr [rip + 0x2ec27ab]
0000000140cb6ded  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb6df4  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb6dfe  4833d0               xor      rdx, rax
0000000140cb6e01  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb6e0b  482bd0               sub      rdx, rax
0000000140cb6e0e  0fb605de12b902       movzx    eax, byte ptr [rip + 0x2b912de]
0000000140cb6e15  4833d0               xor      rdx, rax
0000000140cb6e18  48895597             mov      qword ptr [rbp - 0x69], rdx
0000000140cb6e1c  e81fc688ff           call     0x140543440
0000000140cb6e21  761d                 jbe      0x140cb6e40
0000000140cb6e23  86c9                 xchg     cl, cl
0000000140cb6e25  8adb                 mov      bl, bl
0000000140cb6e27  771c                 ja       0x140cb6e45
0000000140cb6e29  90                   nop      
0000000140cb6e2a  90                   nop      
0000000140cb6e2b  6690                 nop      
0000000140cb6e2d  83c70b               add      edi, 0xb
0000000140cb6e30  f6db                 neg      bl
0000000140cb6e32  80ef66               sub      bh, 0x66
0000000140cb6e35  83c783               add      edi, -0x7d
0000000140cb6e38  f6df                 neg      bh
0000000140cb6e3a  80ee55               sub      dh, 0x55
0000000140cb6e3d  81c1b4761aa2         add      ecx, 0xa21a76b4
0000000140cb6e43  81e88af6eb07         sub      eax, 0x7ebf68a
0000000140cb6e49  80eaea               sub      dl, 0xea
0000000140cb6e4c  0f31                 rdtsc    
0000000140cb6e4e  0f87770a0100         ja       0x140cc78cb
0000000140cb6e54  4ec1b13c88c7ab44     sal      qword ptr [rcx - 0x543877c4], 0x44
0000000140cb6e5c  488b4597             mov      rax, qword ptr [rbp - 0x69]
0000000140cb6e60  f7df                 neg      edi
0000000140cb6e62  488bd8               mov      rbx, rax
0000000140cb6e65  48c1e815             shr      rax, 0x15
0000000140cb6e69  48c1e32b             shl      rbx, 0x2b
0000000140cb6e6d  480bd8               or       rbx, rax
0000000140cb6e70  4863c7               movsxd   rax, edi
0000000140cb6e73  4823d8               and      rbx, rax
0000000140cb6e76  488b8b98020000       mov      rcx, qword ptr [rbx + 0x298]
0000000140cb6e7d  4885c9               test     rcx, rcx
0000000140cb6e80  7429                 je       0x140cb6eab
0000000140cb6e82  48b80000008001000000 movabs   rax, 0x180000000
0000000140cb6e8c  48858330020000       test     qword ptr [rbx + 0x230], rax
0000000140cb6e93  7516                 jne      0x140cb6eab
0000000140cb6e95  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb6e99  e802c090ff           call     0x1405c2ea0
0000000140cb6e9e  0f10b3e0000000       movups   xmm6, xmmword ptr [rbx + 0xe0]
0000000140cb6ea5  0f597597             mulps    xmm6, xmmword ptr [rbp - 0x69]
0000000140cb6ea9  eb07                 jmp      0x140cb6eb2
0000000140cb6eab  0f10b3e0000000       movups   xmm6, xmmword ptr [rbx + 0xe0]
0000000140cb6eb2  f3410f1086ec100000   movss    xmm0, dword ptr [r14 + 0x10ec]
0000000140cb6ebb  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb6ebf  488bcb               mov      rcx, rbx
0000000140cb6ec2  f30f114597           movss    dword ptr [rbp - 0x69], xmm0
0000000140cb6ec7  f30f11459b           movss    dword ptr [rbp - 0x65], xmm0
0000000140cb6ecc  f30f11459f           movss    dword ptr [rbp - 0x61], xmm0
0000000140cb6ed1  c745a300000000       mov      dword ptr [rbp - 0x5d], 0
0000000140cb6ed8  e863ab3401           call     0x142001a40
0000000140cb6edd  f3410f5cb6ec100000   subss    xmm6, dword ptr [r14 + 0x10ec]
0000000140cb6ee6  0f5435033c2c02       andps    xmm6, xmmword ptr [rip + 0x22c3c03]
0000000140cb6eed  0f2f358ca82c02       comiss   xmm6, dword ptr [rip + 0x22ca88c]
0000000140cb6ef4  7659                 jbe      0x140cb6f4f
0000000140cb6ef6  498b4e08             mov      rcx, qword ptr [r14 + 8]
0000000140cb6efa  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cb6f04  4803ce               add      rcx, rsi
0000000140cb6f07  48c1c922             ror      rcx, 0x22
0000000140cb6f0b  4933cf               xor      rcx, r15
0000000140cb6f0e  48c1c92b             ror      rcx, 0x2b
0000000140cb6f12  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000140cb6f16  482bc8               sub      rcx, rax
0000000140cb6f19  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cb6f23  4833c8               xor      rcx, rax
0000000140cb6f26  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cb6f30  482bc8               sub      rcx, rax
0000000140cb6f33  e8781ff7ff           call     0x140c28eb0
0000000140cb6f38  4885c0               test     rax, rax
0000000140cb6f3b  7412                 je       0x140cb6f4f
0000000140cb6f3d  488b08               mov      rcx, qword ptr [rax]
0000000140cb6f40  ba5d000000           mov      edx, 0x5d
0000000140cb6f45  4c8b4118             mov      r8, qword ptr [rcx + 0x18]
0000000140cb6f49  488bc8               mov      rcx, rax
0000000140cb6f4c  41ffd0               call     r8
0000000140cb6f4f  4c8bac2410010000     mov      r13, qword ptr [rsp + 0x110]
0000000140cb6f57  4c8ba42408010000     mov      r12, qword ptr [rsp + 0x108]
0000000140cb6f5f  4c8bbc2418010000     mov      r15, qword ptr [rsp + 0x118]
0000000140cb6f67  488b4df7             mov      rcx, qword ptr [rbp - 9]
0000000140cb6f6b  4833cc               xor      rcx, rsp
0000000140cb6f6e  e8cdcda001           call     0x1426c3d40
0000000140cb6f73  0f28b424c0000000     movaps   xmm6, xmmword ptr [rsp + 0xc0]
0000000140cb6f7b  4881c4d0000000       add      rsp, 0xd0
0000000140cb6f82  415e                 pop      r14
0000000140cb6f84  5f                   pop      rdi
0000000140cb6f85  5e                   pop      rsi
0000000140cb6f86  5b                   pop      rbx
0000000140cb6f87  5d                   pop      rbp
0000000140cb6f88  c3                   ret      
