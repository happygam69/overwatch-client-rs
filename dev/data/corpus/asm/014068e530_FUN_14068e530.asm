; 0x14068e530..0x140690567 linear .pdata disassembly
000000014068e530  4883ec28             sub      rsp, 0x28
000000014068e534  4533c0               xor      r8d, r8d
000000014068e537  ba01000000           mov      edx, 1
000000014068e53c  48b94cb01f5be51cc277 movabs   rcx, 0x77c21ce55b1fb04c
000000014068e546  e845d8eaff           call     0x14053bd90
000000014068e54b  48b935ec861264cb6fe3 movabs   rcx, 0xe36fcb641286ec35
000000014068e555  4833c1               xor      rax, rcx
000000014068e558  4889442430           mov      qword ptr [rsp + 0x30], rax
000000014068e55d  488b442430           mov      rax, qword ptr [rsp + 0x30]
000000014068e562  8d0decb94f03         lea      ecx, [rip + 0x34fb9ec]
000000014068e568  e85f760302           call     0x1426c5bcc
000000014068e56d  833de0b94f03ff       cmp      dword ptr [rip + 0x34fb9e0], -1
000000014068e574  0f8574ffffff         jne      0x14068e4ee
000000014068e57a  488d05ffe2ffff       lea      rax, [rip - 0x1d01]
000000014068e581  892da1811c03         mov      dword ptr [rip + 0x31c81a1], ebp
000000014068e587  48890592811c03       mov      qword ptr [rip + 0x31c8192], rax
000000014068e58e  488d0dbfb94f03       lea      rcx, [rip + 0x34fb9bf]
000000014068e595  488d05a4edffff       lea      rax, [rip - 0x125c]
000000014068e59c  891d8a811c03         mov      dword ptr [rip + 0x31c818a], ebx
000000014068e5a2  48890587811c03       mov      qword ptr [rip + 0x31c8187], rax
000000014068e5a9  488d0550e8ffff       lea      rax, [rip - 0x17b0]
000000014068e5b0  48890589811c03       mov      qword ptr [rip + 0x31c8189], rax
000000014068e5b7  892d7b811c03         mov      dword ptr [rip + 0x31c817b], ebp
000000014068e5bd  893d79811c03         mov      dword ptr [rip + 0x31c8179], edi
000000014068e5c3  892d7f811c03         mov      dword ptr [rip + 0x31c817f], ebp
000000014068e5c9  89357d811c03         mov      dword ptr [rip + 0x31c817d], esi
000000014068e5cf  e88c750302           call     0x1426c5b60
000000014068e5d4  e915ffffff           jmp      0x14068e4ee
000000014068e5d9  cc                   int3     
000000014068e5da  cc                   int3     
000000014068e5db  cc                   int3     
000000014068e5dc  cc                   int3     
000000014068e5dd  cc                   int3     
000000014068e5de  cc                   int3     
000000014068e5df  cc                   int3     
000000014068e5e0  4055                 push     rbp
000000014068e5e2  56                   push     rsi
000000014068e5e3  57                   push     rdi
000000014068e5e4  488d6c24b9           lea      rbp, [rsp - 0x47]
000000014068e5e9  4881eca0000000       sub      rsp, 0xa0
000000014068e5f0  488bca               mov      rcx, rdx
000000014068e5f3  488bf2               mov      rsi, rdx
000000014068e5f6  e865a10f00           call     0x140788760
000000014068e5fb  488bce               mov      rcx, rsi
000000014068e5fe  488bf8               mov      rdi, rax
000000014068e601  e85a9d0f00           call     0x140788360
000000014068e606  4885ff               test     rdi, rdi
000000014068e609  0f846a040000         je       0x14068ea79
000000014068e60f  483bf8               cmp      rdi, rax
000000014068e612  0f8461040000         je       0x14068ea79
000000014068e618  48899c24c0000000     mov      qword ptr [rsp + 0xc0], rbx
000000014068e620  4c8d4d77             lea      r9, [rbp + 0x77]
000000014068e624  4c89a42498000000     mov      qword ptr [rsp + 0x98], r12
000000014068e62c  4c8d457f             lea      r8, [rbp + 0x7f]
000000014068e630  4c89ac2490000000     mov      qword ptr [rsp + 0x90], r13
000000014068e638  488d55e7             lea      rdx, [rbp - 0x19]
000000014068e63c  488d4ddf             lea      rcx, [rbp - 0x21]
000000014068e640  4c89bc2480000000     mov      qword ptr [rsp + 0x80], r15
000000014068e648  e833ed5e00           call     0x140c7d380
000000014068e64d  448b4577             mov      r8d, dword ptr [rbp + 0x77]
000000014068e651  49bf3333333333333333 movabs   r15, 0x3333333333333333
000000014068e65b  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
000000014068e65e  49bc5555555555555555 movabs   r12, 0x5555555555555555
000000014068e668  49bd0f0f0f0f0f0f0f0f movabs   r13, 0xf0f0f0f0f0f0f0f
000000014068e672  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014068e67a  488bda               mov      rbx, rdx
000000014068e67d  482355e7             and      rdx, qword ptr [rbp - 0x19]
000000014068e681  48235ddf             and      rbx, qword ptr [rbp - 0x21]
000000014068e685  488bc2               mov      rax, rdx
000000014068e688  48d1e8               shr      rax, 1
000000014068e68b  4923c4               and      rax, r12
000000014068e68e  48d3eb               shr      rbx, cl
000000014068e691  482bd0               sub      rdx, rax
000000014068e694  488bc2               mov      rax, rdx
000000014068e697  4923d7               and      rdx, r15
000000014068e69a  48c1e802             shr      rax, 2
000000014068e69e  4923c7               and      rax, r15
000000014068e6a1  4803c2               add      rax, rdx
000000014068e6a4  488bc8               mov      rcx, rax
000000014068e6a7  48c1e904             shr      rcx, 4
000000014068e6ab  4803c8               add      rcx, rax
000000014068e6ae  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068e6b8  4923cd               and      rcx, r13
000000014068e6bb  480fafc8             imul     rcx, rax
000000014068e6bf  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014068e6c8  48c1e938             shr      rcx, 0x38
000000014068e6cc  4803c8               add      rcx, rax
000000014068e6cf  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014068e6d6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068e6da  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068e6e4  48c1ca38             ror      rdx, 0x38
000000014068e6e8  488d4dd7             lea      rcx, [rbp - 0x29]
000000014068e6ec  4803d0               add      rdx, rax
000000014068e6ef  488b05a2ce4e03       mov      rax, qword ptr [rip + 0x34ecea2]
000000014068e6f6  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068e6fd  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068e707  4833d0               xor      rdx, rax
000000014068e70a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068e714  482bd0               sub      rdx, rax
000000014068e717  0fb605d5b91b03       movzx    eax, byte ptr [rip + 0x31bb9d5]
000000014068e71e  4833d0               xor      rdx, rax
000000014068e721  488955d7             mov      qword ptr [rbp - 0x29], rdx
000000014068e725  e8166debff           call     0x140545440
000000014068e72a  660f1f440000         nop      word ptr [rax + rax]
000000014068e730  80e7ff               and      bh, 0xff
000000014068e733  710e                 jno      0x14068e743
000000014068e735  0f86accc0000         jbe      0x14069b3e7
000000014068e73b  0f85dd3c0000         jne      0x14069241e
000000014068e741  0f8571240100         jne      0x1406a0bb8
000000014068e747  83c3e0               add      ebx, -0x20
000000014068e74a  7ab5                 jp       0x14068e701
000000014068e74c  58                   pop      rax
000000014068e74d  81c3f37f3072         add      ebx, 0x72307ff3
000000014068e753  f6da                 neg      dl
000000014068e755  56                   push     rsi
000000014068e756  e8ada30100           call     0x1406a8b08
000000014068e75b  688c5e2cc0           push     -0x3fd3a174
000000014068e760  81c0d58e2f9b         add      eax, 0x9b2f8ed5
000000014068e766  80a3947100488b       and      byte ptr [rbx + 0x48007194], 0x8b
000000014068e76d  45d7                 xlatb    
000000014068e76f  f7db                 neg      ebx
000000014068e771  488bc8               mov      rcx, rax
000000014068e774  48c1e815             shr      rax, 0x15
000000014068e778  48c1e12b             shl      rcx, 0x2b
000000014068e77c  480bc8               or       rcx, rax
000000014068e77f  4863c3               movsxd   rax, ebx
000000014068e782  4885c8               test     rax, rcx
000000014068e785  0f84ce020000         je       0x14068ea59
000000014068e78b  4c89b42488000000     mov      qword ptr [rsp + 0x88], r14
000000014068e793  4c8d4d77             lea      r9, [rbp + 0x77]
000000014068e797  4c8d457f             lea      r8, [rbp + 0x7f]
000000014068e79b  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
000000014068e7a0  488d55df             lea      rdx, [rbp - 0x21]
000000014068e7a4  488d4de7             lea      rcx, [rbp - 0x19]
000000014068e7a8  e8d3eb5e00           call     0x140c7d380
000000014068e7ad  448b4577             mov      r8d, dword ptr [rbp + 0x77]
000000014068e7b1  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
000000014068e7b4  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014068e7bc  4c8bf2               mov      r14, rdx
000000014068e7bf  482355df             and      rdx, qword ptr [rbp - 0x21]
000000014068e7c3  4c2375e7             and      r14, qword ptr [rbp - 0x19]
000000014068e7c7  488bc2               mov      rax, rdx
000000014068e7ca  48d1e8               shr      rax, 1
000000014068e7cd  4923c4               and      rax, r12
000000014068e7d0  49d3ee               shr      r14, cl
000000014068e7d3  482bd0               sub      rdx, rax
000000014068e7d6  488bc2               mov      rax, rdx
000000014068e7d9  4923d7               and      rdx, r15
000000014068e7dc  48c1e802             shr      rax, 2
000000014068e7e0  4923c7               and      rax, r15
000000014068e7e3  4803c2               add      rax, rdx
000000014068e7e6  488bc8               mov      rcx, rax
000000014068e7e9  48c1e904             shr      rcx, 4
000000014068e7ed  4803c8               add      rcx, rax
000000014068e7f0  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068e7fa  4923cd               and      rcx, r13
000000014068e7fd  480fafc8             imul     rcx, rax
000000014068e801  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014068e80a  48c1e938             shr      rcx, 0x38
000000014068e80e  4803c8               add      rcx, rax
000000014068e811  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014068e818  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068e81c  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068e826  48c1ca38             ror      rdx, 0x38
000000014068e82a  488d4dd7             lea      rcx, [rbp - 0x29]
000000014068e82e  4803d0               add      rdx, rax
000000014068e831  488b0560cd4e03       mov      rax, qword ptr [rip + 0x34ecd60]
000000014068e838  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068e83f  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068e849  4833d0               xor      rdx, rax
000000014068e84c  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068e856  482bd0               sub      rdx, rax
000000014068e859  0fb60593b81b03       movzx    eax, byte ptr [rip + 0x31bb893]
000000014068e860  4833d0               xor      rdx, rax
000000014068e863  488955d7             mov      qword ptr [rbp - 0x29], rdx
000000014068e867  e8d46bebff           call     0x140545440
000000014068e86c  0f1f4000             nop      dword ptr [rax]
000000014068e870  791e                 jns      0x14068e890
000000014068e872  c0fa00               sar      dl, 0
000000014068e875  7832                 js       0x14068e8a9
000000014068e877  c7c74eb417fc         mov      edi, 0xfc17b44e
000000014068e87d  731c                 jae      0x14068e89b
000000014068e87f  c6c157               mov      cl, 0x57
000000014068e882  0f8d9d420100         jge      0x1406a2b25
000000014068e888  6aa3                 push     -0x5d
000000014068e88a  688ac9781c           push     0x1c78c98a
000000014068e88f  e8eb0b0000           call     0x14068f47f
000000014068e894  80eff9               sub      bh, 0xf9
000000014068e897  80e93f               sub      cl, 0x3f
000000014068e89a  81c0e4790caa         add      eax, 0xaa0c79e4
000000014068e8a0  50                   push     rax
000000014068e8a1  c6c3f2               mov      bl, 0xf2
000000014068e8a4  52                   push     rdx
000000014068e8a5  4f83a51a78e0488b     and      qword ptr [r13 + 0x48e0781a], 0xffffffffffffff8b
000000014068e8ad  45d7                 xlatb    
000000014068e8af  488d55f7             lea      rdx, [rbp - 9]
000000014068e8b3  488bd8               mov      rbx, rax
000000014068e8b6  41f7de               neg      r14d
000000014068e8b9  48c1e815             shr      rax, 0x15
000000014068e8bd  48c1e32b             shl      rbx, 0x2b
000000014068e8c1  480bd8               or       rbx, rax
000000014068e8c4  4963c6               movsxd   rax, r14d
000000014068e8c7  4823d8               and      rbx, rax
000000014068e8ca  488d4b20             lea      rcx, [rbx + 0x20]
000000014068e8ce  e8add86000           call     0x140c9c180
000000014068e8d3  488d4b20             lea      rcx, [rbx + 0x20]
000000014068e8d7  4c8db6f00d0000       lea      r14, [rsi + 0xdf0]
000000014068e8de  e88d166100           call     0x140c9ff70
000000014068e8e3  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014068e8e7  4c8d4d77             lea      r9, [rbp + 0x77]
000000014068e8eb  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068e8f5  4c8d457f             lea      r8, [rbp + 0x7f]
000000014068e8f9  4803d8               add      rbx, rax
000000014068e8fc  488d55df             lea      rdx, [rbp - 0x21]
000000014068e900  48c1cb22             ror      rbx, 0x22
000000014068e904  488d4de7             lea      rcx, [rbp - 0x19]
000000014068e908  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068e912  0f28f0               movaps   xmm6, xmm0
000000014068e915  4833d8               xor      rbx, rax
000000014068e918  48c1cb2b             ror      rbx, 0x2b
000000014068e91c  e82fef5c00           call     0x140c5d850
000000014068e921  448b4577             mov      r8d, dword ptr [rbp + 0x77]
000000014068e925  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
000000014068e928  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068e930  488bf2               mov      rsi, rdx
000000014068e933  482355df             and      rdx, qword ptr [rbp - 0x21]
000000014068e937  482375e7             and      rsi, qword ptr [rbp - 0x19]
000000014068e93b  488bc2               mov      rax, rdx
000000014068e93e  48d1e8               shr      rax, 1
000000014068e941  4923c4               and      rax, r12
000000014068e944  48d3ee               shr      rsi, cl
000000014068e947  482bd0               sub      rdx, rax
000000014068e94a  488bc2               mov      rax, rdx
000000014068e94d  4923d7               and      rdx, r15
000000014068e950  48c1e802             shr      rax, 2
000000014068e954  4923c7               and      rax, r15
000000014068e957  4803c2               add      rax, rdx
000000014068e95a  488bc8               mov      rcx, rax
000000014068e95d  48c1e904             shr      rcx, 4
000000014068e961  4803c8               add      rcx, rax
000000014068e964  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068e96e  4923cd               and      rcx, r13
000000014068e971  480fafc8             imul     rcx, rax
000000014068e975  420fb6840330010000   movzx    eax, byte ptr [rbx + r8 + 0x130]
000000014068e97e  48c1e938             shr      rcx, 0x38
000000014068e982  4803c8               add      rcx, rax
000000014068e985  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068e98c  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068e990  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068e99a  48c1ca38             ror      rdx, 0x38
000000014068e99e  488d4dd7             lea      rcx, [rbp - 0x29]
000000014068e9a2  4803d0               add      rdx, rax
000000014068e9a5  488b05eccb4e03       mov      rax, qword ptr [rip + 0x34ecbec]
000000014068e9ac  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068e9b3  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068e9bd  4833d0               xor      rdx, rax
000000014068e9c0  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068e9ca  482bd0               sub      rdx, rax
000000014068e9cd  0fb6051fb71b03       movzx    eax, byte ptr [rip + 0x31bb71f]
000000014068e9d4  4833d0               xor      rdx, rax
000000014068e9d7  488955d7             mov      qword ptr [rbp - 0x29], rdx
000000014068e9db  e8606aebff           call     0x140545440
000000014068e9e0  7214                 jb       0x14068e9f6
000000014068e9e2  8adb                 mov      bl, bl
000000014068e9e4  8ac9                 mov      cl, cl
000000014068e9e6  732a                 jae      0x14068ea12
000000014068e9e8  81c312fff793         add      ebx, 0x93f7ff12
000000014068e9ee  80edd0               sub      ch, 0xd0
000000014068e9f1  80ee90               sub      dh, 0x90
000000014068e9f4  81ee90720ae7         sub      esi, 0xe70a7290
000000014068e9fa  81eb3319561c         sub      ebx, 0x1c561933
000000014068ea00  5a                   pop      rdx
000000014068ea01  81ea9072155a         sub      edx, 0x5a157290
000000014068ea07  e84ef00100           call     0x1406ada5a
000000014068ea0c  f6de                 neg      dh
000000014068ea0e  c7c14c297307         mov      ecx, 0x773294c
000000014068ea14  f6dd                 neg      ch
000000014068ea16  c09ef5dc28488b       rcr      byte ptr [rsi + 0x4828dcf5], 0x8b
000000014068ea1d  45d7                 xlatb    
000000014068ea1f  f7de                 neg      esi
000000014068ea21  4c8bc0               mov      r8, rax
000000014068ea24  0f28de               movaps   xmm3, xmm6
000000014068ea27  48c1e815             shr      rax, 0x15
000000014068ea2b  488bd7               mov      rdx, rdi
000000014068ea2e  49c1e02b             shl      r8, 0x2b
000000014068ea32  498bce               mov      rcx, r14
000000014068ea35  4c0bc0               or       r8, rax
000000014068ea38  4863c6               movsxd   rax, esi
000000014068ea3b  4c23c0               and      r8, rax
000000014068ea3e  488d45f7             lea      rax, [rbp - 9]
000000014068ea42  4889442420           mov      qword ptr [rsp + 0x20], rax
000000014068ea47  e8f4573500           call     0x1409e4240
000000014068ea4c  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
000000014068ea51  4c8bb42488000000     mov      r14, qword ptr [rsp + 0x88]
000000014068ea59  4c8bac2490000000     mov      r13, qword ptr [rsp + 0x90]
000000014068ea61  4c8ba42498000000     mov      r12, qword ptr [rsp + 0x98]
000000014068ea69  488b9c24c0000000     mov      rbx, qword ptr [rsp + 0xc0]
000000014068ea71  4c8bbc2480000000     mov      r15, qword ptr [rsp + 0x80]
000000014068ea79  4881c4a0000000       add      rsp, 0xa0
000000014068ea80  5f                   pop      rdi
000000014068ea81  5e                   pop      rsi
000000014068ea82  5d                   pop      rbp
000000014068ea83  c3                   ret      
000000014068ea84  cc                   int3     
000000014068ea85  cc                   int3     
000000014068ea86  cc                   int3     
000000014068ea87  cc                   int3     
000000014068ea88  cc                   int3     
000000014068ea89  cc                   int3     
000000014068ea8a  cc                   int3     
000000014068ea8b  cc                   int3     
000000014068ea8c  cc                   int3     
000000014068ea8d  cc                   int3     
000000014068ea8e  cc                   int3     
000000014068ea8f  cc                   int3     
000000014068ea90  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014068ea95  56                   push     rsi
000000014068ea96  57                   push     rdi
000000014068ea97  4156                 push     r14
000000014068ea99  4883ec20             sub      rsp, 0x20
000000014068ea9d  488bfa               mov      rdi, rdx
000000014068eaa0  4c8bf1               mov      r14, rcx
000000014068eaa3  8b520c               mov      edx, dword ptr [rdx + 0xc]
000000014068eaa6  8b7708               mov      esi, dword ptr [rdi + 8]
000000014068eaa9  85d2                 test     edx, edx
000000014068eaab  0f8929010000         jns      0x14068ebda
000000014068eab1  448b410c             mov      r8d, dword ptr [rcx + 0xc]
000000014068eab5  4585c0               test     r8d, r8d
000000014068eab8  790a                 jns      0x14068eac4
000000014068eaba  438d0400             lea      eax, [r8 + r8]
000000014068eabe  d1f8                 sar      eax, 1
000000014068eac0  3bf0                 cmp      esi, eax
000000014068eac2  7e30                 jle      0x14068eaf4
000000014068eac4  8d1476               lea      edx, [rsi + rsi*2]
000000014068eac7  41b801000000         mov      r8d, 1
000000014068eacd  c1e204               shl      edx, 4
000000014068ead0  488d0d41523703       lea      rcx, [rip + 0x3375241]
000000014068ead7  e8b4695901           call     0x141c25490
000000014068eadc  4533c9               xor      r9d, r9d
000000014068eadf  4c8bd8               mov      r11, rax
000000014068eae2  4885c0               test     rax, rax
000000014068eae5  440f45ce             cmovne   r9d, esi
000000014068eae9  7405                 je       0x14068eaf0
000000014068eaeb  4533c0               xor      r8d, r8d
000000014068eaee  eb15                 jmp      0x14068eb05
000000014068eaf0  458b460c             mov      r8d, dword ptr [r14 + 0xc]
000000014068eaf4  4d8b1e               mov      r11, qword ptr [r14]
000000014068eaf7  478d0c00             lea      r9d, [r8 + r8]
000000014068eafb  41d1f9               sar      r9d, 1
000000014068eafe  4181e000000080       and      r8d, 0x80000000
000000014068eb05  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068eb09  488b37               mov      rsi, qword ptr [rdi]
000000014068eb0c  4c8d1440             lea      r10, [rax + rax*2]
000000014068eb10  49c1e204             shl      r10, 4
000000014068eb14  4d03d3               add      r10, r11
000000014068eb17  4d3bda               cmp      r11, r10
000000014068eb1a  0f8478000000         je       0x14068eb98
000000014068eb20  4c89642440           mov      qword ptr [rsp + 0x40], r12
000000014068eb25  498d5310             lea      rdx, [r11 + 0x10]
000000014068eb29  4c897c2448           mov      qword ptr [rsp + 0x48], r15
000000014068eb2e  4c8d25cbc18f02       lea      r12, [rip + 0x28fc1cb]
000000014068eb35  4c8d3db4c18f02       lea      r15, [rip + 0x28fc1b4]
000000014068eb3c  0f1f4000             nop      dword ptr [rax]
000000014068eb40  4c897af0             mov      qword ptr [rdx - 0x10], r15
000000014068eb44  488d5230             lea      rdx, [rdx + 0x30]
000000014068eb48  488bce               mov      rcx, rsi
000000014068eb4b  4883c630             add      rsi, 0x30
000000014068eb4f  8b4108               mov      eax, dword ptr [rcx + 8]
000000014068eb52  8942c8               mov      dword ptr [rdx - 0x38], eax
000000014068eb55  488b4110             mov      rax, qword ptr [rcx + 0x10]
000000014068eb59  488942d0             mov      qword ptr [rdx - 0x30], rax
000000014068eb5d  8b4118               mov      eax, dword ptr [rcx + 0x18]
000000014068eb60  8942d8               mov      dword ptr [rdx - 0x28], eax
000000014068eb63  8b411c               mov      eax, dword ptr [rcx + 0x1c]
000000014068eb66  8942dc               mov      dword ptr [rdx - 0x24], eax
000000014068eb69  4c8962c0             mov      qword ptr [rdx - 0x40], r12
000000014068eb6d  8b4120               mov      eax, dword ptr [rcx + 0x20]
000000014068eb70  8942e0               mov      dword ptr [rdx - 0x20], eax
000000014068eb73  8b4124               mov      eax, dword ptr [rcx + 0x24]
000000014068eb76  8942e4               mov      dword ptr [rdx - 0x1c], eax
000000014068eb79  8b4128               mov      eax, dword ptr [rcx + 0x28]
000000014068eb7c  8942e8               mov      dword ptr [rdx - 0x18], eax
000000014068eb7f  8b412c               mov      eax, dword ptr [rcx + 0x2c]
000000014068eb82  8942ec               mov      dword ptr [rdx - 0x14], eax
000000014068eb85  488d42f0             lea      rax, [rdx - 0x10]
000000014068eb89  493bc2               cmp      rax, r10
000000014068eb8c  75b2                 jne      0x14068eb40
000000014068eb8e  4c8b7c2448           mov      r15, qword ptr [rsp + 0x48]
000000014068eb93  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
000000014068eb98  4d891e               mov      qword ptr [r14], r11
000000014068eb9b  410fbaf11f           btr      r9d, 0x1f
000000014068eba0  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068eba3  450bc8               or       r9d, r8d
000000014068eba6  45894e0c             mov      dword ptr [r14 + 0xc], r9d
000000014068ebaa  41894608             mov      dword ptr [r14 + 8], eax
000000014068ebae  488b1f               mov      rbx, qword ptr [rdi]
000000014068ebb1  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068ebb5  488d3440             lea      rsi, [rax + rax*2]
000000014068ebb9  48c1e604             shl      rsi, 4
000000014068ebbd  4803f3               add      rsi, rbx
000000014068ebc0  483bde               cmp      rbx, rsi
000000014068ebc3  745a                 je       0x14068ec1f
000000014068ebc5  488b03               mov      rax, qword ptr [rbx]
000000014068ebc8  33d2                 xor      edx, edx
000000014068ebca  488bcb               mov      rcx, rbx
000000014068ebcd  ff10                 call     qword ptr [rax]
000000014068ebcf  4883c330             add      rbx, 0x30
000000014068ebd3  483bde               cmp      rbx, rsi
000000014068ebd6  75ed                 jne      0x14068ebc5
000000014068ebd8  eb45                 jmp      0x14068ec1f
000000014068ebda  85f6                 test     esi, esi
000000014068ebdc  7f0d                 jg       0x14068ebeb
000000014068ebde  418b460c             mov      eax, dword ptr [r14 + 0xc]
000000014068ebe2  8d0c12               lea      ecx, [rdx + rdx]
000000014068ebe5  03c0                 add      eax, eax
000000014068ebe7  3bc8                 cmp      ecx, eax
000000014068ebe9  7e3b                 jle      0x14068ec26
000000014068ebeb  8bc2                 mov      eax, edx
000000014068ebed  4133460c             xor      eax, dword ptr [r14 + 0xc]
000000014068ebf1  2500000080           and      eax, 0x80000000
000000014068ebf6  33c2                 xor      eax, edx
000000014068ebf8  0fbaf21f             btr      edx, 0x1f
000000014068ebfc  4189460c             mov      dword ptr [r14 + 0xc], eax
000000014068ec00  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068ec03  41894608             mov      dword ptr [r14 + 8], eax
000000014068ec07  488b07               mov      rax, qword ptr [rdi]
000000014068ec0a  498906               mov      qword ptr [r14], rax
000000014068ec0d  4189560c             mov      dword ptr [r14 + 0xc], edx
000000014068ec11  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
000000014068ec18  48c70700000000       mov      qword ptr [rdi], 0
000000014068ec1f  c7470800000000       mov      dword ptr [rdi + 8], 0
000000014068ec26  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
000000014068ec2b  4883c420             add      rsp, 0x20
000000014068ec2f  415e                 pop      r14
000000014068ec31  5f                   pop      rdi
000000014068ec32  5e                   pop      rsi
000000014068ec33  c3                   ret      
000000014068ec34  cc                   int3     
000000014068ec35  cc                   int3     
000000014068ec36  cc                   int3     
000000014068ec37  cc                   int3     
000000014068ec38  cc                   int3     
000000014068ec39  cc                   int3     
000000014068ec3a  cc                   int3     
000000014068ec3b  cc                   int3     
000000014068ec3c  cc                   int3     
000000014068ec3d  cc                   int3     
000000014068ec3e  cc                   int3     
000000014068ec3f  cc                   int3     
000000014068ec40  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014068ec45  56                   push     rsi
000000014068ec46  57                   push     rdi
000000014068ec47  4156                 push     r14
000000014068ec49  4883ec20             sub      rsp, 0x20
000000014068ec4d  488bfa               mov      rdi, rdx
000000014068ec50  4c8bf1               mov      r14, rcx
000000014068ec53  8b520c               mov      edx, dword ptr [rdx + 0xc]
000000014068ec56  8b7708               mov      esi, dword ptr [rdi + 8]
000000014068ec59  85d2                 test     edx, edx
000000014068ec5b  0f8924010000         jns      0x14068ed85
000000014068ec61  448b410c             mov      r8d, dword ptr [rcx + 0xc]
000000014068ec65  4585c0               test     r8d, r8d
000000014068ec68  790a                 jns      0x14068ec74
000000014068ec6a  438d0400             lea      eax, [r8 + r8]
000000014068ec6e  d1f8                 sar      eax, 1
000000014068ec70  3bf0                 cmp      esi, eax
000000014068ec72  7e30                 jle      0x14068eca4
000000014068ec74  8d1476               lea      edx, [rsi + rsi*2]
000000014068ec77  41b801000000         mov      r8d, 1
000000014068ec7d  c1e204               shl      edx, 4
000000014068ec80  488d0d91503703       lea      rcx, [rip + 0x3375091]
000000014068ec87  e804685901           call     0x141c25490
000000014068ec8c  4533c9               xor      r9d, r9d
000000014068ec8f  4c8bd8               mov      r11, rax
000000014068ec92  4885c0               test     rax, rax
000000014068ec95  440f45ce             cmovne   r9d, esi
000000014068ec99  7405                 je       0x14068eca0
000000014068ec9b  4533c0               xor      r8d, r8d
000000014068ec9e  eb15                 jmp      0x14068ecb5
000000014068eca0  458b460c             mov      r8d, dword ptr [r14 + 0xc]
000000014068eca4  4d8b1e               mov      r11, qword ptr [r14]
000000014068eca7  478d0c00             lea      r9d, [r8 + r8]
000000014068ecab  41d1f9               sar      r9d, 1
000000014068ecae  4181e000000080       and      r8d, 0x80000000
000000014068ecb5  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068ecb9  488b37               mov      rsi, qword ptr [rdi]
000000014068ecbc  4c8d1440             lea      r10, [rax + rax*2]
000000014068ecc0  49c1e204             shl      r10, 4
000000014068ecc4  4d03d3               add      r10, r11
000000014068ecc7  4d3bda               cmp      r11, r10
000000014068ecca  7477                 je       0x14068ed43
000000014068eccc  4c89642440           mov      qword ptr [rsp + 0x40], r12
000000014068ecd1  498d5310             lea      rdx, [r11 + 0x10]
000000014068ecd5  4c897c2448           mov      qword ptr [rsp + 0x48], r15
000000014068ecda  4c8d251fc08f02       lea      r12, [rip + 0x28fc01f]
000000014068ece1  4c8d3d08c08f02       lea      r15, [rip + 0x28fc008]
000000014068ece8  0f1f840000000000     nop      dword ptr [rax + rax]
000000014068ecf0  4c897af0             mov      qword ptr [rdx - 0x10], r15
000000014068ecf4  488d5230             lea      rdx, [rdx + 0x30]
000000014068ecf8  488bce               mov      rcx, rsi
000000014068ecfb  4883c630             add      rsi, 0x30
000000014068ecff  8b4108               mov      eax, dword ptr [rcx + 8]
000000014068ed02  8942c8               mov      dword ptr [rdx - 0x38], eax
000000014068ed05  488b4110             mov      rax, qword ptr [rcx + 0x10]
000000014068ed09  488942d0             mov      qword ptr [rdx - 0x30], rax
000000014068ed0d  8b4118               mov      eax, dword ptr [rcx + 0x18]
000000014068ed10  8942d8               mov      dword ptr [rdx - 0x28], eax
000000014068ed13  8b411c               mov      eax, dword ptr [rcx + 0x1c]
000000014068ed16  8942dc               mov      dword ptr [rdx - 0x24], eax
000000014068ed19  4c8962c0             mov      qword ptr [rdx - 0x40], r12
000000014068ed1d  8b4120               mov      eax, dword ptr [rcx + 0x20]
000000014068ed20  8942e0               mov      dword ptr [rdx - 0x20], eax
000000014068ed23  8b4124               mov      eax, dword ptr [rcx + 0x24]
000000014068ed26  8942e4               mov      dword ptr [rdx - 0x1c], eax
000000014068ed29  0fb64128             movzx    eax, byte ptr [rcx + 0x28]
000000014068ed2d  8842e8               mov      byte ptr [rdx - 0x18], al
000000014068ed30  488d42f0             lea      rax, [rdx - 0x10]
000000014068ed34  493bc2               cmp      rax, r10
000000014068ed37  75b7                 jne      0x14068ecf0
000000014068ed39  4c8b7c2448           mov      r15, qword ptr [rsp + 0x48]
000000014068ed3e  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
000000014068ed43  4d891e               mov      qword ptr [r14], r11
000000014068ed46  410fbaf11f           btr      r9d, 0x1f
000000014068ed4b  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068ed4e  450bc8               or       r9d, r8d
000000014068ed51  45894e0c             mov      dword ptr [r14 + 0xc], r9d
000000014068ed55  41894608             mov      dword ptr [r14 + 8], eax
000000014068ed59  488b1f               mov      rbx, qword ptr [rdi]
000000014068ed5c  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068ed60  488d3440             lea      rsi, [rax + rax*2]
000000014068ed64  48c1e604             shl      rsi, 4
000000014068ed68  4803f3               add      rsi, rbx
000000014068ed6b  483bde               cmp      rbx, rsi
000000014068ed6e  745a                 je       0x14068edca
000000014068ed70  488b03               mov      rax, qword ptr [rbx]
000000014068ed73  33d2                 xor      edx, edx
000000014068ed75  488bcb               mov      rcx, rbx
000000014068ed78  ff10                 call     qword ptr [rax]
000000014068ed7a  4883c330             add      rbx, 0x30
000000014068ed7e  483bde               cmp      rbx, rsi
000000014068ed81  75ed                 jne      0x14068ed70
000000014068ed83  eb45                 jmp      0x14068edca
000000014068ed85  85f6                 test     esi, esi
000000014068ed87  7f0d                 jg       0x14068ed96
000000014068ed89  418b460c             mov      eax, dword ptr [r14 + 0xc]
000000014068ed8d  8d0c12               lea      ecx, [rdx + rdx]
000000014068ed90  03c0                 add      eax, eax
000000014068ed92  3bc8                 cmp      ecx, eax
000000014068ed94  7e3b                 jle      0x14068edd1
000000014068ed96  8bc2                 mov      eax, edx
000000014068ed98  4133460c             xor      eax, dword ptr [r14 + 0xc]
000000014068ed9c  2500000080           and      eax, 0x80000000
000000014068eda1  33c2                 xor      eax, edx
000000014068eda3  0fbaf21f             btr      edx, 0x1f
000000014068eda7  4189460c             mov      dword ptr [r14 + 0xc], eax
000000014068edab  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068edae  41894608             mov      dword ptr [r14 + 8], eax
000000014068edb2  488b07               mov      rax, qword ptr [rdi]
000000014068edb5  498906               mov      qword ptr [r14], rax
000000014068edb8  4189560c             mov      dword ptr [r14 + 0xc], edx
000000014068edbc  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
000000014068edc3  48c70700000000       mov      qword ptr [rdi], 0
000000014068edca  c7470800000000       mov      dword ptr [rdi + 8], 0
000000014068edd1  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
000000014068edd6  4883c420             add      rsp, 0x20
000000014068edda  415e                 pop      r14
000000014068eddc  5f                   pop      rdi
000000014068eddd  5e                   pop      rsi
000000014068edde  c3                   ret      
000000014068eddf  cc                   int3     
000000014068ede0  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014068ede5  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014068edea  48897c2418           mov      qword ptr [rsp + 0x18], rdi
000000014068edef  4156                 push     r14
000000014068edf1  4883ec20             sub      rsp, 0x20
000000014068edf5  488bfa               mov      rdi, rdx
000000014068edf8  4c8bf1               mov      r14, rcx
000000014068edfb  8b520c               mov      edx, dword ptr [rdx + 0xc]
000000014068edfe  8b7708               mov      esi, dword ptr [rdi + 8]
000000014068ee01  85d2                 test     edx, edx
000000014068ee03  0f8997000000         jns      0x14068eea0
000000014068ee09  448b410c             mov      r8d, dword ptr [rcx + 0xc]
000000014068ee0d  4585c0               test     r8d, r8d
000000014068ee10  790a                 jns      0x14068ee1c
000000014068ee12  438d0400             lea      eax, [r8 + r8]
000000014068ee16  d1f8                 sar      eax, 1
000000014068ee18  3bf0                 cmp      esi, eax
000000014068ee1a  7e2f                 jle      0x14068ee4b
000000014068ee1c  8bd6                 mov      edx, esi
000000014068ee1e  488d0df34e3703       lea      rcx, [rip + 0x3374ef3]
000000014068ee25  c1e204               shl      edx, 4
000000014068ee28  41b801000000         mov      r8d, 1
000000014068ee2e  e85d665901           call     0x141c25490
000000014068ee33  4533c9               xor      r9d, r9d
000000014068ee36  4c8bd8               mov      r11, rax
000000014068ee39  4885c0               test     rax, rax
000000014068ee3c  440f45ce             cmovne   r9d, esi
000000014068ee40  7405                 je       0x14068ee47
000000014068ee42  4533c0               xor      r8d, r8d
000000014068ee45  eb15                 jmp      0x14068ee5c
000000014068ee47  458b460c             mov      r8d, dword ptr [r14 + 0xc]
000000014068ee4b  4d8b1e               mov      r11, qword ptr [r14]
000000014068ee4e  478d0c00             lea      r9d, [r8 + r8]
000000014068ee52  41d1f9               sar      r9d, 1
000000014068ee55  4181e000000080       and      r8d, 0x80000000
000000014068ee5c  4c635708             movsxd   r10, dword ptr [rdi + 8]
000000014068ee60  498bcb               mov      rcx, r11
000000014068ee63  488b17               mov      rdx, qword ptr [rdi]
000000014068ee66  49c1e204             shl      r10, 4
000000014068ee6a  4d03d3               add      r10, r11
000000014068ee6d  4d3bda               cmp      r11, r10
000000014068ee70  7416                 je       0x14068ee88
000000014068ee72  488bc2               mov      rax, rdx
000000014068ee75  4883c210             add      rdx, 0x10
000000014068ee79  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068ee7c  0f1101               movups   xmmword ptr [rcx], xmm0
000000014068ee7f  4883c110             add      rcx, 0x10
000000014068ee83  493bca               cmp      rcx, r10
000000014068ee86  75ea                 jne      0x14068ee72
000000014068ee88  410fbaf11f           btr      r9d, 0x1f
000000014068ee8d  4d891e               mov      qword ptr [r14], r11
000000014068ee90  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068ee93  450bc8               or       r9d, r8d
000000014068ee96  45894e0c             mov      dword ptr [r14 + 0xc], r9d
000000014068ee9a  41894608             mov      dword ptr [r14 + 8], eax
000000014068ee9e  eb44                 jmp      0x14068eee4
000000014068eea0  85f6                 test     esi, esi
000000014068eea2  7f0c                 jg       0x14068eeb0
000000014068eea4  8b490c               mov      ecx, dword ptr [rcx + 0xc]
000000014068eea7  8d0412               lea      eax, [rdx + rdx]
000000014068eeaa  03c9                 add      ecx, ecx
000000014068eeac  3bc1                 cmp      eax, ecx
000000014068eeae  7e3b                 jle      0x14068eeeb
000000014068eeb0  8bc2                 mov      eax, edx
000000014068eeb2  4133460c             xor      eax, dword ptr [r14 + 0xc]
000000014068eeb6  2500000080           and      eax, 0x80000000
000000014068eebb  33c2                 xor      eax, edx
000000014068eebd  0fbaf21f             btr      edx, 0x1f
000000014068eec1  4189460c             mov      dword ptr [r14 + 0xc], eax
000000014068eec5  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068eec8  41894608             mov      dword ptr [r14 + 8], eax
000000014068eecc  488b07               mov      rax, qword ptr [rdi]
000000014068eecf  498906               mov      qword ptr [r14], rax
000000014068eed2  4189560c             mov      dword ptr [r14 + 0xc], edx
000000014068eed6  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
000000014068eedd  48c70700000000       mov      qword ptr [rdi], 0
000000014068eee4  c7470800000000       mov      dword ptr [rdi + 8], 0
000000014068eeeb  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014068eef0  488b742438           mov      rsi, qword ptr [rsp + 0x38]
000000014068eef5  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
000000014068eefa  4883c420             add      rsp, 0x20
000000014068eefe  415e                 pop      r14
000000014068ef00  c3                   ret      
000000014068ef01  cc                   int3     
000000014068ef02  cc                   int3     
000000014068ef03  cc                   int3     
000000014068ef04  cc                   int3     
000000014068ef05  cc                   int3     
000000014068ef06  cc                   int3     
000000014068ef07  cc                   int3     
000000014068ef08  cc                   int3     
000000014068ef09  cc                   int3     
000000014068ef0a  cc                   int3     
000000014068ef0b  cc                   int3     
000000014068ef0c  cc                   int3     
000000014068ef0d  cc                   int3     
000000014068ef0e  cc                   int3     
000000014068ef0f  cc                   int3     
000000014068ef10  4055                 push     rbp
000000014068ef12  4155                 push     r13
000000014068ef14  4157                 push     r15
000000014068ef16  488dac24a0fbffff     lea      rbp, [rsp - 0x460]
000000014068ef1e  4881ec60050000       sub      rsp, 0x560
000000014068ef25  488b0514904303       mov      rax, qword ptr [rip + 0x3439014]
000000014068ef2c  4833c4               xor      rax, rsp
000000014068ef2f  48898530040000       mov      qword ptr [rbp + 0x430], rax
000000014068ef36  80bae00d000000       cmp      byte ptr [rdx + 0xde0], 0
000000014068ef3d  4c8bfa               mov      r15, rdx
000000014068ef40  4c8be9               mov      r13, rcx
000000014068ef43  0f84c7060000         je       0x14068f610
000000014068ef49  488bca               mov      rcx, rdx
000000014068ef4c  e88fa60f00           call     0x1407895e0
000000014068ef51  4885c0               test     rax, rax
000000014068ef54  740a                 je       0x14068ef60
000000014068ef56  83783000             cmp      dword ptr [rax + 0x30], 0
000000014068ef5a  0f8fb0060000         jg       0x14068f610
000000014068ef60  498bcf               mov      rcx, r15
000000014068ef63  4889bc2450050000     mov      qword ptr [rsp + 0x550], rdi
000000014068ef6b  e8f0930f00           call     0x140788360
000000014068ef70  488bf8               mov      rdi, rax
000000014068ef73  4885c0               test     rax, rax
000000014068ef76  0f848c060000         je       0x14068f608
000000014068ef7c  48899c2490050000     mov      qword ptr [rsp + 0x590], rbx
000000014068ef84  4c8d4c2448           lea      r9, [rsp + 0x48]
000000014068ef89  4889b42458050000     mov      qword ptr [rsp + 0x558], rsi
000000014068ef91  4c8d44244c           lea      r8, [rsp + 0x4c]
000000014068ef96  488d542478           lea      rdx, [rsp + 0x78]
000000014068ef9b  4c89a42448050000     mov      qword ptr [rsp + 0x548], r12
000000014068efa3  488d4c2470           lea      rcx, [rsp + 0x70]
000000014068efa8  e873c26100           call     0x140cab220
000000014068efad  448b442448           mov      r8d, dword ptr [rsp + 0x48]
000000014068efb2  49bc3333333333333333 movabs   r12, 0x3333333333333333
000000014068efbc  8b4c244c             mov      ecx, dword ptr [rsp + 0x4c]
000000014068efc0  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014068efc8  488bda               mov      rbx, rdx
000000014068efcb  4823542478           and      rdx, qword ptr [rsp + 0x78]
000000014068efd0  48235c2470           and      rbx, qword ptr [rsp + 0x70]
000000014068efd5  488bc2               mov      rax, rdx
000000014068efd8  48d1e8               shr      rax, 1
000000014068efdb  48d3eb               shr      rbx, cl
000000014068efde  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068efe8  4823c1               and      rax, rcx
000000014068efeb  482bd0               sub      rdx, rax
000000014068efee  488bc2               mov      rax, rdx
000000014068eff1  4923d4               and      rdx, r12
000000014068eff4  48c1e802             shr      rax, 2
000000014068eff8  4923c4               and      rax, r12
000000014068effb  4803c2               add      rax, rdx
000000014068effe  488bc8               mov      rcx, rax
000000014068f001  48c1e904             shr      rcx, 4
000000014068f005  4803c8               add      rcx, rax
000000014068f008  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068f012  4823c8               and      rcx, rax
000000014068f015  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068f01f  480fafc8             imul     rcx, rax
000000014068f023  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014068f02c  48c1e938             shr      rcx, 0x38
000000014068f030  4803c8               add      rcx, rax
000000014068f033  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014068f03a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068f03e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068f048  48c1ca38             ror      rdx, 0x38
000000014068f04c  488d4c2438           lea      rcx, [rsp + 0x38]
000000014068f051  4803d0               add      rdx, rax
000000014068f054  488b053dc54e03       mov      rax, qword ptr [rip + 0x34ec53d]
000000014068f05b  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068f062  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068f06c  4833d0               xor      rdx, rax
000000014068f06f  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068f079  482bd0               sub      rdx, rax
000000014068f07c  0fb60570b01b03       movzx    eax, byte ptr [rip + 0x31bb070]
000000014068f083  4833d0               xor      rdx, rax
000000014068f086  4889542438           mov      qword ptr [rsp + 0x38], rdx
000000014068f08b  e8b063ebff           call     0x140545440
000000014068f090  772b                 ja       0x14068f0bd
000000014068f092  8af6                 mov      dh, dh
000000014068f094  7630                 jbe      0x14068f0c6
000000014068f096  6690                 nop      
000000014068f098  6690                 nop      
000000014068f09a  80c221               add      dl, 0x21
000000014068f09d  83c229               add      edx, 0x29
000000014068f0a0  c7c38af67605         mov      ebx, 0x576f68a
000000014068f0a6  80c702               add      bh, 2
000000014068f0a9  0f83761e0100         jae      0x1406a0f25
000000014068f0af  0f86916b0000         jbe      0x140695c46
000000014068f0b5  c6c2a6               mov      dl, 0xa6
000000014068f0b8  80e83f               sub      al, 0x3f
000000014068f0bb  81ef90770bdc         sub      edi, 0xdc0b7790
000000014068f0c1  c6c546               mov      ch, 0x46
000000014068f0c4  6bb286d29076d7       imul     esi, dword ptr [rdx + 0x7690d286], -0x29
000000014068f0cb  488b442438           mov      rax, qword ptr [rsp + 0x38]
000000014068f0d0  f7db                 neg      ebx
000000014068f0d2  488bf0               mov      rsi, rax
000000014068f0d5  48c1e815             shr      rax, 0x15
000000014068f0d9  48c1e62b             shl      rsi, 0x2b
000000014068f0dd  480bf0               or       rsi, rax
000000014068f0e0  4863c3               movsxd   rax, ebx
000000014068f0e3  4823f0               and      rsi, rax
000000014068f0e6  0f8404050000         je       0x14068f5f0
000000014068f0ec  4c89b42440050000     mov      qword ptr [rsp + 0x540], r14
000000014068f0f4  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068f0fe  4d8b7508             mov      r14, qword ptr [r13 + 8]
000000014068f102  4c03f0               add      r14, rax
000000014068f105  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068f10f  4c33f0               xor      r14, rax
000000014068f112  498bce               mov      rcx, r14
000000014068f115  e8d6daebff           call     0x14054cbf0
000000014068f11a  80bef21b000000       cmp      byte ptr [rsi + 0x1bf2], 0
000000014068f121  488b5850             mov      rbx, qword ptr [rax + 0x50]
000000014068f125  7509                 jne      0x14068f130
000000014068f127  4885db               test     rbx, rbx
000000014068f12a  0f8eb8040000         jle      0x14068f5e8
000000014068f130  498b4d08             mov      rcx, qword ptr [r13 + 8]
000000014068f134  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068f13e  4803c8               add      rcx, rax
000000014068f141  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068f14b  4833c8               xor      rcx, rax
000000014068f14e  488b01               mov      rax, qword ptr [rcx]
000000014068f151  ff9098000000         call     qword ptr [rax + 0x98]
000000014068f157  488b08               mov      rcx, qword ptr [rax]
000000014068f15a  4c8b4158             mov      r8, qword ptr [rcx + 0x58]
000000014068f15e  488bc8               mov      rcx, rax
000000014068f161  41ffd0               call     r8
000000014068f164  488d9738010000       lea      rdx, [rdi + 0x138]
000000014068f16b  8b4804               mov      ecx, dword ptr [rax + 4]
000000014068f16e  894d88               mov      dword ptr [rbp - 0x78], ecx
000000014068f171  488bc8               mov      rcx, rax
000000014068f174  48894580             mov      qword ptr [rbp - 0x80], rax
000000014068f178  e8438e5d00           call     0x140c67fc0
000000014068f17d  498bd6               mov      rdx, r14
000000014068f180  488d4da8             lea      rcx, [rbp - 0x58]
000000014068f184  e817061900           call     0x14081f7a0
000000014068f189  488bce               mov      rcx, rsi
000000014068f18c  c786781b000002000000 mov      dword ptr [rsi + 0x1b78], 2
000000014068f196  e8657d6200           call     0x140cb6f00
000000014068f19b  418b8720120000       mov      eax, dword ptr [r15 + 0x1220]
000000014068f1a2  488d5590             lea      rdx, [rbp - 0x70]
000000014068f1a6  410f108710120000     movups   xmm0, xmmword ptr [r15 + 0x1210]
000000014068f1ae  458b87140e0000       mov      r8d, dword ptr [r15 + 0xe14]
000000014068f1b5  488bce               mov      rcx, rsi
000000014068f1b8  4c8b0d494c1e03       mov      r9, qword ptr [rip + 0x31e4c49]
000000014068f1bf  41ffc0               inc      r8d
000000014068f1c2  8945a0               mov      dword ptr [rbp - 0x60], eax
000000014068f1c5  410fb7872a120000     movzx    eax, word ptr [r15 + 0x122a]
000000014068f1cd  0f114590             movups   xmmword ptr [rbp - 0x70], xmm0
000000014068f1d1  66894596             mov      word ptr [rbp - 0x6a], ax
000000014068f1d5  410fb78728120000     movzx    eax, word ptr [r15 + 0x1228]
000000014068f1dd  66894594             mov      word ptr [rbp - 0x6c], ax
000000014068f1e1  c644242000           mov      byte ptr [rsp + 0x20], 0
000000014068f1e6  e875e06200           call     0x140cbd260
000000014068f1eb  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068f1ef  e84c3bf9ff           call     0x140622d40
000000014068f1f4  0f57db               xorps    xmm3, xmm3
000000014068f1f7  488d9640150000       lea      rdx, [rsi + 0x1540]
000000014068f1fe  0f57c0               xorps    xmm0, xmm0
000000014068f201  4c8d86d0100000       lea      r8, [rsi + 0x10d0]
000000014068f208  f3480f2a05f74b1e03   cvtsi2ss xmm0, qword ptr [rip + 0x31e4bf7]
000000014068f211  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068f215  f3480f2adb           cvtsi2ss xmm3, rbx
000000014068f21a  f30f5ed8             divss    xmm3, xmm0
000000014068f21e  e89d316100           call     0x140ca23c0
000000014068f223  488d542460           lea      rdx, [rsp + 0x60]
000000014068f228  488d8ed0100000       lea      rcx, [rsi + 0x10d0]
000000014068f22f  e82c106100           call     0x140ca0260
000000014068f234  488bd0               mov      rdx, rax
000000014068f237  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068f23b  e8a0516100           call     0x140ca43e0
000000014068f240  488d8ed0100000       lea      rcx, [rsi + 0x10d0]
000000014068f247  e8240d6100           call     0x140c9ff70
000000014068f24c  0f28c8               movaps   xmm1, xmm0
000000014068f24f  488d4dc0             lea      rcx, [rbp - 0x40]
000000014068f253  e8e84c6100           call     0x140ca3f40
000000014068f258  488d55c0             lea      rdx, [rbp - 0x40]
000000014068f25c  488d8ed0100000       lea      rcx, [rsi + 0x10d0]
000000014068f263  e8085cfcff           call     0x140654e70
000000014068f268  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014068f26c  4c8d4c2430           lea      r9, [rsp + 0x30]
000000014068f271  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068f27b  4c8d442438           lea      r8, [rsp + 0x38]
000000014068f280  4803d8               add      rbx, rax
000000014068f283  488d542458           lea      rdx, [rsp + 0x58]
000000014068f288  48c1cb22             ror      rbx, 0x22
000000014068f28c  488d4c2450           lea      rcx, [rsp + 0x50]
000000014068f291  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068f29b  4833d8               xor      rbx, rax
000000014068f29e  48c1cb2b             ror      rbx, 0x2b
000000014068f2a2  e8e9b69801           call     0x14201a990
000000014068f2a7  448b442430           mov      r8d, dword ptr [rsp + 0x30]
000000014068f2ac  8b4c2438             mov      ecx, dword ptr [rsp + 0x38]
000000014068f2b0  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068f2b8  488bfa               mov      rdi, rdx
000000014068f2bb  48237c2450           and      rdi, qword ptr [rsp + 0x50]
000000014068f2c0  48d3ef               shr      rdi, cl
000000014068f2c3  4823542458           and      rdx, qword ptr [rsp + 0x58]
000000014068f2c8  49be5555555555555555 movabs   r14, 0x5555555555555555
000000014068f2d2  488bc2               mov      rax, rdx
000000014068f2d5  49bf0f0f0f0f0f0f0f0f movabs   r15, 0xf0f0f0f0f0f0f0f
000000014068f2df  48d1e8               shr      rax, 1
000000014068f2e2  49bd0101010101010101 movabs   r13, 0x101010101010101
000000014068f2ec  4923c6               and      rax, r14
000000014068f2ef  482bd0               sub      rdx, rax
000000014068f2f2  488bc2               mov      rax, rdx
000000014068f2f5  4923d4               and      rdx, r12
000000014068f2f8  48c1e802             shr      rax, 2
000000014068f2fc  4923c4               and      rax, r12
000000014068f2ff  4803c2               add      rax, rdx
000000014068f302  488bc8               mov      rcx, rax
000000014068f305  48c1e904             shr      rcx, 4
000000014068f309  4803c8               add      rcx, rax
000000014068f30c  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068f315  4923cf               and      rcx, r15
000000014068f318  490fafcd             imul     rcx, r13
000000014068f31c  48c1e938             shr      rcx, 0x38
000000014068f320  4803c8               add      rcx, rax
000000014068f323  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068f32a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068f32e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068f338  48c1ca38             ror      rdx, 0x38
000000014068f33c  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068f341  4803d0               add      rdx, rax
000000014068f344  488b054dc24e03       mov      rax, qword ptr [rip + 0x34ec24d]
000000014068f34b  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068f352  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068f35c  4833d0               xor      rdx, rax
000000014068f35f  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068f369  482bd0               sub      rdx, rax
000000014068f36c  0fb60580ad1b03       movzx    eax, byte ptr [rip + 0x31bad80]
000000014068f373  4833d0               xor      rdx, rax
000000014068f376  4889542440           mov      qword ptr [rsp + 0x40], rdx
000000014068f37b  e8c060ebff           call     0x140545440
000000014068f380  762c                 jbe      0x14068f3ae
000000014068f382  8ad2                 mov      dl, dl
000000014068f384  7731                 ja       0x14068f3b7
000000014068f386  90                   nop      
000000014068f387  90                   nop      
000000014068f388  0f80d9840100         jo       0x1406a7867
000000014068f38e  c6c19e               mov      cl, 0x9e
000000014068f391  81c590772554         add      ebp, 0x54257790
000000014068f397  c7c1f8761f0f         mov      ecx, 0xf1f76f8
000000014068f39d  6a4d                 push     0x4d
000000014068f39f  56                   push     rsi
000000014068f3a0  80c37a               add      bl, 0x7a
000000014068f3a3  0f31                 rdtsc    
000000014068f3a5  83c2fb               add      edx, -5
000000014068f3a8  0f31                 rdtsc    
000000014068f3aa  7198                 jno      0x14068f344
000000014068f3ac  0f8e76ea0000         jle      0x14069de28
000000014068f3b2  56                   push     rsi
000000014068f3b3  5e                   pop      rsi
000000014068f3b4  69b15277da650f488b44 imul     esi, dword ptr [rcx + 0x65da7752], 0x448b480f
000000014068f3be  2440                 and      al, 0x40
000000014068f3c0  f7df                 neg      edi
000000014068f3c2  488bc8               mov      rcx, rax
000000014068f3c5  48c1e815             shr      rax, 0x15
000000014068f3c9  48c1e12b             shl      rcx, 0x2b
000000014068f3cd  480bc8               or       rcx, rax
000000014068f3d0  4863c7               movsxd   rax, edi
000000014068f3d3  4823c8               and      rcx, rax
000000014068f3d6  742a                 je       0x14068f402
000000014068f3d8  488b9928010000       mov      rbx, qword ptr [rcx + 0x128]
000000014068f3df  4885db               test     rbx, rbx
000000014068f3e2  741e                 je       0x14068f402
000000014068f3e4  488bcb               mov      rcx, rbx
000000014068f3e7  e8149b9f01           call     0x142088f00
000000014068f3ec  83f802               cmp      eax, 2
000000014068f3ef  7511                 jne      0x14068f402
000000014068f3f1  488bcb               mov      rcx, rbx
000000014068f3f4  e8879a9f01           call     0x142088e80
000000014068f3f9  83f802               cmp      eax, 2
000000014068f3fc  0f857d010000         jne      0x14068f57f
000000014068f402  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014068f406  4c8d4c2438           lea      r9, [rsp + 0x38]
000000014068f40b  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068f415  4c8d442430           lea      r8, [rsp + 0x30]
000000014068f41a  4803d8               add      rbx, rax
000000014068f41d  488d542450           lea      rdx, [rsp + 0x50]
000000014068f422  48c1cb22             ror      rbx, 0x22
000000014068f426  488d4c2458           lea      rcx, [rsp + 0x58]
000000014068f42b  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068f435  4833d8               xor      rbx, rax
000000014068f438  48c1cb2b             ror      rbx, 0x2b
000000014068f43c  e83f4b9701           call     0x142003f80
000000014068f441  448b442438           mov      r8d, dword ptr [rsp + 0x38]
000000014068f446  8b4c2430             mov      ecx, dword ptr [rsp + 0x30]
000000014068f44a  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068f452  488bfa               mov      rdi, rdx
000000014068f455  4823542450           and      rdx, qword ptr [rsp + 0x50]
000000014068f45a  48237c2458           and      rdi, qword ptr [rsp + 0x58]
000000014068f45f  488bc2               mov      rax, rdx
000000014068f462  48d1e8               shr      rax, 1
000000014068f465  4923c6               and      rax, r14
000000014068f468  48d3ef               shr      rdi, cl
000000014068f46b  482bd0               sub      rdx, rax
000000014068f46e  488bc2               mov      rax, rdx
000000014068f471  4923d4               and      rdx, r12
000000014068f474  48c1e802             shr      rax, 2
000000014068f478  4923c4               and      rax, r12
000000014068f47b  4803c2               add      rax, rdx
000000014068f47e  488bc8               mov      rcx, rax
000000014068f481  48c1e904             shr      rcx, 4
000000014068f485  4803c8               add      rcx, rax
000000014068f488  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068f491  4923cf               and      rcx, r15
000000014068f494  490fafcd             imul     rcx, r13
000000014068f498  48c1e938             shr      rcx, 0x38
000000014068f49c  4803c8               add      rcx, rax
000000014068f49f  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068f4a6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068f4aa  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068f4b4  48c1ca38             ror      rdx, 0x38
000000014068f4b8  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068f4bd  4803d0               add      rdx, rax
000000014068f4c0  488b05d1c04e03       mov      rax, qword ptr [rip + 0x34ec0d1]
000000014068f4c7  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068f4ce  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068f4d8  4833d0               xor      rdx, rax
000000014068f4db  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068f4e5  482bd0               sub      rdx, rax
000000014068f4e8  0fb60504ac1b03       movzx    eax, byte ptr [rip + 0x31bac04]
000000014068f4ef  4833d0               xor      rdx, rax
000000014068f4f2  4889542440           mov      qword ptr [rsp + 0x40], rdx
000000014068f4f7  e8445febff           call     0x140545440
000000014068f4fc  0f1f4000             nop      dword ptr [rax]
000000014068f500  24ff                 and      al, 0xff
000000014068f502  c0ee00               shr      dh, 0
000000014068f505  7332                 jae      0x14068f539
000000014068f507  6690                 nop      
000000014068f509  6690                 nop      
000000014068f50b  6a0e                 push     0xe
000000014068f50d  0f8ece0f0100         jle      0x1406a04e1
000000014068f513  80c6de               add      dh, 0xde
000000014068f516  f6da                 neg      dl
000000014068f518  51                   push     rcx
000000014068f519  0f89fe0e0000         jns      0x14069041d
000000014068f51f  0f31                 rdtsc    
000000014068f521  f6df                 neg      bh
000000014068f523  80ed4f               sub      ch, 0x4f
000000014068f526  0f31                 rdtsc    
000000014068f528  81e9730f7df7         sub      ecx, 0xf77d0f73
000000014068f52e  83c637               add      esi, 0x37
000000014068f531  6a56                 push     0x56
000000014068f533  4ef6944d1bfb73ef     not      byte ptr [rbp + r9*2 - 0x108c04e5]
000000014068f53b  f30f1045dc           movss    xmm0, dword ptr [rbp - 0x24]
000000014068f540  488d542460           lea      rdx, [rsp + 0x60]
000000014068f545  488b442440           mov      rax, qword ptr [rsp + 0x40]
000000014068f54a  f7df                 neg      edi
000000014068f54c  488bc8               mov      rcx, rax
000000014068f54f  f30f11442460         movss    dword ptr [rsp + 0x60], xmm0
000000014068f555  48c1e12b             shl      rcx, 0x2b
000000014068f559  48c1e815             shr      rax, 0x15
000000014068f55d  480bc8               or       rcx, rax
000000014068f560  f30f11442464         movss    dword ptr [rsp + 0x64], xmm0
000000014068f566  4863c7               movsxd   rax, edi
000000014068f569  4823c8               and      rcx, rax
000000014068f56c  f30f11442468         movss    dword ptr [rsp + 0x68], xmm0
000000014068f572  c744246c00000000     mov      dword ptr [rsp + 0x6c], 0
000000014068f57a  e8c1449701           call     0x142003a40
000000014068f57f  488bce               mov      rcx, rsi
000000014068f582  e849946200           call     0x140cb89d0
000000014068f587  33db                 xor      ebx, ebx
000000014068f589  488d8d70010000       lea      rcx, [rbp + 0x170]
000000014068f590  899e781b0000         mov      dword ptr [rsi + 0x1b78], ebx
000000014068f596  e84539f9ff           call     0x140622ee0
000000014068f59b  488b9528010000       mov      rdx, qword ptr [rbp + 0x128]
000000014068f5a2  4885d2               test     rdx, rdx
000000014068f5a5  7425                 je       0x14068f5cc
000000014068f5a7  399d34010000         cmp      dword ptr [rbp + 0x134], ebx
000000014068f5ad  7c1d                 jl       0x14068f5cc
000000014068f5af  488d0d62473703       lea      rcx, [rip + 0x3374762]
000000014068f5b6  e8d5abeeff           call     0x14057a190
000000014068f5bb  81a53401000000000080 and      dword ptr [rbp + 0x134], 0x80000000
000000014068f5c5  48899d28010000       mov      qword ptr [rbp + 0x128], rbx
000000014068f5cc  488d4da8             lea      rcx, [rbp - 0x58]
000000014068f5d0  899d30010000         mov      dword ptr [rbp + 0x130], ebx
000000014068f5d6  e8c5051900           call     0x14081fba0
000000014068f5db  488b4d80             mov      rcx, qword ptr [rbp - 0x80]
000000014068f5df  488d5588             lea      rdx, [rbp - 0x78]
000000014068f5e3  e8d8895d00           call     0x140c67fc0
000000014068f5e8  4c8bb42440050000     mov      r14, qword ptr [rsp + 0x540]
000000014068f5f0  488b9c2490050000     mov      rbx, qword ptr [rsp + 0x590]
000000014068f5f8  488bb42458050000     mov      rsi, qword ptr [rsp + 0x558]
000000014068f600  4c8ba42448050000     mov      r12, qword ptr [rsp + 0x548]
000000014068f608  488bbc2450050000     mov      rdi, qword ptr [rsp + 0x550]
000000014068f610  488b8d30040000       mov      rcx, qword ptr [rbp + 0x430]
000000014068f617  4833cc               xor      rcx, rsp
000000014068f61a  e821670302           call     0x1426c5d40
000000014068f61f  4881c460050000       add      rsp, 0x560
000000014068f626  415f                 pop      r15
000000014068f628  415d                 pop      r13
000000014068f62a  5d                   pop      rbp
000000014068f62b  c3                   ret      
000000014068f62c  cc                   int3     
000000014068f62d  cc                   int3     
000000014068f62e  cc                   int3     
000000014068f62f  cc                   int3     
000000014068f630  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014068f635  56                   push     rsi
000000014068f636  4883ec50             sub      rsp, 0x50
000000014068f63a  80bae00d000000       cmp      byte ptr [rdx + 0xde0], 0
000000014068f641  418bf0               mov      esi, r8d
000000014068f644  488bda               mov      rbx, rdx
000000014068f647  0f8443020000         je       0x14068f890
000000014068f64d  488bca               mov      rcx, rdx
000000014068f650  48897c2460           mov      qword ptr [rsp + 0x60], rdi
000000014068f655  e8869f0f00           call     0x1407895e0
000000014068f65a  4885c0               test     rax, rax
000000014068f65d  740a                 je       0x14068f669
000000014068f65f  83783000             cmp      dword ptr [rax + 0x30], 0
000000014068f663  400f9fc7             setg     dil
000000014068f667  eb03                 jmp      0x14068f66c
000000014068f669  4032ff               xor      dil, dil
000000014068f66c  488b5308             mov      rdx, qword ptr [rbx + 8]
000000014068f670  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068f67a  4803d0               add      rdx, rax
000000014068f67d  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014068f687  48c1ca22             ror      rdx, 0x22
000000014068f68b  448bce               mov      r9d, esi
000000014068f68e  4833d1               xor      rdx, rcx
000000014068f691  400fb6c7             movzx    eax, dil
000000014068f695  83f001               xor      eax, 1
000000014068f698  48c1ca2b             ror      rdx, 0x2b
000000014068f69c  83c002               add      eax, 2
000000014068f69f  488d8bf00d0000       lea      rcx, [rbx + 0xdf0]
000000014068f6a6  448bc6               mov      r8d, esi
000000014068f6a9  89442420             mov      dword ptr [rsp + 0x20], eax
000000014068f6ad  e80ea96500           call     0x140ce9fc0
000000014068f6b2  488bcb               mov      rcx, rbx
000000014068f6b5  e8a68c0f00           call     0x140788360
000000014068f6ba  488bd8               mov      rbx, rax
000000014068f6bd  4885c0               test     rax, rax
000000014068f6c0  0f84c5010000         je       0x14068f88b
000000014068f6c6  4c8d4c2468           lea      r9, [rsp + 0x68]
000000014068f6cb  4c8d442478           lea      r8, [rsp + 0x78]
000000014068f6d0  488d542448           lea      rdx, [rsp + 0x48]
000000014068f6d5  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068f6da  e8a1dc5e00           call     0x140c7d380
000000014068f6df  448b442468           mov      r8d, dword ptr [rsp + 0x68]
000000014068f6e4  8b4c2478             mov      ecx, dword ptr [rsp + 0x78]
000000014068f6e8  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068f6f0  488bf2               mov      rsi, rdx
000000014068f6f3  4823542448           and      rdx, qword ptr [rsp + 0x48]
000000014068f6f8  4823742440           and      rsi, qword ptr [rsp + 0x40]
000000014068f6fd  488bc2               mov      rax, rdx
000000014068f700  48d1e8               shr      rax, 1
000000014068f703  48d3ee               shr      rsi, cl
000000014068f706  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068f710  4823c1               and      rax, rcx
000000014068f713  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014068f71d  482bd0               sub      rdx, rax
000000014068f720  488bc2               mov      rax, rdx
000000014068f723  4823d1               and      rdx, rcx
000000014068f726  48c1e802             shr      rax, 2
000000014068f72a  4823c1               and      rax, rcx
000000014068f72d  4803c2               add      rax, rdx
000000014068f730  488bc8               mov      rcx, rax
000000014068f733  48c1e904             shr      rcx, 4
000000014068f737  4803c8               add      rcx, rax
000000014068f73a  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068f744  4823c8               and      rcx, rax
000000014068f747  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068f751  480fafc8             imul     rcx, rax
000000014068f755  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068f75e  48c1e938             shr      rcx, 0x38
000000014068f762  4803c8               add      rcx, rax
000000014068f765  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068f76c  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068f770  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068f77a  48c1ca38             ror      rdx, 0x38
000000014068f77e  488d4c2430           lea      rcx, [rsp + 0x30]
000000014068f783  4803d0               add      rdx, rax
000000014068f786  488b050bbe4e03       mov      rax, qword ptr [rip + 0x34ebe0b]
000000014068f78d  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068f794  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068f79e  4833d0               xor      rdx, rax
000000014068f7a1  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068f7ab  482bd0               sub      rdx, rax
000000014068f7ae  0fb6053ea91b03       movzx    eax, byte ptr [rip + 0x31ba93e]
000000014068f7b5  4833d0               xor      rdx, rax
000000014068f7b8  4889542430           mov      qword ptr [rsp + 0x30], rdx
000000014068f7bd  e87e5cebff           call     0x140545440
000000014068f7c2  80e5ff               and      ch, 0xff
000000014068f7c5  8aff                 mov      bh, bh
000000014068f7c7  712d                 jno      0x14068f7f6
000000014068f7c9  90                   nop      
000000014068f7ca  90                   nop      
000000014068f7cb  68608955f4           push     -0xbaa76a0
000000014068f7d0  80eac0               sub      dl, 0xc0
000000014068f7d3  c6c04d               mov      al, 0x4d
000000014068f7d6  81ee7a02aa33         sub      esi, 0x33aa027a
000000014068f7dc  0f8bb6c50000         jnp      0x14069bd98
000000014068f7e2  68aa79928e           push     -0x716d8656
000000014068f7e7  81c6326a3dec         add      esi, 0xec3d6a32
000000014068f7ed  5e                   pop      rsi
000000014068f7ee  5c                   pop      rsp
000000014068f7ef  e8b5590000           call     0x1406951a9
000000014068f7f4  5e                   pop      rsi
000000014068f7f5  e871050000           call     0x14068fd6b
000000014068f7fa  0ab866488b44         or       bh, byte ptr [rax + 0x448b4866]
000000014068f800  2430                 and      al, 0x30
000000014068f802  f7de                 neg      esi
000000014068f804  488bd8               mov      rbx, rax
000000014068f807  48c1e815             shr      rax, 0x15
000000014068f80b  48c1e32b             shl      rbx, 0x2b
000000014068f80f  480bd8               or       rbx, rax
000000014068f812  4863c6               movsxd   rax, esi
000000014068f815  4823d8               and      rbx, rax
000000014068f818  7471                 je       0x14068f88b
000000014068f81a  4084ff               test     dil, dil
000000014068f81d  7453                 je       0x14068f872
000000014068f81f  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
000000014068f823  83b93420010000       cmp      dword ptr [rcx + 0x12034], 0
000000014068f82a  745f                 je       0x14068f88b
000000014068f82c  48638130200100       movsxd   rax, dword ptr [rcx + 0x12030]
000000014068f833  4869f870040000       imul     rdi, rax, 0x470
000000014068f83a  4881c720040000       add      rdi, 0x420
000000014068f841  4803f9               add      rdi, rcx
000000014068f844  7445                 je       0x14068f88b
000000014068f846  8b4f08               mov      ecx, dword ptr [rdi + 8]
000000014068f849  e812405e00           call     0x140c73860
000000014068f84e  488b8bc0040000       mov      rcx, qword ptr [rbx + 0x4c0]
000000014068f855  4533c9               xor      r9d, r9d
000000014068f858  0f28d0               movaps   xmm2, xmm0
000000014068f85b  488bd7               mov      rdx, rdi
000000014068f85e  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
000000014068f863  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
000000014068f868  4883c450             add      rsp, 0x50
000000014068f86c  5e                   pop      rsi
000000014068f86d  e97edd6100           jmp      0x140cad5f0
000000014068f872  0f108390000000       movups   xmm0, xmmword ptr [rbx + 0x90]
000000014068f879  488d542430           lea      rdx, [rsp + 0x30]
000000014068f87e  488bcb               mov      rcx, rbx
000000014068f881  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
000000014068f886  e8e5151700           call     0x140800e70
000000014068f88b  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
000000014068f890  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
000000014068f895  4883c450             add      rsp, 0x50
000000014068f899  5e                   pop      rsi
000000014068f89a  c3                   ret      
000000014068f89b  cc                   int3     
000000014068f89c  cc                   int3     
000000014068f89d  cc                   int3     
000000014068f89e  cc                   int3     
000000014068f89f  cc                   int3     
000000014068f8a0  4055                 push     rbp
000000014068f8a2  57                   push     rdi
000000014068f8a3  488d6c24a8           lea      rbp, [rsp - 0x58]
000000014068f8a8  4881ec58010000       sub      rsp, 0x158
000000014068f8af  488b058a864303       mov      rax, qword ptr [rip + 0x343868a]
000000014068f8b6  4833c4               xor      rax, rsp
000000014068f8b9  48894530             mov      qword ptr [rbp + 0x30], rax
000000014068f8bd  488b0de4bd4e03       mov      rcx, qword ptr [rip + 0x34ebde4]
000000014068f8c4  e857caebff           call     0x14054c320
000000014068f8c9  488bf8               mov      rdi, rax
000000014068f8cc  4885c0               test     rax, rax
000000014068f8cf  0f84a2080000         je       0x140690177
000000014068f8d5  488bc8               mov      rcx, rax
000000014068f8d8  e80302eeff           call     0x14056fae0
000000014068f8dd  4885c0               test     rax, rax
000000014068f8e0  0f8491080000         je       0x140690177
000000014068f8e6  48899c2470010000     mov      qword ptr [rsp + 0x170], rbx
000000014068f8ee  488d4c2421           lea      rcx, [rsp + 0x21]
000000014068f8f3  4889b42478010000     mov      qword ptr [rsp + 0x178], rsi
000000014068f8fb  4c89a42480010000     mov      qword ptr [rsp + 0x180], r12
000000014068f903  4c89b42448010000     mov      qword ptr [rsp + 0x148], r14
000000014068f90b  e8008e1200           call     0x1407b8710
000000014068f910  0fb60dfca71b03       movzx    ecx, byte ptr [rip + 0x31ba7fc]
000000014068f917  0fb630               movzx    esi, byte ptr [rax]
000000014068f91a  488b87b0000000       mov      rax, qword ptr [rdi + 0xb0]
000000014068f921  48c1c817             ror      rax, 0x17
000000014068f925  4833c8               xor      rcx, rax
000000014068f928  0f1f840000000000     nop      dword ptr [rax + rax]
000000014068f930  f9                   stc      
000000014068f931  760f                 jbe      0x14068f942
000000014068f933  90                   nop      
000000014068f934  90                   nop      
000000014068f935  e880550000           call     0x140694eba
000000014068f93a  83c6db               add      esi, -0x25
000000014068f93d  80c015               add      al, 0x15
000000014068f940  0f8276250100         jb       0x1406a1ebc
000000014068f946  c7c786096749         mov      edi, 0x49670986
000000014068f94c  6aac                 push     -0x54
000000014068f94e  5d                   pop      rbp
000000014068f94f  56                   push     rsi
000000014068f950  80e855               sub      al, 0x55
000000014068f953  e821520000           call     0x140694b79
000000014068f958  f6d9                 neg      cl
000000014068f95a  c6c642               mov      dh, 0x42
000000014068f95d  83c30c               add      ebx, 0xc
000000014068f960  6adc                 push     -0x24
000000014068f962  83af5c2ceca258       sub      dword ptr [rdi - 0x5d13d3a4], 0x58
000000014068f969  488b0528bc4e03       mov      rax, qword ptr [rip + 0x34ebc28]
000000014068f970  49be16f0e4878c9f7786 movabs   r14, 0x86779f8c87e4f016
000000014068f97a  49bcd22fc62585bf9b30 movabs   r12, 0x309bbf8525c62fd2
000000014068f984  4833484c             xor      rcx, qword ptr [rax + 0x4c]
000000014068f988  4933ce               xor      rcx, r14
000000014068f98b  4903cc               add      rcx, r12
000000014068f98e  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068f993  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068f998  e8d359ebff           call     0x140545370
000000014068f99d  488b9ff0000000       mov      rbx, qword ptr [rdi + 0xf0]
000000014068f9a4  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068f9a9  e8628d1200           call     0x1407b8710
000000014068f9ae  488bd6               mov      rdx, rsi
000000014068f9b1  48c1e204             shl      rdx, 4
000000014068f9b5  0fb608               movzx    ecx, byte ptr [rax]
000000014068f9b8  488b442428           mov      rax, qword ptr [rsp + 0x28]
000000014068f9bd  4803c9               add      rcx, rcx
000000014068f9c0  8b4ccb08             mov      ecx, dword ptr [rbx + rcx*8 + 8]
000000014068f9c4  034c0208             add      ecx, dword ptr [rdx + rax + 8]
000000014068f9c8  83f903               cmp      ecx, 3
000000014068f9cb  0f8c86070000         jl       0x140690157
000000014068f9d1  4c89ac2450010000     mov      qword ptr [rsp + 0x150], r13
000000014068f9d9  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068f9de  4c89bc2440010000     mov      qword ptr [rsp + 0x140], r15
000000014068f9e6  e8c5115a00           call     0x140c30bb0
000000014068f9eb  488b9760010000       mov      rdx, qword ptr [rdi + 0x160]
000000014068f9f2  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
000000014068f9fc  4803d1               add      rdx, rcx
000000014068f9ff  4533ff               xor      r15d, r15d
000000014068fa02  48c1ca1f             ror      rdx, 0x1f
000000014068fa06  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
000000014068fa10  4833d1               xor      rdx, rcx
000000014068fa13  0fb608               movzx    ecx, byte ptr [rax]
000000014068fa16  48c1ca29             ror      rdx, 0x29
000000014068fa1a  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
000000014068fa24  4803c2               add      rax, rdx
000000014068fa27  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
000000014068fa2b  8b4118               mov      eax, dword ptr [rcx + 0x18]
000000014068fa2e  488d4c2470           lea      rcx, [rsp + 0x70]
000000014068fa33  48894c2460           mov      qword ptr [rsp + 0x60], rcx
000000014068fa38  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068fa3d  89442430             mov      dword ptr [rsp + 0x30], eax
000000014068fa41  44897c2468           mov      dword ptr [rsp + 0x68], r15d
000000014068fa46  c744246c18000080     mov      dword ptr [rsp + 0x6c], 0x80000018
000000014068fa4e  e80db61300           call     0x1407cb060
000000014068fa53  0fb60db9a61b03       movzx    ecx, byte ptr [rip + 0x31ba6b9]
000000014068fa5a  0fb618               movzx    ebx, byte ptr [rax]
000000014068fa5d  488b87b0000000       mov      rax, qword ptr [rdi + 0xb0]
000000014068fa64  48c1c817             ror      rax, 0x17
000000014068fa68  4833c8               xor      rcx, rax
000000014068fa6b  0f1f440000           nop      dword ptr [rax + rax]
000000014068fa70  750a                 jne      0x14068fa7c
000000014068fa72  86c0                 xchg     al, al
000000014068fa74  7419                 je       0x14068fa8f
000000014068fa76  83c54d               add      ebp, 0x4d
000000014068fa79  81ee2f90752a         sub      esi, 0x2a75902f
000000014068fa7f  83c6a6               add      esi, -0x5a
000000014068fa82  80ee7b               sub      dh, 0x7b
000000014068fa85  0f31                 rdtsc    
000000014068fa87  c6c2c2               mov      dl, 0xc2
000000014068fa8a  59                   pop      rcx
000000014068fa8b  81efbe647418         sub      edi, 0x187464be
000000014068fa91  e817920100           call     0x1406a8cad
000000014068fa96  68792ed7be           push     -0x4128d187
000000014068fa9b  f6de                 neg      dh
000000014068fa9d  80eea6               sub      dh, 0xa6
000000014068faa0  e8a8a80100           call     0x1406aa34d
000000014068faa5  80b26a5b488b05       xor      byte ptr [rdx - 0x74b7a496], 5
000000014068faac  e8ba4e0348           call     0x1886c496b
000000014068fab1  33484c               xor      ecx, dword ptr [rax + 0x4c]
000000014068fab4  4933ce               xor      rcx, r14
000000014068fab7  4903cc               add      rcx, r12
000000014068faba  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068fabf  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068fac4  e8a758ebff           call     0x140545370
000000014068fac9  488bf3               mov      rsi, rbx
000000014068facc  488d4c2421           lea      rcx, [rsp + 0x21]
000000014068fad1  488b9ff0000000       mov      rbx, qword ptr [rdi + 0xf0]
000000014068fad8  48c1e604             shl      rsi, 4
000000014068fadc  4803742428           add      rsi, qword ptr [rsp + 0x28]
000000014068fae1  4889742448           mov      qword ptr [rsp + 0x48], rsi
000000014068fae6  e875b51300           call     0x1407cb060
000000014068faeb  458bef               mov      r13d, r15d
000000014068faee  458be7               mov      r12d, r15d
000000014068faf1  48ba28a398471a42e201 movabs   rdx, 0x1e2421a4798a328
000000014068fafb  48b9a9ff70a0157139ba movabs   rcx, 0xba397115a070ffa9
000000014068fb05  49ba0d1708b33c9e37e1 movabs   r10, 0xe1379e3cb308170d
000000014068fb0f  49b8891a91c7a9aa9440 movabs   r8, 0x4094aaa9c7911a89
000000014068fb19  440fb630             movzx    r14d, byte ptr [rax]
000000014068fb1d  49b938dd47fa90a91911 movabs   r9, 0x1119a990fa47dd38
000000014068fb27  49c1e604             shl      r14, 4
000000014068fb2b  4c03f3               add      r14, rbx
000000014068fb2e  4c89742440           mov      qword ptr [rsp + 0x40], r14
000000014068fb33  44397e08             cmp      dword ptr [rsi + 8], r15d
000000014068fb37  751b                 jne      0x14068fb54
000000014068fb39  45397e08             cmp      dword ptr [r14 + 8], r15d
000000014068fb3d  0f844f030000         je       0x14068fe92
000000014068fb43  498b06               mov      rax, qword ptr [r14]
000000014068fb46  41bc01000000         mov      r12d, 1
000000014068fb4c  488b08               mov      rcx, qword ptr [rax]
000000014068fb4f  e902010000           jmp      0x14068fc56
000000014068fb54  488b06               mov      rax, qword ptr [rsi]
000000014068fb57  41bd01000000         mov      r13d, 1
000000014068fb5d  488b10               mov      rdx, qword ptr [rax]
000000014068fb60  4833d1               xor      rdx, rcx
000000014068fb63  4903d0               add      rdx, r8
000000014068fb66  66660f1f840000000000 nop      word ptr [rax + rax]
000000014068fb70  7d38                 jge      0x14068fbaa
000000014068fb72  c0fb00               sar      bl, 0
000000014068fb75  8ad2                 mov      dl, dl
000000014068fb77  7c09                 jl       0x14068fb82
000000014068fb79  0f874fce0000         ja       0x14069c9ce
000000014068fb7f  81c2b27c28a3         add      edx, 0xa3287cb2
000000014068fb85  0f31                 rdtsc    
000000014068fb87  83c21a               add      edx, 0x1a
000000014068fb8a  e87a3f0100           call     0x1406a3b09
000000014068fb8f  81ef32e8fa54         sub      edi, 0x54fae832
000000014068fb95  e8b98c0100           call     0x1406a8853
000000014068fb9a  f6dd                 neg      ch
000000014068fb9c  80eaf1               sub      dl, 0xf1
000000014068fb9f  80c543               add      ch, 0x43
000000014068fba2  81c11c436eae         add      ecx, 0xae6e431c
000000014068fba8  c0ab7d000fb605       shr      byte ptr [rbx - 0x49f0ff83], 5
000000014068fbaf  18ab1b03488b         sbb      byte ptr [rbx - 0x74b7fce5], ch
000000014068fbb5  ca48c1               retf     0xc148
000000014068fbb8  e138                 loope    0x14068fbf2
000000014068fbba  48c1ea08             shr      rdx, 8
000000014068fbbe  480bca               or       rcx, rdx
000000014068fbc1  4903c9               add      rcx, r9
000000014068fbc4  4833c8               xor      rcx, rax
000000014068fbc7  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068fbcc  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068fbd1  e8da58ebff           call     0x1405454b0
000000014068fbd6  488b442428           mov      rax, qword ptr [rsp + 0x28]
000000014068fbdb  488bc8               mov      rcx, rax
000000014068fbde  48c1e021             shl      rax, 0x21
000000014068fbe2  48c1e91f             shr      rcx, 0x1f
000000014068fbe6  480bc8               or       rcx, rax
000000014068fbe9  0f1f8000000000       nop      dword ptr [rax]
000000014068fbf0  80e3ff               and      bl, 0xff
000000014068fbf3  86ed                 xchg     ch, ch
000000014068fbf5  7114                 jno      0x14068fc0b
000000014068fbf7  90                   nop      
000000014068fbf8  90                   nop      
000000014068fbf9  80e8c7               sub      al, 0xc7
000000014068fbfc  53                   push     rbx
000000014068fbfd  6a01                 push     1
000000014068fbff  80e920               sub      cl, 0x20
000000014068fc02  80ea63               sub      dl, 0x63
000000014068fc05  80c3d7               add      bl, 0xd7
000000014068fc08  5a                   pop      rdx
000000014068fc09  81c790710f17         add      edi, 0x170f7190
000000014068fc0f  e82f700000           call     0x140696c43
000000014068fc14  7b44                 jnp      0x14068fc5a
000000014068fc16  80c3ed               add      bl, 0xed
000000014068fc19  58                   pop      rax
000000014068fc1a  81ed027115c7         sub      ebp, 0xc7157102
000000014068fc20  80c2e1               add      dl, 0xe1
000000014068fc23  c6c3ba               mov      bl, 0xba
000000014068fc26  0f80ecdd0000         jo       0x14069da18
000000014068fc2c  81e9c91c2457         sub      ecx, 0x57241cc9
000000014068fc32  0281488b055d         add      al, byte ptr [rcx + 0x5d058b48]
000000014068fc38  b94e0348ba           mov      ecx, 0xba48034e
000000014068fc3d  28a398471a42         sub      byte ptr [rbx + 0x421a4798], ah
000000014068fc43  e201                 loop     0x14068fc46
000000014068fc45  49ba0d1708b33c9e37e1 movabs   r10, 0xe1379e3cb308170d
000000014068fc4f  483388ac000000       xor      rcx, qword ptr [rax + 0xac]
000000014068fc56  4885c9               test     rcx, rcx
000000014068fc59  0f8433020000         je       0x14068fe92
000000014068fc5f  90                   nop      
000000014068fc60  488b7108             mov      rsi, qword ptr [rcx + 8]
000000014068fc64  8b44246c             mov      eax, dword ptr [rsp + 0x6c]
000000014068fc68  4803f2               add      rsi, rdx
000000014068fc6b  8b7c2468             mov      edi, dword ptr [rsp + 0x68]
000000014068fc6f  48c1ce22             ror      rsi, 0x22
000000014068fc73  ffc7                 inc      edi
000000014068fc75  4933f2               xor      rsi, r10
000000014068fc78  8d0c00               lea      ecx, [rax + rax]
000000014068fc7b  48c1ce2b             ror      rsi, 0x2b
000000014068fc7f  d1f9                 sar      ecx, 1
000000014068fc81  3bf9                 cmp      edi, ecx
000000014068fc83  0f8eb1000000         jle      0x14068fd3a
000000014068fc89  85c9                 test     ecx, ecx
000000014068fc8b  740d                 je       0x14068fc9a
000000014068fc8d  8bc1                 mov      eax, ecx
000000014068fc8f  d1f8                 sar      eax, 1
000000014068fc91  03c8                 add      ecx, eax
000000014068fc93  3bcf                 cmp      ecx, edi
000000014068fc95  0f4ccf               cmovl    ecx, edi
000000014068fc98  8bf9                 mov      edi, ecx
000000014068fc9a  8d14fd00000000       lea      edx, [rdi*8]
000000014068fca1  41b801000000         mov      r8d, 1
000000014068fca7  488d0d6a403703       lea      rcx, [rip + 0x337406a]
000000014068fcae  e8dd575901           call     0x141c25490
000000014068fcb3  4885c0               test     rax, rax
000000014068fcb6  418bdf               mov      ebx, r15d
000000014068fcb9  0f45df               cmovne   ebx, edi
000000014068fcbc  7405                 je       0x14068fcc3
000000014068fcbe  418bff               mov      edi, r15d
000000014068fcc1  eb16                 jmp      0x14068fcd9
000000014068fcc3  8b7c246c             mov      edi, dword ptr [rsp + 0x6c]
000000014068fcc7  488b442460           mov      rax, qword ptr [rsp + 0x60]
000000014068fccc  8d1c3f               lea      ebx, [rdi + rdi]
000000014068fccf  c1ef1f               shr      edi, 0x1f
000000014068fcd2  d1fb                 sar      ebx, 1
000000014068fcd4  4885c0               test     rax, rax
000000014068fcd7  7473                 je       0x14068fd4c
000000014068fcd9  448b742468           mov      r14d, dword ptr [rsp + 0x68]
000000014068fcde  488bc8               mov      rcx, rax
000000014068fce1  488b542460           mov      rdx, qword ptr [rsp + 0x60]
000000014068fce6  413bde               cmp      ebx, r14d
000000014068fce9  440f4cf3             cmovl    r14d, ebx
000000014068fced  4d63c6               movsxd   r8, r14d
000000014068fcf0  49c1e003             shl      r8, 3
000000014068fcf4  e8b7058702           call     0x142f002b0
000000014068fcf9  f744246c00000080     test     dword ptr [rsp + 0x6c], 0x80000000
000000014068fd01  4889442438           mov      qword ptr [rsp + 0x38], rax
000000014068fd06  7516                 jne      0x14068fd1e
000000014068fd08  488b542460           mov      rdx, qword ptr [rsp + 0x60]
000000014068fd0d  488d0d04403703       lea      rcx, [rip + 0x3374004]
000000014068fd14  e877a4eeff           call     0x14057a190
000000014068fd19  488b442438           mov      rax, qword ptr [rsp + 0x38]
000000014068fd1e  c1e71f               shl      edi, 0x1f
000000014068fd21  0fbaf31f             btr      ebx, 0x1f
000000014068fd25  0bfb                 or       edi, ebx
000000014068fd27  4489742468           mov      dword ptr [rsp + 0x68], r14d
000000014068fd2c  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
000000014068fd31  897c246c             mov      dword ptr [rsp + 0x6c], edi
000000014068fd35  4889442460           mov      qword ptr [rsp + 0x60], rax
000000014068fd3a  48634c2468           movsxd   rcx, dword ptr [rsp + 0x68]
000000014068fd3f  488b442460           mov      rax, qword ptr [rsp + 0x60]
000000014068fd44  488934c8             mov      qword ptr [rax + rcx*8], rsi
000000014068fd48  ff442468             inc      dword ptr [rsp + 0x68]
000000014068fd4c  488b542448           mov      rdx, qword ptr [rsp + 0x48]
000000014068fd51  443b6a08             cmp      r13d, dword ptr [rdx + 8]
000000014068fd55  751c                 jne      0x14068fd73
000000014068fd57  453b6608             cmp      r12d, dword ptr [r14 + 8]
000000014068fd5b  0f8431010000         je       0x14068fe92
000000014068fd61  498b06               mov      rax, qword ptr [r14]
000000014068fd64  4963cc               movsxd   rcx, r12d
000000014068fd67  41ffc4               inc      r12d
000000014068fd6a  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
000000014068fd6e  e902010000           jmp      0x14068fe75
000000014068fd73  488b02               mov      rax, qword ptr [rdx]
000000014068fd76  4963cd               movsxd   rcx, r13d
000000014068fd79  41ffc5               inc      r13d
000000014068fd7c  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068fd80  48b8a9ff70a0157139ba movabs   rax, 0xba397115a070ffa9
000000014068fd8a  4833d0               xor      rdx, rax
000000014068fd8d  48b8891a91c7a9aa9440 movabs   rax, 0x4094aaa9c7911a89
000000014068fd97  4803d0               add      rdx, rax
000000014068fd9a  660f1f440000         nop      word ptr [rax + rax]
000000014068fda0  84f1                 test     cl, dh
000000014068fda2  c0f800               sar      al, 0
000000014068fda5  7111                 jno      0x14068fdb8
000000014068fda7  f6de                 neg      dh
000000014068fda9  83c2e5               add      edx, -0x1b
000000014068fdac  0f31                 rdtsc    
000000014068fdae  80efd9               sub      bh, 0xd9
000000014068fdb1  59                   pop      rcx
000000014068fdb2  7361                 jae      0x14068fe15
000000014068fdb4  81c247537122         add      edx, 0x22715347
000000014068fdba  0f8b720c0100         jnp      0x1406a0a32
000000014068fdc0  709f                 jo       0x14068fd61
000000014068fdc2  c7c7b8fa8bb7         mov      edi, 0xb78bfab8
000000014068fdc8  81c3274b0bd7         add      ebx, 0xd70b4b27
000000014068fdce  55                   push     rbp
000000014068fdcf  80eeba               sub      dh, 0xba
000000014068fdd2  7f6e                 jg       0x14068fe42
000000014068fdd4  0f868b540000         jbe      0x140695265
000000014068fdda  8796488bca48         xchg     dword ptr [rsi + 0x48ca8b48], edx
000000014068fde0  b838dd47fa           mov      eax, 0xfa47dd38
000000014068fde5  90                   nop      
000000014068fde6  a9191148c1           test     eax, 0xc1481119
000000014068fdeb  e138                 loope    0x14068fe25
000000014068fded  48c1ea08             shr      rdx, 8
000000014068fdf1  480bca               or       rcx, rdx
000000014068fdf4  4803c8               add      rcx, rax
000000014068fdf7  0fb605cda81b03       movzx    eax, byte ptr [rip + 0x31ba8cd]
000000014068fdfe  4833c8               xor      rcx, rax
000000014068fe01  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068fe06  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068fe0b  e8a056ebff           call     0x1405454b0
000000014068fe10  488b442428           mov      rax, qword ptr [rsp + 0x28]
000000014068fe15  488bc8               mov      rcx, rax
000000014068fe18  48c1e021             shl      rax, 0x21
000000014068fe1c  48c1e91f             shr      rcx, 0x1f
000000014068fe20  480bc8               or       rcx, rax
000000014068fe23  a83d                 test     al, 0x3d
000000014068fe25  8ac0                 mov      al, al
000000014068fe27  7137                 jno      0x14068fe60
000000014068fe29  90                   nop      
000000014068fe2a  90                   nop      
000000014068fe2b  83c759               add      edi, 0x59
000000014068fe2e  0f8ea6900100         jle      0x1406a8eda
000000014068fe34  80eb6d               sub      bl, 0x6d
000000014068fe37  83c09b               add      eax, -0x65
000000014068fe3a  81efe443f5f7         sub      edi, 0xf7f543e4
000000014068fe40  83c158               add      ecx, 0x58
000000014068fe43  0f824da40100         jb       0x1406aa296
000000014068fe49  721b                 jb       0x14068fe66
000000014068fe4b  83c098               add      eax, -0x68
000000014068fe4e  0f877aa90000         ja       0x14069a7ce
000000014068fe54  e85b910100           call     0x1406a8fb4
000000014068fe59  c7c577a36fba         mov      ebp, 0xba6fa377
000000014068fe5f  e871050000           call     0x1406903d5
000000014068fe64  198c25488b052a       sbb      dword ptr [rbp + riz + 0x2a058b48], ecx
000000014068fe6b  b74e                 mov      bh, 0x4e
000000014068fe6d  034833               add      ecx, dword ptr [rax + 0x33]
000000014068fe70  88ac00000048ba       mov      byte ptr [rax + rax - 0x45b80000], ch
000000014068fe77  28a398471a42         sub      byte ptr [rbx + 0x421a4798], ah
000000014068fe7d  e201                 loop     0x14068fe80
000000014068fe7f  49ba0d1708b33c9e37e1 movabs   r10, 0xe1379e3cb308170d
000000014068fe89  4885c9               test     rcx, rcx
000000014068fe8c  0f85cefdffff         jne      0x14068fc60
000000014068fe92  44397c2468           cmp      dword ptr [rsp + 0x68], r15d
000000014068fe97  0f8e8a020000         jle      0x140690127
000000014068fe9d  448b642430           mov      r12d, dword ptr [rsp + 0x30]
000000014068fea2  4d8bf7               mov      r14, r15
000000014068fea5  48be3333333333333333 movabs   rsi, 0x3333333333333333
000000014068feaf  49bd070000000080ffff movabs   r13, 0xffff800000000007
000000014068feb9  0f1f8000000000       nop      dword ptr [rax]
000000014068fec0  488b442460           mov      rax, qword ptr [rsp + 0x60]
000000014068fec5  4c8d4c2430           lea      r9, [rsp + 0x30]
000000014068feca  4c8d442428           lea      r8, [rsp + 0x28]
000000014068fecf  488d542440           lea      rdx, [rsp + 0x40]
000000014068fed4  488d4c2448           lea      rcx, [rsp + 0x48]
000000014068fed9  498b1c06             mov      rbx, qword ptr [r14 + rax]
000000014068fedd  e86ed95c00           call     0x140c5d850
000000014068fee2  448b442430           mov      r8d, dword ptr [rsp + 0x30]
000000014068fee7  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
000000014068feeb  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068fef3  488bfa               mov      rdi, rdx
000000014068fef6  4823542440           and      rdx, qword ptr [rsp + 0x40]
000000014068fefb  48237c2448           and      rdi, qword ptr [rsp + 0x48]
000000014068ff00  488bc2               mov      rax, rdx
000000014068ff03  48d1e8               shr      rax, 1
000000014068ff06  48d3ef               shr      rdi, cl
000000014068ff09  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068ff13  4823c1               and      rax, rcx
000000014068ff16  482bd0               sub      rdx, rax
000000014068ff19  488bc2               mov      rax, rdx
000000014068ff1c  4823d6               and      rdx, rsi
000000014068ff1f  48c1e802             shr      rax, 2
000000014068ff23  4823c6               and      rax, rsi
000000014068ff26  4803c2               add      rax, rdx
000000014068ff29  488bc8               mov      rcx, rax
000000014068ff2c  48c1e904             shr      rcx, 4
000000014068ff30  4803c8               add      rcx, rax
000000014068ff33  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068ff3d  4823c8               and      rcx, rax
000000014068ff40  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068ff4a  480fafc8             imul     rcx, rax
000000014068ff4e  420fb6840330010000   movzx    eax, byte ptr [rbx + r8 + 0x130]
000000014068ff57  48c1e938             shr      rcx, 0x38
000000014068ff5b  4803c8               add      rcx, rax
000000014068ff5e  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068ff65  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068ff69  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068ff73  48c1ca38             ror      rdx, 0x38
000000014068ff77  488d4c2438           lea      rcx, [rsp + 0x38]
000000014068ff7c  4803d0               add      rdx, rax
000000014068ff7f  488b0512b64e03       mov      rax, qword ptr [rip + 0x34eb612]
000000014068ff86  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068ff8d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068ff97  4833d0               xor      rdx, rax
000000014068ff9a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068ffa4  482bd0               sub      rdx, rax
000000014068ffa7  0fb60545a11b03       movzx    eax, byte ptr [rip + 0x31ba145]
000000014068ffae  4833d0               xor      rdx, rax
000000014068ffb1  4889542438           mov      qword ptr [rsp + 0x38], rdx
000000014068ffb6  e88554ebff           call     0x140545440
000000014068ffbb  0f1f440000           nop      dword ptr [rax + rax]
000000014068ffc0  7b36                 jnp      0x14068fff8
000000014068ffc2  86ff                 xchg     bh, bh
000000014068ffc4  7a0d                 jp       0x14068ffd3
000000014068ffc6  6690                 nop      
000000014068ffc8  6690                 nop      
000000014068ffca  c6c5a3               mov      ch, 0xa3
000000014068ffcd  5e                   pop      rsi
000000014068ffce  80ef1a               sub      bh, 0x1a
000000014068ffd1  81ea86e47a0e         sub      edx, 0xe7ae486
000000014068ffd7  c7c1af064c55         mov      ecx, 0x554c06af
000000014068ffdd  81eb85a571aa         sub      ebx, 0xaa71a585
000000014068ffe3  5e                   pop      rsi
000000014068ffe4  e87a140100           call     0x1406a1463
000000014068ffe9  80eba4               sub      bl, 0xa4
000000014068ffec  80c338               add      bl, 0x38
000000014068ffef  80c339               add      bl, 0x39
000000014068fff2  83c5ff               add      ebp, -1
000000014068fff5  81b3b27b012d488b4424 xor      dword ptr [rbx + 0x2d017bb2], 0x24448b48
000000014068ffff  38f7                 cmp      bh, dh
0000000140690001  df488b               fisttp   word ptr [rax - 0x75]
0000000140690004  d848c1               fmul     dword ptr [rax - 0x3f]
0000000140690007  e81548c1e3           call     0x1242a4821
000000014069000c  2b480b               sub      ecx, dword ptr [rax + 0xb]
000000014069000f  d84863               fmul     dword ptr [rax + 0x63]
0000000140690012  c7                   .byte    0xc7
0000000140690013  4823d8               and      rbx, rax
0000000140690016  0f84f9000000         je       0x140690115
000000014069001c  8d83e1000000         lea      eax, [rbx + 0xe1]
0000000140690022  8bc8                 mov      ecx, eax
0000000140690024  c1e910               shr      ecx, 0x10
0000000140690027  33c8                 xor      ecx, eax
0000000140690029  69c16bcaeb85         imul     eax, ecx, 0x85ebca6b
000000014069002f  8bc8                 mov      ecx, eax
0000000140690031  c1e90d               shr      ecx, 0xd
0000000140690034  33c8                 xor      ecx, eax
0000000140690036  69c135aeb2c2         imul     eax, ecx, 0xc2b2ae35
000000014069003c  8bc8                 mov      ecx, eax
000000014069003e  c1e910               shr      ecx, 0x10
0000000140690041  33c8                 xor      ecx, eax
0000000140690043  b89f11e019           mov      eax, 0x19e0119f
0000000140690048  4103cc               add      ecx, r12d
000000014069004b  f7e1                 mul      ecx
000000014069004d  8bc1                 mov      eax, ecx
000000014069004f  2bc2                 sub      eax, edx
0000000140690051  d1e8                 shr      eax, 1
0000000140690053  03c2                 add      eax, edx
0000000140690055  c1e80c               shr      eax, 0xc
0000000140690058  69c0101d0000         imul     eax, eax, 0x1d10
000000014069005e  3bc8                 cmp      ecx, eax
0000000140690060  0f85af000000         jne      0x140690115
0000000140690066  488b7b08             mov      rdi, qword ptr [rbx + 8]
000000014069006a  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140690074  4803f8               add      rdi, rax
0000000140690077  b9e8000000           mov      ecx, 0xe8
000000014069007c  48c1cf22             ror      rdi, 0x22
0000000140690080  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014069008a  4833f8               xor      rdi, rax
000000014069008d  48c1cf2b             ror      rdi, 0x2b
0000000140690091  e8da59ecff           call     0x140555a70
0000000140690096  488bd3               mov      rdx, rbx
0000000140690099  488bc8               mov      rcx, rax
000000014069009c  488bf0               mov      rsi, rax
000000014069009f  e8cc240000           call     0x140692570
00000001406900a4  4889742450           mov      qword ptr [rsp + 0x50], rsi
00000001406900a9  c644245800           mov      byte ptr [rsp + 0x58], 0
00000001406900ae  4c852e               test     qword ptr [rsi], r13
00000001406900b1  740d                 je       0x1406900c0
00000001406900b3  488bce               mov      rcx, rsi
00000001406900b6  e86542ebff           call     0x140544320
00000001406900bb  c644245801           mov      byte ptr [rsp + 0x58], 1
00000001406900c0  488b06               mov      rax, qword ptr [rsi]
00000001406900c3  488bce               mov      rcx, rsi
00000001406900c6  ff5008               call     qword ptr [rax + 8]
00000001406900c9  488d4c2450           lea      rcx, [rsp + 0x50]
00000001406900ce  e81d85ebff           call     0x1405485f0
00000001406900d3  4c8bc6               mov      r8, rsi
00000001406900d6  488bd7               mov      rdx, rdi
00000001406900d9  488bcb               mov      rcx, rbx
00000001406900dc  e87fceecff           call     0x14055cf60
00000001406900e1  488bd3               mov      rdx, rbx
00000001406900e4  488bce               mov      rcx, rsi
00000001406900e7  e8a4000000           call     0x140690190
00000001406900ec  4c852b               test     qword ptr [rbx], r13
00000001406900ef  7408                 je       0x1406900f9
00000001406900f1  488bcb               mov      rcx, rbx
00000001406900f4  e82742ebff           call     0x140544320
00000001406900f9  488b03               mov      rax, qword ptr [rbx]
00000001406900fc  33d2                 xor      edx, edx
00000001406900fe  488bcb               mov      rcx, rbx
0000000140690101  ff10                 call     qword ptr [rax]
0000000140690103  488bcb               mov      rcx, rbx
0000000140690106  e8851e5201           call     0x141bb1f90
000000014069010b  48be3333333333333333 movabs   rsi, 0x3333333333333333
0000000140690115  41ffc7               inc      r15d
0000000140690118  4983c608             add      r14, 8
000000014069011c  443b7c2468           cmp      r15d, dword ptr [rsp + 0x68]
0000000140690121  0f8c99fdffff         jl       0x14068fec0
0000000140690127  488b542460           mov      rdx, qword ptr [rsp + 0x60]
000000014069012c  4c8bbc2440010000     mov      r15, qword ptr [rsp + 0x140]
0000000140690134  4c8bac2450010000     mov      r13, qword ptr [rsp + 0x150]
000000014069013c  4885d2               test     rdx, rdx
000000014069013f  7416                 je       0x140690157
0000000140690141  f744246c00000080     test     dword ptr [rsp + 0x6c], 0x80000000
0000000140690149  750c                 jne      0x140690157
000000014069014b  488d0dc63b3703       lea      rcx, [rip + 0x3373bc6]
0000000140690152  e839a0eeff           call     0x14057a190
0000000140690157  4c8ba42480010000     mov      r12, qword ptr [rsp + 0x180]
000000014069015f  488bb42478010000     mov      rsi, qword ptr [rsp + 0x178]
0000000140690167  488b9c2470010000     mov      rbx, qword ptr [rsp + 0x170]
000000014069016f  4c8bb42448010000     mov      r14, qword ptr [rsp + 0x148]
0000000140690177  488b4d30             mov      rcx, qword ptr [rbp + 0x30]
000000014069017b  4833cc               xor      rcx, rsp
000000014069017e  e8bd5b0302           call     0x1426c5d40
0000000140690183  4881c458010000       add      rsp, 0x158
000000014069018a  5f                   pop      rdi
000000014069018b  5d                   pop      rbp
000000014069018c  c3                   ret      
000000014069018d  cc                   int3     
000000014069018e  cc                   int3     
000000014069018f  cc                   int3     
0000000140690190  488bc4               mov      rax, rsp
0000000140690193  53                   push     rbx
0000000140690194  55                   push     rbp
0000000140690195  56                   push     rsi
0000000140690196  57                   push     rdi
0000000140690197  4154                 push     r12
0000000140690199  4155                 push     r13
000000014069019b  4156                 push     r14
000000014069019d  4157                 push     r15
000000014069019f  4883ec38             sub      rsp, 0x38
00000001406901a3  488b5908             mov      rbx, qword ptr [rcx + 8]
00000001406901a7  4c8d4808             lea      r9, [rax + 8]
00000001406901ab  488bea               mov      rbp, rdx
00000001406901ae  4c8d4010             lea      r8, [rax + 0x10]
00000001406901b2  488bf9               mov      rdi, rcx
00000001406901b5  488d50a8             lea      rdx, [rax - 0x58]
00000001406901b9  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
00000001406901c3  488d4820             lea      rcx, [rax + 0x20]
00000001406901c7  4903df               add      rbx, r15
00000001406901ca  49bc0d1708b33c9e37e1 movabs   r12, 0xe1379e3cb308170d
00000001406901d4  48c1cb22             ror      rbx, 0x22
00000001406901d8  4933dc               xor      rbx, r12
00000001406901db  48c1cb2b             ror      rbx, 0x2b
00000001406901df  e85cbc0f00           call     0x14078be40
00000001406901e4  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
00000001406901ec  49be3333333333333333 movabs   r14, 0x3333333333333333
00000001406901f6  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
00000001406901fd  49bd5555555555555555 movabs   r13, 0x5555555555555555
0000000140690207  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014069020f  488bf2               mov      rsi, rdx
0000000140690212  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000140690217  4823b42498000000     and      rsi, qword ptr [rsp + 0x98]
000000014069021f  488bc2               mov      rax, rdx
0000000140690222  48d1e8               shr      rax, 1
0000000140690225  4923c5               and      rax, r13
0000000140690228  48d3ee               shr      rsi, cl
000000014069022b  482bd0               sub      rdx, rax
000000014069022e  488bc2               mov      rax, rdx
0000000140690231  4923d6               and      rdx, r14
0000000140690234  48c1e802             shr      rax, 2
0000000140690238  4923c6               and      rax, r14
000000014069023b  4803c2               add      rax, rdx
000000014069023e  488bc8               mov      rcx, rax
0000000140690241  48c1e904             shr      rcx, 4
0000000140690245  4803c8               add      rcx, rax
0000000140690248  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140690252  4823c8               and      rcx, rax
0000000140690255  48b80101010101010101 movabs   rax, 0x101010101010101
000000014069025f  480fafc8             imul     rcx, rax
0000000140690263  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014069026c  48c1e938             shr      rcx, 0x38
0000000140690270  4803c8               add      rcx, rax
0000000140690273  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014069027a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014069027e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140690288  48c1ca38             ror      rdx, 0x38
000000014069028c  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000140690294  4803d0               add      rdx, rax
0000000140690297  488b05fab24e03       mov      rax, qword ptr [rip + 0x34eb2fa]
000000014069029e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
00000001406902a5  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
00000001406902af  4833d0               xor      rdx, rax
00000001406902b2  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
00000001406902bc  482bd0               sub      rdx, rax
00000001406902bf  0fb6052d9e1b03       movzx    eax, byte ptr [rip + 0x31b9e2d]
00000001406902c6  4833d0               xor      rdx, rax
00000001406902c9  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
00000001406902d1  e86a51ebff           call     0x140545440
00000001406902d6  66660f1f840000000000 nop      word ptr [rax + rax]
00000001406902e0  7129                 jno      0x14069030b
00000001406902e2  c0ec00               shr      ah, 0
00000001406902e5  8ad2                 mov      dl, dl
00000001406902e7  702c                 jo       0x140690315
00000001406902e9  6690                 nop      
00000001406902eb  6690                 nop      
00000001406902ed  c7c7767c7128         mov      edi, 0x28717c76
00000001406902f3  80efdb               sub      bh, 0xdb
00000001406902f6  e84e690100           call     0x1406a6c49
00000001406902fb  e8892b0100           call     0x1406a2e89
0000000140690300  0f8171ed0100         jno      0x1406af077
0000000140690306  c6c108               mov      cl, 8
0000000140690309  0f8671f50000         jbe      0x14069f880
000000014069030f  729c                 jb       0x1406902ad
0000000140690311  55                   push     rbp
0000000140690312  6834627004           push     0x4706234
0000000140690317  c09131e4488b84       rcl      byte ptr [rcx - 0x74b71bcf], 0x84
000000014069031e  2490                 and      al, 0x90
0000000140690320  0000                 add      byte ptr [rax], al
0000000140690322  00f7                 add      bh, dh
0000000140690324  de488b               fimul    word ptr [rax - 0x75]
0000000140690327  c848c1e8             enter    -0x3eb8, -0x18
000000014069032b  1548c1e12b           adc      eax, 0x2be1c148
0000000140690330  480bc8               or       rcx, rax
0000000140690333  4863c6               movsxd   rax, esi
0000000140690336  4823c8               and      rcx, rax
0000000140690339  740a                 je       0x140690345
000000014069033b  48396920             cmp      qword ptr [rcx + 0x20], rbp
000000014069033f  7504                 jne      0x140690345
0000000140690341  48897920             mov      qword ptr [rcx + 0x20], rdi
0000000140690345  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140690349  4c8d8c2480000000     lea      r9, [rsp + 0x80]
0000000140690351  4903df               add      rbx, r15
0000000140690354  4c8d842488000000     lea      r8, [rsp + 0x88]
000000014069035c  48c1cb22             ror      rbx, 0x22
0000000140690360  488d542420           lea      rdx, [rsp + 0x20]
0000000140690365  4933dc               xor      rbx, r12
0000000140690368  488d8c2498000000     lea      rcx, [rsp + 0x98]
0000000140690370  48c1cb2b             ror      rbx, 0x2b
0000000140690374  e8270c5c00           call     0x140c50fa0
0000000140690379  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
0000000140690381  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
0000000140690388  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140690390  488bf2               mov      rsi, rdx
0000000140690393  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000140690398  4823b42498000000     and      rsi, qword ptr [rsp + 0x98]
00000001406903a0  488bc2               mov      rax, rdx
00000001406903a3  48d1e8               shr      rax, 1
00000001406903a6  4923c5               and      rax, r13
00000001406903a9  48d3ee               shr      rsi, cl
00000001406903ac  482bd0               sub      rdx, rax
00000001406903af  488bc2               mov      rax, rdx
00000001406903b2  4923d6               and      rdx, r14
00000001406903b5  48c1e802             shr      rax, 2
00000001406903b9  4923c6               and      rax, r14
00000001406903bc  4803c2               add      rax, rdx
00000001406903bf  488bc8               mov      rcx, rax
00000001406903c2  48c1e904             shr      rcx, 4
00000001406903c6  4803c8               add      rcx, rax
00000001406903c9  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
00000001406903d3  4823c8               and      rcx, rax
00000001406903d6  48b80101010101010101 movabs   rax, 0x101010101010101
00000001406903e0  480fafc8             imul     rcx, rax
00000001406903e4  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
00000001406903ed  48c1e938             shr      rcx, 0x38
00000001406903f1  4803c8               add      rcx, rax
00000001406903f4  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
00000001406903fb  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001406903ff  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140690409  48c1ca38             ror      rdx, 0x38
000000014069040d  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000140690415  4803d0               add      rdx, rax
0000000140690418  488b0579b14e03       mov      rax, qword ptr [rip + 0x34eb179]
000000014069041f  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140690426  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140690430  4833d0               xor      rdx, rax
0000000140690433  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014069043d  482bd0               sub      rdx, rax
0000000140690440  0fb605ac9c1b03       movzx    eax, byte ptr [rip + 0x31b9cac]
0000000140690447  4833d0               xor      rdx, rax
000000014069044a  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
0000000140690452  e8e94febff           call     0x140545440
0000000140690457  660f1f840000000000   nop      word ptr [rax + rax]
0000000140690460  7330                 jae      0x140690492
0000000140690462  8ad2                 mov      dl, dl
0000000140690464  7205                 jb       0x14069046b
0000000140690466  80c71d               add      bh, 0x1d
0000000140690469  81c5722e68d9         add      ebp, 0xd9682e72
000000014069046f  80c2c5               add      dl, 0xc5
0000000140690472  0f31                 rdtsc    
0000000140690474  81e9e94544b9         sub      ecx, 0xb94445e9
000000014069047a  83c119               add      ecx, 0x19
000000014069047d  75d2                 jne      0x140690451
000000014069047f  681625b9eb           push     -0x1446daea
0000000140690484  0f31                 rdtsc    
0000000140690486  7d1f                 jge      0x1406904a7
0000000140690488  0f31                 rdtsc    
000000014069048a  81ef654fcd4e         sub      edi, 0x4ecd4f65
0000000140690490  81c17307d9b2         add      ecx, 0xb2d90773
0000000140690496  4881bdf6fe488b84249000 cmp      qword ptr [rbp - 0x74b7010a], 0x902484
00000001406904a1  0000                 add      byte ptr [rax], al
00000001406904a3  f7de                 neg      esi
00000001406904a5  488bc8               mov      rcx, rax
00000001406904a8  48c1e815             shr      rax, 0x15
00000001406904ac  48c1e12b             shl      rcx, 0x2b
00000001406904b0  480bc8               or       rcx, rax
00000001406904b3  4863c6               movsxd   rax, esi
00000001406904b6  4823c8               and      rcx, rax
00000001406904b9  7404                 je       0x1406904bf
00000001406904bb  48897968             mov      qword ptr [rcx + 0x68], rdi
00000001406904bf  4533db               xor      r11d, r11d
00000001406904c2  4c8d5518             lea      r10, [rbp + 0x18]
00000001406904c6  44395f28             cmp      dword ptr [rdi + 0x28], r11d
00000001406904ca  7e4c                 jle      0x140690518
00000001406904cc  4533c9               xor      r9d, r9d
00000001406904cf  90                   nop      
00000001406904d0  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001406904d4  33d2                 xor      edx, edx
00000001406904d6  4a8b0c08             mov      rcx, qword ptr [rax + r9]
00000001406904da  395120               cmp      dword ptr [rcx + 0x20], edx
00000001406904dd  7e2c                 jle      0x14069050b
00000001406904df  4533c0               xor      r8d, r8d
00000001406904e2  498b0c01             mov      rcx, qword ptr [r9 + rax]
00000001406904e6  488b4918             mov      rcx, qword ptr [rcx + 0x18]
00000001406904ea  4e391401             cmp      qword ptr [rcx + r8], r10
00000001406904ee  7508                 jne      0x1406904f8
00000001406904f0  488d4718             lea      rax, [rdi + 0x18]
00000001406904f4  4a890401             mov      qword ptr [rcx + r8], rax
00000001406904f8  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001406904fc  ffc2                 inc      edx
00000001406904fe  4983c010             add      r8, 0x10
0000000140690502  4a8b0c08             mov      rcx, qword ptr [rax + r9]
0000000140690506  3b5120               cmp      edx, dword ptr [rcx + 0x20]
0000000140690509  7cd7                 jl       0x1406904e2
000000014069050b  41ffc3               inc      r11d
000000014069050e  4983c108             add      r9, 8
0000000140690512  443b5f28             cmp      r11d, dword ptr [rdi + 0x28]
0000000140690516  7cb8                 jl       0x1406904d0
0000000140690518  4883c438             add      rsp, 0x38
000000014069051c  415f                 pop      r15
000000014069051e  415e                 pop      r14
0000000140690520  415d                 pop      r13
0000000140690522  415c                 pop      r12
0000000140690524  5f                   pop      rdi
0000000140690525  5e                   pop      rsi
0000000140690526  5d                   pop      rbp
0000000140690527  5b                   pop      rbx
0000000140690528  c3                   ret      
0000000140690529  cc                   int3     
000000014069052a  cc                   int3     
000000014069052b  cc                   int3     
000000014069052c  cc                   int3     
000000014069052d  cc                   int3     
000000014069052e  cc                   int3     
000000014069052f  cc                   int3     
0000000140690530  4883ec28             sub      rsp, 0x28
0000000140690534  4533c0               xor      r8d, r8d
0000000140690537  ba01000000           mov      edx, 1
000000014069053c  48b94cb01f5be51cc277 movabs   rcx, 0x77c21ce55b1fb04c
0000000140690546  e845d8eaff           call     0x14053dd90
000000014069054b  48b935ec861264cb6fe3 movabs   rcx, 0xe36fcb641286ec35
0000000140690555  4833c1               xor      rax, rcx
0000000140690558  4889442430           mov      qword ptr [rsp + 0x30], rax
000000014069055d  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000140690562  4883c428             add      rsp, 0x28
0000000140690566  c3                   ret      
