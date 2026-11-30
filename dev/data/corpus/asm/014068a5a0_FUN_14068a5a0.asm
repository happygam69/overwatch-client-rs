; 0x14068a5a0..0x14068a880 linear .pdata disassembly
000000014068a5a0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
000000014068a5a5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014068a5aa  4889742420           mov      qword ptr [rsp + 0x20], rsi
000000014068a5af  57                   push     rdi
000000014068a5b0  4154                 push     r12
000000014068a5b2  4155                 push     r13
000000014068a5b4  4156                 push     r14
000000014068a5b6  4157                 push     r15
000000014068a5b8  4883ec40             sub      rsp, 0x40
000000014068a5bc  448bfa               mov      r15d, edx
000000014068a5bf  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068a5c9  488b51f8             mov      rdx, qword ptr [rcx - 8]
000000014068a5cd  488bf9               mov      rdi, rcx
000000014068a5d0  4803d0               add      rdx, rax
000000014068a5d3  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068a5d8  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068a5e2  4833d0               xor      rdx, rax
000000014068a5e5  e87685fcff           call     0x140652b60
000000014068a5ea  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
000000014068a5ef  33ed                 xor      ebp, ebp
000000014068a5f1  488b742428           mov      rsi, qword ptr [rsp + 0x28]
000000014068a5f6  8bdd                 mov      ebx, ebp
000000014068a5f8  49bca9ff70a0157139ba movabs   r12, 0xba397115a070ffa9
000000014068a602  49bd891a91c7a9aa9440 movabs   r13, 0x4094aaa9c7911a89
000000014068a60c  49b838dd47fa90a91911 movabs   r8, 0x1119a990fa47dd38
000000014068a616  41395e08             cmp      dword ptr [r14 + 8], ebx
000000014068a61a  7519                 jne      0x14068a635
000000014068a61c  395e08               cmp      dword ptr [rsi + 8], ebx
000000014068a61f  0f8439020000         je       0x14068a85e
000000014068a625  488b06               mov      rax, qword ptr [rsi]
000000014068a628  bb01000000           mov      ebx, 1
000000014068a62d  488b08               mov      rcx, qword ptr [rax]
000000014068a630  e9ed000000           jmp      0x14068a722
000000014068a635  498b06               mov      rax, qword ptr [r14]
000000014068a638  bd01000000           mov      ebp, 1
000000014068a63d  488b10               mov      rdx, qword ptr [rax]
000000014068a640  4933d4               xor      rdx, r12
000000014068a643  4903d5               add      rdx, r13
000000014068a646  66660f1f840000000000 nop      word ptr [rax + rax]
000000014068a650  7b0d                 jnp      0x14068a65f
000000014068a652  c0f000               sal      al, 0
000000014068a655  c0fc00               sar      ah, 0
000000014068a658  7a23                 jp       0x14068a67d
000000014068a65a  90                   nop      
000000014068a65b  90                   nop      
000000014068a65c  6690                 nop      
000000014068a65e  e87b2b0100           call     0x14069d1de
000000014068a663  70f8                 jo       0x14068a65d
000000014068a665  c6c150               mov      cl, 0x50
000000014068a668  e819480000           call     0x14068ee86
000000014068a66d  f6df                 neg      bh
000000014068a66f  81e9b7907a17         sub      ecx, 0x177a90b7
000000014068a675  c7c34ef5fa4d         mov      ebx, 0x4dfaf54e
000000014068a67b  686c7af328           push     0x28f37a6c
000000014068a680  80e87d               sub      al, 0x7d
000000014068a683  753b                 jne      0x14068a6c0
000000014068a685  f68bb6d56d2231       test     byte ptr [rbx + 0x226dd5b6], 0x31
000000014068a68c  0fb60538e01b03       movzx    eax, byte ptr [rip + 0x31be038]
000000014068a693  488bca               mov      rcx, rdx
000000014068a696  48c1e138             shl      rcx, 0x38
000000014068a69a  48c1ea08             shr      rdx, 8
000000014068a69e  480bca               or       rcx, rdx
000000014068a6a1  4903c8               add      rcx, r8
000000014068a6a4  4833c8               xor      rcx, rax
000000014068a6a7  48894c2470           mov      qword ptr [rsp + 0x70], rcx
000000014068a6ac  488d4c2470           lea      rcx, [rsp + 0x70]
000000014068a6b1  e8fa8debff           call     0x1405434b0
000000014068a6b6  488b442470           mov      rax, qword ptr [rsp + 0x70]
000000014068a6bb  488bc8               mov      rcx, rax
000000014068a6be  48c1e021             shl      rax, 0x21
000000014068a6c2  48c1e91f             shr      rcx, 0x1f
000000014068a6c6  480bc8               or       rcx, rax
000000014068a6c9  0f1f8000000000       nop      dword ptr [rax]
000000014068a6d0  84c1                 test     cl, al
000000014068a6d2  7140                 jno      0x14068a714
000000014068a6d4  6690                 nop      
000000014068a6d6  6690                 nop      
000000014068a6d8  c7c570c15906         mov      ebp, 0x659c170
000000014068a6de  f6da                 neg      dl
000000014068a6e0  80c37c               add      bl, 0x7c
000000014068a6e3  c6c3f7               mov      bl, 0xf7
000000014068a6e6  81c37e14e7a1         add      ebx, 0xa1e7147e
000000014068a6ec  0f8aa9a70000         jp       0x140694e9b
000000014068a6f2  80c65e               add      dh, 0x5e
000000014068a6f5  59                   pop      rcx
000000014068a6f6  73e4                 jae      0x14068a6dc
000000014068a6f8  c7c50613c2c4         mov      ebp, 0xc4c21306
000000014068a6fe  0f8519ce0100         jne      0x1406a751d
000000014068a704  c7c5390c016a         mov      ebp, 0x6a010c39
000000014068a70a  58                   pop      rax
000000014068a70b  f6d8                 neg      al
000000014068a70d  c0b5bfc95058ed       sal      byte ptr [rbp + 0x5850c9bf], 0xed
000000014068a714  488b057dee4e03       mov      rax, qword ptr [rip + 0x34eee7d]
000000014068a71b  483388ac000000       xor      rcx, qword ptr [rax + 0xac]
000000014068a722  4885c9               test     rcx, rcx
000000014068a725  0f8433010000         je       0x14068a85e
000000014068a72b  0f1f440000           nop      dword ptr [rax + rax]
000000014068a730  488bd1               mov      rdx, rcx
000000014068a733  458bc7               mov      r8d, r15d
000000014068a736  488d4ff0             lea      rcx, [rdi - 0x10]
000000014068a73a  e8f12e0000           call     0x14068d630
000000014068a73f  413b6e08             cmp      ebp, dword ptr [r14 + 8]
000000014068a743  751e                 jne      0x14068a763
000000014068a745  3b5e08               cmp      ebx, dword ptr [rsi + 8]
000000014068a748  0f8410010000         je       0x14068a85e
000000014068a74e  4863c3               movsxd   rax, ebx
000000014068a751  488bc8               mov      rcx, rax
000000014068a754  8d5801               lea      ebx, [rax + 1]
000000014068a757  488b06               mov      rax, qword ptr [rsi]
000000014068a75a  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
000000014068a75e  e9f2000000           jmp      0x14068a855
000000014068a763  4863c5               movsxd   rax, ebp
000000014068a766  488bc8               mov      rcx, rax
000000014068a769  8d6801               lea      ebp, [rax + 1]
000000014068a76c  498b06               mov      rax, qword ptr [r14]
000000014068a76f  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068a773  4933d4               xor      rdx, r12
000000014068a776  4903d5               add      rdx, r13
000000014068a779  0f1f8000000000       nop      dword ptr [rax]
000000014068a780  7114                 jno      0x14068a796
000000014068a782  8aed                 mov      ch, ch
000000014068a784  7027                 jo       0x14068a7ad
000000014068a786  90                   nop      
000000014068a787  90                   nop      
000000014068a788  6690                 nop      
000000014068a78a  80e873               sub      al, 0x73
000000014068a78d  5e                   pop      rsi
000000014068a78e  747d                 je       0x14068a80d
000000014068a790  83c721               add      edi, 0x21
000000014068a793  81c657907118         add      esi, 0x18719057
000000014068a799  e870200000           call     0x14068c80e
000000014068a79e  81c09071190c         add      eax, 0xc197190
000000014068a7a4  80eec0               sub      dh, 0xc0
000000014068a7a7  0f31                 rdtsc    
000000014068a7a9  7516                 jne      0x14068a7c1
000000014068a7ab  68cb9070ea           push     -0x158f6f35
000000014068a7b0  e8ebed0100           call     0x1406a95a0
000000014068a7b5  81b61ae5330081488bca xor      dword ptr [rsi + 0x33e51a], 0xca8b4881
000000014068a7bf  48b838dd47fa90a91911 movabs   rax, 0x1119a990fa47dd38
000000014068a7c9  48c1e138             shl      rcx, 0x38
000000014068a7cd  48c1ea08             shr      rdx, 8
000000014068a7d1  480bca               or       rcx, rdx
000000014068a7d4  4803c8               add      rcx, rax
000000014068a7d7  0fb605edde1b03       movzx    eax, byte ptr [rip + 0x31bdeed]
000000014068a7de  4833c8               xor      rcx, rax
000000014068a7e1  48894c2470           mov      qword ptr [rsp + 0x70], rcx
000000014068a7e6  488d4c2470           lea      rcx, [rsp + 0x70]
000000014068a7eb  e8c08cebff           call     0x1405434b0
000000014068a7f0  488b442470           mov      rax, qword ptr [rsp + 0x70]
000000014068a7f5  488bc8               mov      rcx, rax
000000014068a7f8  48c1e021             shl      rax, 0x21
000000014068a7fc  48c1e91f             shr      rcx, 0x1f
000000014068a800  480bc8               or       rcx, rax
000000014068a803  f9                   stc      
000000014068a804  c0e800               shr      al, 0
000000014068a807  7616                 jbe      0x14068a81f
000000014068a809  90                   nop      
000000014068a80a  90                   nop      
000000014068a80b  6690                 nop      
000000014068a80d  81c7150e0d30         add      edi, 0x300d0e15
000000014068a813  83c774               add      edi, 0x74
000000014068a816  f6dd                 neg      ch
000000014068a818  81c74094d8bc         add      edi, 0xbcd89440
000000014068a81e  e8eb260000           call     0x14068cf0e
000000014068a823  81c05e0d8dfc         add      eax, 0xfc8d0d5e
000000014068a829  81c30d8d6e94         add      ebx, 0x946e8d0d
000000014068a82f  e890230100           call     0x14069cbc4
000000014068a834  81e90331014f         sub      ecx, 0x4f013103
000000014068a83a  83c5cd               add      ebp, -0x33
000000014068a83d  f6db                 neg      bl
000000014068a83f  81bccd792c2aebad488b05 cmp      dword ptr [rbp + rcx*8 - 0x14d5d387], 0x58b48ad
000000014068a84a  4aed                 in       eax, dx
000000014068a84c  4e034833             add      r9, qword ptr [rax + 0x33]
000000014068a850  88ac0000004885       mov      byte ptr [rax + rax - 0x7ab80000], ch
000000014068a857  c9                   leave    
000000014068a858  0f85d2feffff         jne      0x14068a730
000000014068a85e  4c8d5c2440           lea      r11, [rsp + 0x40]
000000014068a863  498b5b38             mov      rbx, qword ptr [r11 + 0x38]
000000014068a867  498b6b40             mov      rbp, qword ptr [r11 + 0x40]
000000014068a86b  498b7348             mov      rsi, qword ptr [r11 + 0x48]
000000014068a86f  498be3               mov      rsp, r11
000000014068a872  415f                 pop      r15
000000014068a874  415e                 pop      r14
000000014068a876  415d                 pop      r13
000000014068a878  415c                 pop      r12
000000014068a87a  5f                   pop      rdi
000000014068a87b  e910adffff           jmp      0x140685590
