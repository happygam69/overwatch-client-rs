; 0x14068c5e0..0x14068ca84 linear .pdata disassembly
000000014068c5e0  4055                 push     rbp
000000014068c5e2  56                   push     rsi
000000014068c5e3  57                   push     rdi
000000014068c5e4  488d6c24b9           lea      rbp, [rsp - 0x47]
000000014068c5e9  4881eca0000000       sub      rsp, 0xa0
000000014068c5f0  488bca               mov      rcx, rdx
000000014068c5f3  488bf2               mov      rsi, rdx
000000014068c5f6  e865a10f00           call     0x140786760
000000014068c5fb  488bce               mov      rcx, rsi
000000014068c5fe  488bf8               mov      rdi, rax
000000014068c601  e85a9d0f00           call     0x140786360
000000014068c606  4885ff               test     rdi, rdi
000000014068c609  0f846a040000         je       0x14068ca79
000000014068c60f  483bf8               cmp      rdi, rax
000000014068c612  0f8461040000         je       0x14068ca79
000000014068c618  48899c24c0000000     mov      qword ptr [rsp + 0xc0], rbx
000000014068c620  4c8d4d77             lea      r9, [rbp + 0x77]
000000014068c624  4c89a42498000000     mov      qword ptr [rsp + 0x98], r12
000000014068c62c  4c8d457f             lea      r8, [rbp + 0x7f]
000000014068c630  4c89ac2490000000     mov      qword ptr [rsp + 0x90], r13
000000014068c638  488d55e7             lea      rdx, [rbp - 0x19]
000000014068c63c  488d4ddf             lea      rcx, [rbp - 0x21]
000000014068c640  4c89bc2480000000     mov      qword ptr [rsp + 0x80], r15
000000014068c648  e833ed5e00           call     0x140c7b380
000000014068c64d  448b4577             mov      r8d, dword ptr [rbp + 0x77]
000000014068c651  49bf3333333333333333 movabs   r15, 0x3333333333333333
000000014068c65b  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
000000014068c65e  49bc5555555555555555 movabs   r12, 0x5555555555555555
000000014068c668  49bd0f0f0f0f0f0f0f0f movabs   r13, 0xf0f0f0f0f0f0f0f
000000014068c672  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014068c67a  488bda               mov      rbx, rdx
000000014068c67d  482355e7             and      rdx, qword ptr [rbp - 0x19]
000000014068c681  48235ddf             and      rbx, qword ptr [rbp - 0x21]
000000014068c685  488bc2               mov      rax, rdx
000000014068c688  48d1e8               shr      rax, 1
000000014068c68b  4923c4               and      rax, r12
000000014068c68e  48d3eb               shr      rbx, cl
000000014068c691  482bd0               sub      rdx, rax
000000014068c694  488bc2               mov      rax, rdx
000000014068c697  4923d7               and      rdx, r15
000000014068c69a  48c1e802             shr      rax, 2
000000014068c69e  4923c7               and      rax, r15
000000014068c6a1  4803c2               add      rax, rdx
000000014068c6a4  488bc8               mov      rcx, rax
000000014068c6a7  48c1e904             shr      rcx, 4
000000014068c6ab  4803c8               add      rcx, rax
000000014068c6ae  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068c6b8  4923cd               and      rcx, r13
000000014068c6bb  480fafc8             imul     rcx, rax
000000014068c6bf  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014068c6c8  48c1e938             shr      rcx, 0x38
000000014068c6cc  4803c8               add      rcx, rax
000000014068c6cf  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014068c6d6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068c6da  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068c6e4  48c1ca38             ror      rdx, 0x38
000000014068c6e8  488d4dd7             lea      rcx, [rbp - 0x29]
000000014068c6ec  4803d0               add      rdx, rax
000000014068c6ef  488b05a2ce4e03       mov      rax, qword ptr [rip + 0x34ecea2]
000000014068c6f6  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068c6fd  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068c707  4833d0               xor      rdx, rax
000000014068c70a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068c714  482bd0               sub      rdx, rax
000000014068c717  0fb605d5b91b03       movzx    eax, byte ptr [rip + 0x31bb9d5]
000000014068c71e  4833d0               xor      rdx, rax
000000014068c721  488955d7             mov      qword ptr [rbp - 0x29], rdx
000000014068c725  e8166debff           call     0x140543440
000000014068c72a  660f1f440000         nop      word ptr [rax + rax]
000000014068c730  f9                   stc      
000000014068c731  86c0                 xchg     al, al
000000014068c733  7634                 jbe      0x14068c769
000000014068c735  90                   nop      
000000014068c736  90                   nop      
000000014068c737  80edf2               sub      ch, 0xf2
000000014068c73a  83c217               add      edx, 0x17
000000014068c73d  0f31                 rdtsc    
000000014068c73f  83c7f5               add      edi, -0xb
000000014068c742  0f8390640000         jae      0x140692bd8
000000014068c748  0f31                 rdtsc    
000000014068c74a  81eee5b4a080         sub      esi, 0x80a0b4e5
000000014068c750  7bfb                 jnp      0x14068c74d
000000014068c752  c6c553               mov      ch, 0x53
000000014068c755  c7c705d39307         mov      edi, 0x793d305
000000014068c75b  80ed00               sub      ch, 0
000000014068c75e  81c2666020ff         add      edx, 0xff206066
000000014068c764  f6b89a2ef676         idiv     byte ptr [rax + 0x76f62e9a]
000000014068c76a  00488b               add      byte ptr [rax - 0x75], cl
000000014068c76d  45d7                 xlatb    
000000014068c76f  f7db                 neg      ebx
000000014068c771  488bc8               mov      rcx, rax
000000014068c774  48c1e815             shr      rax, 0x15
000000014068c778  48c1e12b             shl      rcx, 0x2b
000000014068c77c  480bc8               or       rcx, rax
000000014068c77f  4863c3               movsxd   rax, ebx
000000014068c782  4885c8               test     rax, rcx
000000014068c785  0f84ce020000         je       0x14068ca59
000000014068c78b  4c89b42488000000     mov      qword ptr [rsp + 0x88], r14
000000014068c793  4c8d4d77             lea      r9, [rbp + 0x77]
000000014068c797  4c8d457f             lea      r8, [rbp + 0x7f]
000000014068c79b  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
000000014068c7a0  488d55df             lea      rdx, [rbp - 0x21]
000000014068c7a4  488d4de7             lea      rcx, [rbp - 0x19]
000000014068c7a8  e8d3eb5e00           call     0x140c7b380
000000014068c7ad  448b4577             mov      r8d, dword ptr [rbp + 0x77]
000000014068c7b1  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
000000014068c7b4  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014068c7bc  4c8bf2               mov      r14, rdx
000000014068c7bf  482355df             and      rdx, qword ptr [rbp - 0x21]
000000014068c7c3  4c2375e7             and      r14, qword ptr [rbp - 0x19]
000000014068c7c7  488bc2               mov      rax, rdx
000000014068c7ca  48d1e8               shr      rax, 1
000000014068c7cd  4923c4               and      rax, r12
000000014068c7d0  49d3ee               shr      r14, cl
000000014068c7d3  482bd0               sub      rdx, rax
000000014068c7d6  488bc2               mov      rax, rdx
000000014068c7d9  4923d7               and      rdx, r15
000000014068c7dc  48c1e802             shr      rax, 2
000000014068c7e0  4923c7               and      rax, r15
000000014068c7e3  4803c2               add      rax, rdx
000000014068c7e6  488bc8               mov      rcx, rax
000000014068c7e9  48c1e904             shr      rcx, 4
000000014068c7ed  4803c8               add      rcx, rax
000000014068c7f0  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068c7fa  4923cd               and      rcx, r13
000000014068c7fd  480fafc8             imul     rcx, rax
000000014068c801  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014068c80a  48c1e938             shr      rcx, 0x38
000000014068c80e  4803c8               add      rcx, rax
000000014068c811  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014068c818  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068c81c  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068c826  48c1ca38             ror      rdx, 0x38
000000014068c82a  488d4dd7             lea      rcx, [rbp - 0x29]
000000014068c82e  4803d0               add      rdx, rax
000000014068c831  488b0560cd4e03       mov      rax, qword ptr [rip + 0x34ecd60]
000000014068c838  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068c83f  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068c849  4833d0               xor      rdx, rax
000000014068c84c  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068c856  482bd0               sub      rdx, rax
000000014068c859  0fb60593b81b03       movzx    eax, byte ptr [rip + 0x31bb893]
000000014068c860  4833d0               xor      rdx, rax
000000014068c863  488955d7             mov      qword ptr [rbp - 0x29], rdx
000000014068c867  e8d46bebff           call     0x140543440
000000014068c86c  0f1f4000             nop      dword ptr [rax]
000000014068c870  80e2ff               and      dl, 0xff
000000014068c873  86c9                 xchg     cl, cl
000000014068c875  7134                 jno      0x14068c8ab
000000014068c877  90                   nop      
000000014068c878  90                   nop      
000000014068c879  6a0b                 push     0xb
000000014068c87b  f6dd                 neg      ch
000000014068c87d  80c5cb               add      ch, 0xcb
000000014068c880  7e9c                 jle      0x14068c81e
000000014068c882  80e88a               sub      al, 0x8a
000000014068c885  c6c2a9               mov      dl, 0xa9
000000014068c888  c7c2107b36a6         mov      edx, 0xa6367b10
000000014068c88e  68e31e6a46           push     0x466a1ee3
000000014068c893  81c67d147765         add      esi, 0x6577147d
000000014068c899  6a51                 push     0x51
000000014068c89b  c6c305               mov      bl, 5
000000014068c89e  f6df                 neg      bh
000000014068c8a0  c6c530               mov      ch, 0x30
000000014068c8a3  80c5a0               add      ch, 0xa0
000000014068c8a6  4880bcbcd4488b45d7   cmp      byte ptr [rsp + rdi*4 + 0x458b48d4], 0xd7
000000014068c8af  488d55f7             lea      rdx, [rbp - 9]
000000014068c8b3  488bd8               mov      rbx, rax
000000014068c8b6  41f7de               neg      r14d
000000014068c8b9  48c1e815             shr      rax, 0x15
000000014068c8bd  48c1e32b             shl      rbx, 0x2b
000000014068c8c1  480bd8               or       rbx, rax
000000014068c8c4  4963c6               movsxd   rax, r14d
000000014068c8c7  4823d8               and      rbx, rax
000000014068c8ca  488d4b20             lea      rcx, [rbx + 0x20]
000000014068c8ce  e8add86000           call     0x140c9a180
000000014068c8d3  488d4b20             lea      rcx, [rbx + 0x20]
000000014068c8d7  4c8db6f00d0000       lea      r14, [rsi + 0xdf0]
000000014068c8de  e88d166100           call     0x140c9df70
000000014068c8e3  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014068c8e7  4c8d4d77             lea      r9, [rbp + 0x77]
000000014068c8eb  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068c8f5  4c8d457f             lea      r8, [rbp + 0x7f]
000000014068c8f9  4803d8               add      rbx, rax
000000014068c8fc  488d55df             lea      rdx, [rbp - 0x21]
000000014068c900  48c1cb22             ror      rbx, 0x22
000000014068c904  488d4de7             lea      rcx, [rbp - 0x19]
000000014068c908  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068c912  0f28f0               movaps   xmm6, xmm0
000000014068c915  4833d8               xor      rbx, rax
000000014068c918  48c1cb2b             ror      rbx, 0x2b
000000014068c91c  e82fef5c00           call     0x140c5b850
000000014068c921  448b4577             mov      r8d, dword ptr [rbp + 0x77]
000000014068c925  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
000000014068c928  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068c930  488bf2               mov      rsi, rdx
000000014068c933  482355df             and      rdx, qword ptr [rbp - 0x21]
000000014068c937  482375e7             and      rsi, qword ptr [rbp - 0x19]
000000014068c93b  488bc2               mov      rax, rdx
000000014068c93e  48d1e8               shr      rax, 1
000000014068c941  4923c4               and      rax, r12
000000014068c944  48d3ee               shr      rsi, cl
000000014068c947  482bd0               sub      rdx, rax
000000014068c94a  488bc2               mov      rax, rdx
000000014068c94d  4923d7               and      rdx, r15
000000014068c950  48c1e802             shr      rax, 2
000000014068c954  4923c7               and      rax, r15
000000014068c957  4803c2               add      rax, rdx
000000014068c95a  488bc8               mov      rcx, rax
000000014068c95d  48c1e904             shr      rcx, 4
000000014068c961  4803c8               add      rcx, rax
000000014068c964  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068c96e  4923cd               and      rcx, r13
000000014068c971  480fafc8             imul     rcx, rax
000000014068c975  420fb6840330010000   movzx    eax, byte ptr [rbx + r8 + 0x130]
000000014068c97e  48c1e938             shr      rcx, 0x38
000000014068c982  4803c8               add      rcx, rax
000000014068c985  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068c98c  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068c990  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068c99a  48c1ca38             ror      rdx, 0x38
000000014068c99e  488d4dd7             lea      rcx, [rbp - 0x29]
000000014068c9a2  4803d0               add      rdx, rax
000000014068c9a5  488b05eccb4e03       mov      rax, qword ptr [rip + 0x34ecbec]
000000014068c9ac  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068c9b3  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068c9bd  4833d0               xor      rdx, rax
000000014068c9c0  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068c9ca  482bd0               sub      rdx, rax
000000014068c9cd  0fb6051fb71b03       movzx    eax, byte ptr [rip + 0x31bb71f]
000000014068c9d4  4833d0               xor      rdx, rax
000000014068c9d7  488955d7             mov      qword ptr [rbp - 0x29], rdx
000000014068c9db  e8606aebff           call     0x140543440
000000014068c9e0  701d                 jo       0x14068c9ff
000000014068c9e2  8ac0                 mov      al, al
000000014068c9e4  712f                 jno      0x14068ca15
000000014068c9e6  81c2896cc22c         add      edx, 0x2cc26c89
000000014068c9ec  80c38c               add      bl, 0x8c
000000014068c9ef  7e53                 jle      0x14068ca44
000000014068c9f1  e85d450100           call     0x1406a0f53
000000014068c9f6  83c6d2               add      esi, -0x2e
000000014068c9f9  52                   push     rdx
000000014068c9fa  80c730               add      bh, 0x30
000000014068c9fd  0f81701a0000         jno      0x14068e473
000000014068ca03  0f8b30ed0100         jnp      0x1406ab739
000000014068ca09  80eb60               sub      bl, 0x60
000000014068ca0c  0f808ceb0100         jo       0x1406ab59e
000000014068ca12  81c707907103         add      edi, 0x3719007
000000014068ca18  389655488b45         cmp      byte ptr [rsi + 0x458b4855], dl
000000014068ca1e  d7                   xlatb    
000000014068ca1f  f7de                 neg      esi
000000014068ca21  4c8bc0               mov      r8, rax
000000014068ca24  0f28de               movaps   xmm3, xmm6
000000014068ca27  48c1e815             shr      rax, 0x15
000000014068ca2b  488bd7               mov      rdx, rdi
000000014068ca2e  49c1e02b             shl      r8, 0x2b
000000014068ca32  498bce               mov      rcx, r14
000000014068ca35  4c0bc0               or       r8, rax
000000014068ca38  4863c6               movsxd   rax, esi
000000014068ca3b  4c23c0               and      r8, rax
000000014068ca3e  488d45f7             lea      rax, [rbp - 9]
000000014068ca42  4889442420           mov      qword ptr [rsp + 0x20], rax
000000014068ca47  e8f4573500           call     0x1409e2240
000000014068ca4c  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
000000014068ca51  4c8bb42488000000     mov      r14, qword ptr [rsp + 0x88]
000000014068ca59  4c8bac2490000000     mov      r13, qword ptr [rsp + 0x90]
000000014068ca61  4c8ba42498000000     mov      r12, qword ptr [rsp + 0x98]
000000014068ca69  488b9c24c0000000     mov      rbx, qword ptr [rsp + 0xc0]
000000014068ca71  4c8bbc2480000000     mov      r15, qword ptr [rsp + 0x80]
000000014068ca79  4881c4a0000000       add      rsp, 0xa0
000000014068ca80  5f                   pop      rdi
000000014068ca81  5e                   pop      rsi
000000014068ca82  5d                   pop      rbp
000000014068ca83  c3                   ret      
