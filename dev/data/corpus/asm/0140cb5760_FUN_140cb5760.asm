; 0x140cb5760..0x140cb63b6 linear .pdata disassembly
0000000140cb5760  4055                 push     rbp
0000000140cb5762  56                   push     rsi
0000000140cb5763  488dac24f801ffff     lea      rbp, [rsp - 0xfe08]
0000000140cb576b  b808ff0000           mov      eax, 0xff08
0000000140cb5770  e86be5a001           call     0x1426c3ce0
0000000140cb5775  482be0               sub      rsp, rax
0000000140cb5778  488b05c107e102       mov      rax, qword ptr [rip + 0x2e107c1]
0000000140cb577f  4833c4               xor      rax, rsp
0000000140cb5782  48898530fd0000       mov      qword ptr [rbp + 0xfd30], rax
0000000140cb5789  48899c2438ff0000     mov      qword ptr [rsp + 0xff38], rbx
0000000140cb5791  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb579b  4889bc2400ff0000     mov      qword ptr [rsp + 0xff00], rdi
0000000140cb57a3  48be28a398471a42e201 movabs   rsi, 0x1e2421a4798a328
0000000140cb57ad  4c89a424f8fe0000     mov      qword ptr [rsp + 0xfef8], r12
0000000140cb57b5  4533c9               xor      r9d, r9d
0000000140cb57b8  4c89ac24f0fe0000     mov      qword ptr [rsp + 0xfef0], r13
0000000140cb57c0  4d8be0               mov      r12, r8
0000000140cb57c3  4c89b424e8fe0000     mov      qword ptr [rsp + 0xfee8], r14
0000000140cb57cb  4c8bf2               mov      r14, rdx
0000000140cb57ce  4c89bc24e0fe0000     mov      qword ptr [rsp + 0xfee0], r15
0000000140cb57d6  4c8bf9               mov      r15, rcx
0000000140cb57d9  488955c0             mov      qword ptr [rbp - 0x40], rdx
0000000140cb57dd  488b5108             mov      rdx, qword ptr [rcx + 8]
0000000140cb57e1  488d8de00b0000       lea      rcx, [rbp + 0xbe0]
0000000140cb57e8  0f29b424d0fe0000     movaps   xmmword ptr [rsp + 0xfed0], xmm6
0000000140cb57f0  4803d6               add      rdx, rsi
0000000140cb57f3  4c89442460           mov      qword ptr [rsp + 0x60], r8
0000000140cb57f8  0f29bc24c0fe0000     movaps   xmmword ptr [rsp + 0xfec0], xmm7
0000000140cb5800  440f29a42470fe0000   movaps   xmmword ptr [rsp + 0xfe70], xmm12
0000000140cb5809  48c1ca22             ror      rdx, 0x22
0000000140cb580d  4833d0               xor      rdx, rax
0000000140cb5810  440f29ac2460fe0000   movaps   xmmword ptr [rsp + 0xfe60], xmm13
0000000140cb5819  48c1ca2b             ror      rdx, 0x2b
0000000140cb581d  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cb5827  440f29b42450fe0000   movaps   xmmword ptr [rsp + 0xfe50], xmm14
0000000140cb5830  440f29bc2440fe0000   movaps   xmmword ptr [rsp + 0xfe40], xmm15
0000000140cb5839  4c8b4228             mov      r8, qword ptr [rdx + 0x28]
0000000140cb583d  4c2bc0               sub      r8, rax
0000000140cb5840  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cb584a  4c33c0               xor      r8, rax
0000000140cb584d  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cb5857  4c2bc0               sub      r8, rax
0000000140cb585a  e8e13e0300           call     0x140ce9740
0000000140cb585f  498b8fd81a0000       mov      rcx, qword ptr [r15 + 0x1ad8]
0000000140cb5866  e855760002           call     0x142cbcec0
0000000140cb586b  498d97d0100000       lea      rdx, [r15 + 0x10d0]
0000000140cb5872  440f28e0             movaps   xmm12, xmm0
0000000140cb5876  488d8d70070000       lea      rcx, [rbp + 0x770]
0000000140cb587d  e82e349dff           call     0x140688cb0
0000000140cb5882  41807e4c00           cmp      byte ptr [r14 + 0x4c], 0
0000000140cb5887  7455                 je       0x140cb58de
0000000140cb5889  4d8d87d0100000       lea      r8, [r15 + 0x10d0]
0000000140cb5890  498bcf               mov      rcx, r15
0000000140cb5893  488d55f0             lea      rdx, [rbp - 0x10]
0000000140cb5897  e8141dffff           call     0x140ca75b0
0000000140cb589c  0f2845f0             movaps   xmm0, xmmword ptr [rbp - 0x10]
0000000140cb58a0  488d55e0             lea      rdx, [rbp - 0x20]
0000000140cb58a4  410f584620           addps    xmm0, xmmword ptr [r14 + 0x20]
0000000140cb58a9  498b8fd81a0000       mov      rcx, qword ptr [r15 + 0x1ad8]
0000000140cb58b0  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000140cb58b4  e8f7780002           call     0x142cbd1b0
0000000140cb58b9  803d70b4cf0200       cmp      byte ptr [rip + 0x2cfb470], 0
0000000140cb58c0  7410                 je       0x140cb58d2
0000000140cb58c2  498d5620             lea      rdx, [r14 + 0x20]
0000000140cb58c6  498d8fd0100000       lea      rcx, [r15 + 0x10d0]
0000000140cb58cd  e84eccfeff           call     0x140ca2520
0000000140cb58d2  498b07               mov      rax, qword ptr [r15]
0000000140cb58d5  498bcf               mov      rcx, r15
0000000140cb58d8  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cb58de  410fb687771a0000     movzx    eax, byte ptr [r15 + 0x1a77]
0000000140cb58e6  88442434             mov      byte ptr [rsp + 0x34], al
0000000140cb58ea  84c0                 test     al, al
0000000140cb58ec  740e                 je       0x140cb58fc
0000000140cb58ee  4d8bafb0190000       mov      r13, qword ptr [r15 + 0x19b0]
0000000140cb58f5  4c896c2468           mov      qword ptr [rsp + 0x68], r13
0000000140cb58fa  eb09                 jmp      0x140cb5905
0000000140cb58fc  48c744246800000000   mov      qword ptr [rsp + 0x68], 0
0000000140cb5905  410fb68758060000     movzx    eax, byte ptr [r15 + 0x658]
0000000140cb590d  498bcf               mov      rcx, r15
0000000140cb5910  450fb6af52060000     movzx    r13d, byte ptr [r15 + 0x652]
0000000140cb5918  f3410f1087b0040000   movss    xmm0, dword ptr [r15 + 0x4b0]
0000000140cb5921  f3410f594630         mulss    xmm0, dword ptr [r14 + 0x30]
0000000140cb5927  418b5f78             mov      ebx, dword ptr [r15 + 0x78]
0000000140cb592b  f3450f10b710060000   movss    xmm14, dword ptr [r15 + 0x610]
0000000140cb5934  410f10b790000000     movups   xmm6, xmmword ptr [r15 + 0x90]
0000000140cb593c  f3450f10afb8190000   movss    xmm13, dword ptr [r15 + 0x19b8]
0000000140cb5945  450f10bf80000000     movups   xmm15, xmmword ptr [r15 + 0x80]
0000000140cb594d  88442432             mov      byte ptr [rsp + 0x32], al
0000000140cb5951  410fb68759060000     movzx    eax, byte ptr [r15 + 0x659]
0000000140cb5959  88442433             mov      byte ptr [rsp + 0x33], al
0000000140cb595d  418b477c             mov      eax, dword ptr [r15 + 0x7c]
0000000140cb5961  f3410f118710060000   movss    dword ptr [r15 + 0x610], xmm0
0000000140cb596a  8944244c             mov      dword ptr [rsp + 0x4c], eax
0000000140cb596e  410fb6464b           movzx    eax, byte ptr [r14 + 0x4b]
0000000140cb5973  41888752060000       mov      byte ptr [r15 + 0x652], al
0000000140cb597a  6641c787580600000101 mov      word ptr [r15 + 0x658], 0x101
0000000140cb5984  410fb6564b           movzx    edx, byte ptr [r14 + 0x4b]
0000000140cb5989  44886c2431           mov      byte ptr [rsp + 0x31], r13b
0000000140cb598e  895c2448             mov      dword ptr [rsp + 0x48], ebx
0000000140cb5992  0f297500             movaps   xmmword ptr [rbp], xmm6
0000000140cb5996  e82537ffff           call     0x140ca90c0
0000000140cb599b  498b7f08             mov      rdi, qword ptr [r15 + 8]
0000000140cb599f  4c8d4c2438           lea      r9, [rsp + 0x38]
0000000140cb59a4  4803fe               add      rdi, rsi
0000000140cb59a7  4c8d44243c           lea      r8, [rsp + 0x3c]
0000000140cb59ac  48c1cf22             ror      rdi, 0x22
0000000140cb59b0  488d542458           lea      rdx, [rsp + 0x58]
0000000140cb59b5  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb59bf  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140cb59c4  4833f8               xor      rdi, rax
0000000140cb59c7  48c1cf2b             ror      rdi, 0x2b
0000000140cb59cb  e840760900           call     0x140d4d010
0000000140cb59d0  8b542438             mov      edx, dword ptr [rsp + 0x38]
0000000140cb59d4  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140cb59de  8b4c243c             mov      ecx, dword ptr [rsp + 0x3c]
0000000140cb59e2  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140cb59e7  488b84d710010000     mov      rax, qword ptr [rdi + rdx*8 + 0x110]
0000000140cb59ef  4823f0               and      rsi, rax
0000000140cb59f2  48d3ee               shr      rsi, cl
0000000140cb59f5  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
0000000140cb59fa  4823c8               and      rcx, rax
0000000140cb59fd  488bc1               mov      rax, rcx
0000000140cb5a00  48d1e8               shr      rax, 1
0000000140cb5a03  4923c0               and      rax, r8
0000000140cb5a06  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000140cb5a10  482bc8               sub      rcx, rax
0000000140cb5a13  488bc1               mov      rax, rcx
0000000140cb5a16  4923c8               and      rcx, r8
0000000140cb5a19  48c1e802             shr      rax, 2
0000000140cb5a1d  4923c0               and      rax, r8
0000000140cb5a20  4803c1               add      rax, rcx
0000000140cb5a23  488bc8               mov      rcx, rax
0000000140cb5a26  48c1e904             shr      rcx, 4
0000000140cb5a2a  4803c8               add      rcx, rax
0000000140cb5a2d  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb5a37  4823c8               and      rcx, rax
0000000140cb5a3a  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb5a44  480fafc8             imul     rcx, rax
0000000140cb5a48  0fb6843a30010000     movzx    eax, byte ptr [rdx + rdi + 0x130]
0000000140cb5a50  48c1e938             shr      rcx, 0x38
0000000140cb5a54  4803c8               add      rcx, rax
0000000140cb5a57  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cb5a5e  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb5a62  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb5a6c  48c1ca38             ror      rdx, 0x38
0000000140cb5a70  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140cb5a75  4803d0               add      rdx, rax
0000000140cb5a78  488b05193bec02       mov      rax, qword ptr [rip + 0x2ec3b19]
0000000140cb5a7f  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb5a86  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb5a90  4833d0               xor      rdx, rax
0000000140cb5a93  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb5a9d  482bd0               sub      rdx, rax
0000000140cb5aa0  0fb6054c26b902       movzx    eax, byte ptr [rip + 0x2b9264c]
0000000140cb5aa7  4833d0               xor      rdx, rax
0000000140cb5aaa  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000140cb5aaf  e88cd988ff           call     0x140543440
0000000140cb5ab4  710f                 jno      0x140cb5ac5
0000000140cb5ab6  7026                 jo       0x140cb5ade
0000000140cb5ab8  90                   nop      
0000000140cb5ab9  90                   nop      
0000000140cb5aba  5b                   pop      rbx
0000000140cb5abb  83c79f               add      edi, -0x61
0000000140cb5abe  f6d8                 neg      al
0000000140cb5ac0  80c0bb               add      al, 0xbb
0000000140cb5ac3  0f8d71280000         jge      0x140cb833a
0000000140cb5ac9  6a26                 push     0x26
0000000140cb5acb  81c3f901bf7e         add      ebx, 0x7ebf01f9
0000000140cb5ad1  80eb2b               sub      bl, 0x2b
0000000140cb5ad4  e8cd8f0000           call     0x140cbeaa6
0000000140cb5ad9  83c386               add      ebx, -0x7a
0000000140cb5adc  81efeb0f98c3         sub      edi, 0xc3980feb
0000000140cb5ae2  6a5a                 push     0x5a
0000000140cb5ae4  f6da                 neg      dl
0000000140cb5ae6  c6c3a3               mov      bl, 0xa3
0000000140cb5ae9  c09aecda73a748       rcr      byte ptr [rdx - 0x588c2514], 0x48
0000000140cb5af0  8b442440             mov      eax, dword ptr [rsp + 0x40]
0000000140cb5af4  f7de                 neg      esi
0000000140cb5af6  488bf8               mov      rdi, rax
0000000140cb5af9  c644243000           mov      byte ptr [rsp + 0x30], 0
0000000140cb5afe  48c1e815             shr      rax, 0x15
0000000140cb5b02  48c1e72b             shl      rdi, 0x2b
0000000140cb5b06  480bf8               or       rdi, rax
0000000140cb5b09  4863c6               movsxd   rax, esi
0000000140cb5b0c  4823f8               and      rdi, rax
0000000140cb5b0f  48897df0             mov      qword ptr [rbp - 0x10], rdi
0000000140cb5b13  7412                 je       0x140cb5b27
0000000140cb5b15  0fb687410d0000       movzx    eax, byte ptr [rdi + 0xd41]
0000000140cb5b1c  88442430             mov      byte ptr [rsp + 0x30], al
0000000140cb5b20  c687410d000001       mov      byte ptr [rdi + 0xd41], 1
0000000140cb5b27  418b4638             mov      eax, dword ptr [r14 + 0x38]
0000000140cb5b2b  b901000000           mov      ecx, 1
0000000140cb5b30  f3410f107e34         movss    xmm7, dword ptr [r14 + 0x34]
0000000140cb5b36  85c0                 test     eax, eax
0000000140cb5b38  0f45c8               cmovne   ecx, eax
0000000140cb5b3b  33f6                 xor      esi, esi
0000000140cb5b3d  894c243c             mov      dword ptr [rsp + 0x3c], ecx
0000000140cb5b41  89742438             mov      dword ptr [rsp + 0x38], esi
0000000140cb5b45  660f6ec1             movd     xmm0, ecx
0000000140cb5b49  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cb5b4c  f30f5ef8             divss    xmm7, xmm0
0000000140cb5b50  85c9                 test     ecx, ecx
0000000140cb5b52  0f8e95060000         jle      0x140cb61ed
0000000140cb5b58  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140cb5b5d  4d8dac2470040000     lea      r13, [r12 + 0x470]
0000000140cb5b65  440f298424b0fe0000   movaps   xmmword ptr [rsp + 0xfeb0], xmm8
0000000140cb5b6e  498d9fd0100000       lea      rbx, [r15 + 0x10d0]
0000000140cb5b75  f3440f1005664f2c02   movss    xmm8, dword ptr [rip + 0x22c4f66]
0000000140cb5b7e  4981c480060000       add      r12, 0x680
0000000140cb5b85  440f298c24a0fe0000   movaps   xmmword ptr [rsp + 0xfea0], xmm9
0000000140cb5b8e  4881c690080000       add      rsi, 0x890
0000000140cb5b95  440f29942490fe0000   movaps   xmmword ptr [rsp + 0xfe90], xmm10
0000000140cb5b9e  450f57c9             xorps    xmm9, xmm9
0000000140cb5ba2  f3440f101515343a02   movss    xmm10, dword ptr [rip + 0x23a3415]
0000000140cb5bab  440f299c2480fe0000   movaps   xmmword ptr [rsp + 0xfe80], xmm11
0000000140cb5bb4  f3440f101d4bf52c02   movss    xmm11, dword ptr [rip + 0x22cf54b]
0000000140cb5bbd  488975c8             mov      qword ptr [rbp - 0x38], rsi
0000000140cb5bc1  4c896dd0             mov      qword ptr [rbp - 0x30], r13
0000000140cb5bc5  4c8965e0             mov      qword ptr [rbp - 0x20], r12
0000000140cb5bc9  0f1f8000000000       nop      dword ptr [rax]
0000000140cb5bd0  418b8720150000       mov      eax, dword ptr [r15 + 0x1520]
0000000140cb5bd7  488d95d0000000       lea      rdx, [rbp + 0xd0]
0000000140cb5bde  41894778             mov      dword ptr [r15 + 0x78], eax
0000000140cb5be2  4c8bc3               mov      r8, rbx
0000000140cb5be5  418b8724150000       mov      eax, dword ptr [r15 + 0x1524]
0000000140cb5bec  498bcf               mov      rcx, r15
0000000140cb5bef  4189477c             mov      dword ptr [r15 + 0x7c], eax
0000000140cb5bf3  410f108740110000     movups   xmm0, xmmword ptr [r15 + 0x1140]
0000000140cb5bfb  410f118780000000     movups   xmmword ptr [r15 + 0x80], xmm0
0000000140cb5c03  e8a819ffff           call     0x140ca75b0
0000000140cb5c08  498bcf               mov      rcx, r15
0000000140cb5c0b  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cb5c0e  410f118790000000     movups   xmmword ptr [r15 + 0x90], xmm0
0000000140cb5c16  e8b5a70000           call     0x140cc03d0
0000000140cb5c1b  8b05c7244d03         mov      eax, dword ptr [rip + 0x34d24c7]
0000000140cb5c21  0f57c0               xorps    xmm0, xmm0
0000000140cb5c24  410fb67e48           movzx    edi, byte ptr [r14 + 0x48]
0000000140cb5c29  0f57c9               xorps    xmm1, xmm1
0000000140cb5c2c  8945a0               mov      dword ptr [rbp - 0x60], eax
0000000140cb5c2f  498bcf               mov      rcx, r15
0000000140cb5c32  488b05d7ab4502       mov      rax, qword ptr [rip + 0x245abd7]
0000000140cb5c39  488945a8             mov      qword ptr [rbp - 0x58], rax
0000000140cb5c3d  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cb5c42  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
0000000140cb5c46  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000140cb5c4a  c745a400000000       mov      dword ptr [rbp - 0x5c], 0
0000000140cb5c51  c745b000000000       mov      dword ptr [rbp - 0x50], 0
0000000140cb5c58  e8a3aa0000           call     0x140cc0700
0000000140cb5c5d  488d542470           lea      rdx, [rsp + 0x70]
0000000140cb5c62  498bcf               mov      rcx, r15
0000000140cb5c65  e856070000           call     0x140cb63c0
0000000140cb5c6a  8b45a0               mov      eax, dword ptr [rbp - 0x60]
0000000140cb5c6d  3b0575244d03         cmp      eax, dword ptr [rip + 0x34d2475]
0000000140cb5c73  746d                 je       0x140cb5ce2
0000000140cb5c75  8bc8                 mov      ecx, eax
0000000140cb5c77  81e1ffffff1f         and      ecx, 0x1fffffff
0000000140cb5c7d  81f9ffffff1f         cmp      ecx, 0x1fffffff
0000000140cb5c83  745d                 je       0x140cb5ce2
0000000140cb5c85  413b8720150000       cmp      eax, dword ptr [r15 + 0x1520]
0000000140cb5c8c  7547                 jne      0x140cb5cd5
0000000140cb5c8e  418b8724150000       mov      eax, dword ptr [r15 + 0x1524]
0000000140cb5c95  3945a4               cmp      dword ptr [rbp - 0x5c], eax
0000000140cb5c98  753b                 jne      0x140cb5cd5
0000000140cb5c9a  488d5520             lea      rdx, [rbp + 0x20]
0000000140cb5c9e  488bcb               mov      rcx, rbx
0000000140cb5ca1  e8ca89feff           call     0x140c9e670
0000000140cb5ca6  498b8fd81a0000       mov      rcx, qword ptr [r15 + 0x1ad8]
0000000140cb5cad  e80e720002           call     0x142cbcec0
0000000140cb5cb2  4c8bc3               mov      r8, rbx
0000000140cb5cb5  488d5510             lea      rdx, [rbp + 0x10]
0000000140cb5cb9  498bcf               mov      rcx, r15
0000000140cb5cbc  0f28f0               movaps   xmm6, xmm0
0000000140cb5cbf  e8ec18ffff           call     0x140ca75b0
0000000140cb5cc4  0f5c7510             subps    xmm6, xmmword ptr [rbp + 0x10]
0000000140cb5cc8  0f284d20             movaps   xmm1, xmmword ptr [rbp + 0x20]
0000000140cb5ccc  0f5cce               subps    xmm1, xmm6
0000000140cb5ccf  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
0000000140cb5cd3  eb14                 jmp      0x140cb5ce9
0000000140cb5cd5  0f57c0               xorps    xmm0, xmm0
0000000140cb5cd8  c645b301             mov      byte ptr [rbp - 0x4d], 1
0000000140cb5cdc  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000140cb5ce0  eb0b                 jmp      0x140cb5ced
0000000140cb5ce2  0f57c0               xorps    xmm0, xmm0
0000000140cb5ce5  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000140cb5ce9  c645b300             mov      byte ptr [rbp - 0x4d], 0
0000000140cb5ced  4c8d45a4             lea      r8, [rbp - 0x5c]
0000000140cb5cf1  498bcf               mov      rcx, r15
0000000140cb5cf4  488d55a0             lea      rdx, [rbp - 0x60]
0000000140cb5cf8  e8e3510000           call     0x140cbaee0
0000000140cb5cfd  807db300             cmp      byte ptr [rbp - 0x4d], 0
0000000140cb5d01  7432                 je       0x140cb5d35
0000000140cb5d03  488d95e0000000       lea      rdx, [rbp + 0xe0]
0000000140cb5d0a  488bcb               mov      rcx, rbx
0000000140cb5d0d  e8fe93feff           call     0x140c9f110
0000000140cb5d12  0f57c0               xorps    xmm0, xmm0
0000000140cb5d15  f3490f2a87e8000000   cvtsi2ss xmm0, qword ptr [r15 + 0xe8]
0000000140cb5d1e  f3410f59c3           mulss    xmm0, xmm11
0000000140cb5d23  0f28c8               movaps   xmm1, xmm0
0000000140cb5d26  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb5d2a  0f5908               mulps    xmm1, xmmword ptr [rax]
0000000140cb5d2d  c645b300             mov      byte ptr [rbp - 0x4d], 0
0000000140cb5d31  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
0000000140cb5d35  0fb645b1             movzx    eax, byte ptr [rbp - 0x4f]
0000000140cb5d39  488d5580             lea      rdx, [rbp - 0x80]
0000000140cb5d3d  440fb645b0           movzx    r8d, byte ptr [rbp - 0x50]
0000000140cb5d42  4533c9               xor      r9d, r9d
0000000140cb5d45  88442428             mov      byte ptr [rsp + 0x28], al
0000000140cb5d49  498bcf               mov      rcx, r15
0000000140cb5d4c  40887c2420           mov      byte ptr [rsp + 0x20], dil
0000000140cb5d51  e8eab60000           call     0x140cc1440
0000000140cb5d56  f3410f108fec100000   movss    xmm1, dword ptr [r15 + 0x10ec]
0000000140cb5d5f  410f2fc8             comiss   xmm1, xmm8
0000000140cb5d63  48c785b800000000000000 mov      qword ptr [rbp + 0xb8], 0
0000000140cb5d6e  c785c0000000ffffffff mov      dword ptr [rbp + 0xc0], 0xffffffff
0000000140cb5d78  66c785c80000000100   mov      word ptr [rbp + 0xc8], 1
0000000140cb5d81  c685cb00000001       mov      byte ptr [rbp + 0xcb], 1
0000000140cb5d88  7707                 ja       0x140cb5d91
0000000140cb5d8a  b814000000           mov      eax, 0x14
0000000140cb5d8f  eb23                 jmp      0x140cb5db4
0000000140cb5d91  410f28c2             movaps   xmm0, xmm10
0000000140cb5d95  f30f5ec1             divss    xmm0, xmm1
0000000140cb5d99  f30f2cc0             cvttss2si eax, xmm0
0000000140cb5d9d  83f801               cmp      eax, 1
0000000140cb5da0  7d07                 jge      0x140cb5da9
0000000140cb5da2  b801000000           mov      eax, 1
0000000140cb5da7  eb0b                 jmp      0x140cb5db4
0000000140cb5da9  83f814               cmp      eax, 0x14
0000000140cb5dac  b914000000           mov      ecx, 0x14
0000000140cb5db1  0f4fc1               cmovg    eax, ecx
0000000140cb5db4  4c8d4c2470           lea      r9, [rsp + 0x70]
0000000140cb5db9  8985c4000000         mov      dword ptr [rbp + 0xc4], eax
0000000140cb5dbf  4c8d05b2444d03       lea      r8, [rip + 0x34d44b2]
0000000140cb5dc6  c685ca00000001       mov      byte ptr [rbp + 0xca], 1
0000000140cb5dcd  488d5530             lea      rdx, [rbp + 0x30]
0000000140cb5dd1  498bcf               mov      rcx, r15
0000000140cb5dd4  e857420000           call     0x140cba030
0000000140cb5dd9  0f28d7               movaps   xmm2, xmm7
0000000140cb5ddc  488d5530             lea      rdx, [rbp + 0x30]
0000000140cb5de0  498bcf               mov      rcx, r15
0000000140cb5de3  e8d8af0000           call     0x140cc0dc0
0000000140cb5de8  837c243800           cmp      dword ptr [rsp + 0x38], 0
0000000140cb5ded  7560                 jne      0x140cb5e4f
0000000140cb5def  498d5610             lea      rdx, [r14 + 0x10]
0000000140cb5df3  488bcb               mov      rcx, rbx
0000000140cb5df6  e845c9feff           call     0x140ca2740
0000000140cb5dfb  803d1eabcf0200       cmp      byte ptr [rip + 0x2cfab1e], 0
0000000140cb5e02  7441                 je       0x140cb5e45
0000000140cb5e04  80bdc800000000       cmp      byte ptr [rbp + 0xc8], 0
0000000140cb5e0b  0f84a3000000         je       0x140cb5eb4
0000000140cb5e11  488d95f0000000       lea      rdx, [rbp + 0xf0]
0000000140cb5e18  488bcb               mov      rcx, rbx
0000000140cb5e1b  e8e094feff           call     0x140c9f300
0000000140cb5e20  0f285540             movaps   xmm2, xmmword ptr [rbp + 0x40]
0000000140cb5e24  0f5910               mulps    xmm2, xmmword ptr [rax]
0000000140cb5e27  0f28ca               movaps   xmm1, xmm2
0000000140cb5e2a  0f28c2               movaps   xmm0, xmm2
0000000140cb5e2d  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb5e31  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb5e35  0f58c8               addps    xmm1, xmm0
0000000140cb5e38  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb5e3c  0f58ca               addps    xmm1, xmm2
0000000140cb5e3f  410f2fc8             comiss   xmm1, xmm8
0000000140cb5e43  766f                 jbe      0x140cb5eb4
0000000140cb5e45  498bcf               mov      rcx, r15
0000000140cb5e48  e8d332ffff           call     0x140ca9120
0000000140cb5e4d  eb65                 jmp      0x140cb5eb4
0000000140cb5e4f  41807e4a00           cmp      byte ptr [r14 + 0x4a], 0
0000000140cb5e54  740c                 je       0x140cb5e62
0000000140cb5e56  488d5530             lea      rdx, [rbp + 0x30]
0000000140cb5e5a  498bcf               mov      rcx, r15
0000000140cb5e5d  e8aec1ffff           call     0x140cb2010
0000000140cb5e62  41807e4900           cmp      byte ptr [r14 + 0x49], 0
0000000140cb5e67  7435                 je       0x140cb5e9e
0000000140cb5e69  f7030c008000         test     dword ptr [rbx], 0x80000c
0000000140cb5e6f  752d                 jne      0x140cb5e9e
0000000140cb5e71  f3410f1087fc050000   movss    xmm0, dword ptr [r15 + 0x5fc]
0000000140cb5e7a  488d5530             lea      rdx, [rbp + 0x30]
0000000140cb5e7e  f3410f109ff8050000   movss    xmm3, dword ptr [r15 + 0x5f8]
0000000140cb5e87  498bcf               mov      rcx, r15
0000000140cb5e8a  f3410f1097f4050000   movss    xmm2, dword ptr [r15 + 0x5f4]
0000000140cb5e93  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140cb5e99  e852deffff           call     0x140cb3cf0
0000000140cb5e9e  450f2f4e30           comiss   xmm9, dword ptr [r14 + 0x30]
0000000140cb5ea3  730f                 jae      0x140cb5eb4
0000000140cb5ea5  0f28d7               movaps   xmm2, xmm7
0000000140cb5ea8  488d5530             lea      rdx, [rbp + 0x30]
0000000140cb5eac  498bcf               mov      rcx, r15
0000000140cb5eaf  e84cccffff           call     0x140cb2b00
0000000140cb5eb4  f30f1005846e5d02     movss    xmm0, dword ptr [rip + 0x25d6e84]
0000000140cb5ebc  410f2e06             ucomiss  xmm0, dword ptr [r14]
0000000140cb5ec0  751e                 jne      0x140cb5ee0
0000000140cb5ec2  f30f10057a6e5d02     movss    xmm0, dword ptr [rip + 0x25d6e7a]
0000000140cb5eca  410f2e4604           ucomiss  xmm0, dword ptr [r14 + 4]
0000000140cb5ecf  750f                 jne      0x140cb5ee0
0000000140cb5ed1  f30f10056f6e5d02     movss    xmm0, dword ptr [rip + 0x25d6e6f]
0000000140cb5ed9  410f2e4608           ucomiss  xmm0, dword ptr [r14 + 8]
0000000140cb5ede  740b                 je       0x140cb5eeb
0000000140cb5ee0  498bd6               mov      rdx, r14
0000000140cb5ee3  488bcb               mov      rcx, rbx
0000000140cb5ee6  e855c8feff           call     0x140ca2740
0000000140cb5eeb  0f28050eeb2c02       movaps   xmm0, xmmword ptr [rip + 0x22ceb0e]
0000000140cb5ef2  488d8520010000       lea      rax, [rbp + 0x120]
0000000140cb5ef9  33c9                 xor      ecx, ecx
0000000140cb5efb  48898520030000       mov      qword ptr [rbp + 0x320], rax
0000000140cb5f02  488d8530030000       lea      rax, [rbp + 0x330]
0000000140cb5f09  48898d60070000       mov      qword ptr [rbp + 0x760], rcx
0000000140cb5f10  4c8d8d20010000       lea      r9, [rbp + 0x120]
0000000140cb5f17  48898530070000       mov      qword ptr [rbp + 0x730], rax
0000000140cb5f1e  0f28d7               movaps   xmm2, xmm7
0000000140cb5f21  48c7852803000010000000 mov      qword ptr [rbp + 0x328], 0x10
0000000140cb5f2c  488d5530             lea      rdx, [rbp + 0x30]
0000000140cb5f30  48c7853807000020000000 mov      qword ptr [rbp + 0x738], 0x20
0000000140cb5f3b  498bcf               mov      rcx, r15
0000000140cb5f3e  0f298540070000       movaps   xmmword ptr [rbp + 0x740], xmm0
0000000140cb5f45  0f298550070000       movaps   xmmword ptr [rbp + 0x750], xmm0
0000000140cb5f4c  e8ff990000           call     0x140cbf950
0000000140cb5f51  488d9500010000       lea      rdx, [rbp + 0x100]
0000000140cb5f58  488bcb               mov      rcx, rbx
0000000140cb5f5b  e81087feff           call     0x140c9e670
0000000140cb5f60  418b4d0c             mov      ecx, dword ptr [r13 + 0xc]
0000000140cb5f64  488bf8               mov      rdi, rax
0000000140cb5f67  418b5508             mov      edx, dword ptr [r13 + 8]
0000000140cb5f6b  03c9                 add      ecx, ecx
0000000140cb5f6d  d1f9                 sar      ecx, 1
0000000140cb5f6f  ffc2                 inc      edx
0000000140cb5f71  3bd1                 cmp      edx, ecx
0000000140cb5f73  7e0c                 jle      0x140cb5f81
0000000140cb5f75  498bcd               mov      rcx, r13
0000000140cb5f78  e8830a91ff           call     0x1405c6a00
0000000140cb5f7d  84c0                 test     al, al
0000000140cb5f7f  7416                 je       0x140cb5f97
0000000140cb5f81  49634d08             movsxd   rcx, dword ptr [r13 + 8]
0000000140cb5f85  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000140cb5f88  4803c9               add      rcx, rcx
0000000140cb5f8b  498b4500             mov      rax, qword ptr [r13]
0000000140cb5f8f  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000140cb5f93  41ff4508             inc      dword ptr [r13 + 8]
0000000140cb5f97  488d9510010000       lea      rdx, [rbp + 0x110]
0000000140cb5f9e  488bcb               mov      rcx, rbx
0000000140cb5fa1  e85a93feff           call     0x140c9f300
0000000140cb5fa6  418b4c240c           mov      ecx, dword ptr [r12 + 0xc]
0000000140cb5fab  488bf8               mov      rdi, rax
0000000140cb5fae  418b542408           mov      edx, dword ptr [r12 + 8]
0000000140cb5fb3  03c9                 add      ecx, ecx
0000000140cb5fb5  d1f9                 sar      ecx, 1
0000000140cb5fb7  ffc2                 inc      edx
0000000140cb5fb9  3bd1                 cmp      edx, ecx
0000000140cb5fbb  7e0c                 jle      0x140cb5fc9
0000000140cb5fbd  498bcc               mov      rcx, r12
0000000140cb5fc0  e83b0a91ff           call     0x1405c6a00
0000000140cb5fc5  84c0                 test     al, al
0000000140cb5fc7  7418                 je       0x140cb5fe1
0000000140cb5fc9  49634c2408           movsxd   rcx, dword ptr [r12 + 8]
0000000140cb5fce  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000140cb5fd1  4803c9               add      rcx, rcx
0000000140cb5fd4  498b0424             mov      rax, qword ptr [r12]
0000000140cb5fd8  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000140cb5fdc  41ff442408           inc      dword ptr [r12 + 8]
0000000140cb5fe1  8b460c               mov      eax, dword ptr [rsi + 0xc]
0000000140cb5fe4  8b5608               mov      edx, dword ptr [rsi + 8]
0000000140cb5fe7  03c0                 add      eax, eax
0000000140cb5fe9  d1f8                 sar      eax, 1
0000000140cb5feb  ffc2                 inc      edx
0000000140cb5fed  3bd0                 cmp      edx, eax
0000000140cb5fef  7e10                 jle      0x140cb6001
0000000140cb5ff1  488bce               mov      rcx, rsi
0000000140cb5ff4  e867bf0000           call     0x140cc1f60
0000000140cb5ff9  84c0                 test     al, al
0000000140cb5ffb  7504                 jne      0x140cb6001
0000000140cb5ffd  33ff                 xor      edi, edi
0000000140cb5fff  eb3d                 jmp      0x140cb603e
0000000140cb6001  48634608             movsxd   rax, dword ptr [rsi + 8]
0000000140cb6005  488b0e               mov      rcx, qword ptr [rsi]
0000000140cb6008  4869d010020000       imul     rdx, rax, 0x210
0000000140cb600f  488d4110             lea      rax, [rcx + 0x10]
0000000140cb6013  4803c2               add      rax, rdx
0000000140cb6016  4889040a             mov      qword ptr [rdx + rcx], rax
0000000140cb601a  c7440a0800000000     mov      dword ptr [rdx + rcx + 8], 0
0000000140cb6022  c7440a0c20000080     mov      dword ptr [rdx + rcx + 0xc], 0x80000020
0000000140cb602a  48634e08             movsxd   rcx, dword ptr [rsi + 8]
0000000140cb602e  4869f910020000       imul     rdi, rcx, 0x210
0000000140cb6035  8d4101               lea      eax, [rcx + 1]
0000000140cb6038  48033e               add      rdi, qword ptr [rsi]
0000000140cb603b  894608               mov      dword ptr [rsi + 8], eax
0000000140cb603e  8b853c070000         mov      eax, dword ptr [rbp + 0x73c]
0000000140cb6044  83e801               sub      eax, 1
0000000140cb6047  4c63e0               movsxd   r12, eax
0000000140cb604a  4c89642440           mov      qword ptr [rsp + 0x40], r12
0000000140cb604f  0f8813010000         js       0x140cb6168
0000000140cb6055  4d8bec               mov      r13, r12
0000000140cb6058  49c1e505             shl      r13, 5
0000000140cb605c  0f1f4000             nop      dword ptr [rax]
0000000140cb6060  8b4f0c               mov      ecx, dword ptr [rdi + 0xc]
0000000140cb6063  448b7708             mov      r14d, dword ptr [rdi + 8]
0000000140cb6067  03c9                 add      ecx, ecx
0000000140cb6069  488b8530070000       mov      rax, qword ptr [rbp + 0x730]
0000000140cb6070  41ffc6               inc      r14d
0000000140cb6073  d1f9                 sar      ecx, 1
0000000140cb6075  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000140cb607a  443bf1               cmp      r14d, ecx
0000000140cb607d  0f8ea9000000         jle      0x140cb612c
0000000140cb6083  85c9                 test     ecx, ecx
0000000140cb6085  7410                 je       0x140cb6097
0000000140cb6087  8bc1                 mov      eax, ecx
0000000140cb6089  d1f8                 sar      eax, 1
0000000140cb608b  03c8                 add      ecx, eax
0000000140cb608d  413bce               cmp      ecx, r14d
0000000140cb6090  410f4cce             cmovl    ecx, r14d
0000000140cb6094  448bf1               mov      r14d, ecx
0000000140cb6097  418bd6               mov      edx, r14d
0000000140cb609a  488d0d77bcd402       lea      rcx, [rip + 0x2d4bc77]
0000000140cb60a1  c1e204               shl      edx, 4
0000000140cb60a4  41b801000000         mov      r8d, 1
0000000140cb60aa  e8e1d3f600           call     0x141c23490
0000000140cb60af  33f6                 xor      esi, esi
0000000140cb60b1  488bc8               mov      rcx, rax
0000000140cb60b4  4885c0               test     rax, rax
0000000140cb60b7  410f45f6             cmovne   esi, r14d
0000000140cb60bb  7405                 je       0x140cb60c2
0000000140cb60bd  4533f6               xor      r14d, r14d
0000000140cb60c0  eb17                 jmp      0x140cb60d9
0000000140cb60c2  8b470c               mov      eax, dword ptr [rdi + 0xc]
0000000140cb60c5  448bf0               mov      r14d, eax
0000000140cb60c8  488b0f               mov      rcx, qword ptr [rdi]
0000000140cb60cb  41c1ee1f             shr      r14d, 0x1f
0000000140cb60cf  8d3400               lea      esi, [rax + rax]
0000000140cb60d2  d1fe                 sar      esi, 1
0000000140cb60d4  4885c9               test     rcx, rcx
0000000140cb60d7  746e                 je       0x140cb6147
0000000140cb60d9  448b6708             mov      r12d, dword ptr [rdi + 8]
0000000140cb60dd  413bf4               cmp      esi, r12d
0000000140cb60e0  488b17               mov      rdx, qword ptr [rdi]
0000000140cb60e3  440f4ce6             cmovl    r12d, esi
0000000140cb60e7  4d63c4               movsxd   r8, r12d
0000000140cb60ea  49c1e004             shl      r8, 4
0000000140cb60ee  e8bd812402           call     0x142efe2b0
0000000140cb60f3  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000140cb60f7  4889442458           mov      qword ptr [rsp + 0x58], rax
0000000140cb60fc  7c14                 jl       0x140cb6112
0000000140cb60fe  488b17               mov      rdx, qword ptr [rdi]
0000000140cb6101  488d0d10bcd402       lea      rcx, [rip + 0x2d4bc10]
0000000140cb6108  e883208cff           call     0x140578190
0000000140cb610d  488b442458           mov      rax, qword ptr [rsp + 0x58]
0000000140cb6112  0fbaf61f             btr      esi, 0x1f
0000000140cb6116  41c1e61f             shl      r14d, 0x1f
0000000140cb611a  410bf6               or       esi, r14d
0000000140cb611d  44896708             mov      dword ptr [rdi + 8], r12d
0000000140cb6121  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
0000000140cb6126  89770c               mov      dword ptr [rdi + 0xc], esi
0000000140cb6129  488907               mov      qword ptr [rdi], rax
0000000140cb612c  48634f08             movsxd   rcx, dword ptr [rdi + 8]
0000000140cb6130  488b542450           mov      rdx, qword ptr [rsp + 0x50]
0000000140cb6135  4803c9               add      rcx, rcx
0000000140cb6138  488b07               mov      rax, qword ptr [rdi]
0000000140cb613b  420f10042a           movups   xmm0, xmmword ptr [rdx + r13]
0000000140cb6140  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000140cb6144  ff4708               inc      dword ptr [rdi + 8]
0000000140cb6147  49ffcc               dec      r12
0000000140cb614a  4983ed20             sub      r13, 0x20
0000000140cb614e  4c89642440           mov      qword ptr [rsp + 0x40], r12
0000000140cb6153  4d85e4               test     r12, r12
0000000140cb6156  0f8904ffffff         jns      0x140cb6060
0000000140cb615c  4c8b75c0             mov      r14, qword ptr [rbp - 0x40]
0000000140cb6160  488b75c8             mov      rsi, qword ptr [rbp - 0x38]
0000000140cb6164  4c8b6dd0             mov      r13, qword ptr [rbp - 0x30]
0000000140cb6168  488b8d30070000       mov      rcx, qword ptr [rbp + 0x730]
0000000140cb616f  488d8530030000       lea      rax, [rbp + 0x330]
0000000140cb6176  483bc8               cmp      rcx, rax
0000000140cb6179  7405                 je       0x140cb6180
0000000140cb617b  e8807dff01           call     0x142cadf00
0000000140cb6180  488b8d20030000       mov      rcx, qword ptr [rbp + 0x320]
0000000140cb6187  488d8520010000       lea      rax, [rbp + 0x120]
0000000140cb618e  483bc8               cmp      rcx, rax
0000000140cb6191  7405                 je       0x140cb6198
0000000140cb6193  e8687dff01           call     0x142cadf00
0000000140cb6198  8b442438             mov      eax, dword ptr [rsp + 0x38]
0000000140cb619c  4c8b65e0             mov      r12, qword ptr [rbp - 0x20]
0000000140cb61a0  ffc0                 inc      eax
0000000140cb61a2  89442438             mov      dword ptr [rsp + 0x38], eax
0000000140cb61a6  3b44243c             cmp      eax, dword ptr [rsp + 0x3c]
0000000140cb61aa  0f8c20faffff         jl       0x140cb5bd0
0000000140cb61b0  440f289c2480fe0000   movaps   xmm11, xmmword ptr [rsp + 0xfe80]
0000000140cb61b9  33f6                 xor      esi, esi
0000000140cb61bb  440f28942490fe0000   movaps   xmm10, xmmword ptr [rsp + 0xfe90]
0000000140cb61c4  440f288c24a0fe0000   movaps   xmm9, xmmword ptr [rsp + 0xfea0]
0000000140cb61cd  440f288424b0fe0000   movaps   xmm8, xmmword ptr [rsp + 0xfeb0]
0000000140cb61d6  8b5c2448             mov      ebx, dword ptr [rsp + 0x48]
0000000140cb61da  0f287500             movaps   xmm6, xmmword ptr [rbp]
0000000140cb61de  488b7df0             mov      rdi, qword ptr [rbp - 0x10]
0000000140cb61e2  4c8b642460           mov      r12, qword ptr [rsp + 0x60]
0000000140cb61e7  440fb66c2431         movzx    r13d, byte ptr [rsp + 0x31]
0000000140cb61ed  498d97d0100000       lea      rdx, [r15 + 0x10d0]
0000000140cb61f4  498bcc               mov      rcx, r12
0000000140cb61f7  e874cc99ff           call     0x140652e70
0000000140cb61fc  0f28bc24c0fe0000     movaps   xmm7, xmmword ptr [rsp + 0xfec0]
0000000140cb6204  4c8bb424e8fe0000     mov      r14, qword ptr [rsp + 0xfee8]
0000000140cb620c  4c8ba424f8fe0000     mov      r12, qword ptr [rsp + 0xfef8]
0000000140cb6214  4885ff               test     rdi, rdi
0000000140cb6217  740b                 je       0x140cb6224
0000000140cb6219  0fb6442430           movzx    eax, byte ptr [rsp + 0x30]
0000000140cb621e  8887410d0000         mov      byte ptr [rdi + 0xd41], al
0000000140cb6224  498d8fd0100000       lea      rcx, [r15 + 0x10d0]
0000000140cb622b  488d9570070000       lea      rdx, [rbp + 0x770]
0000000140cb6232  e839cc99ff           call     0x140652e70
0000000140cb6237  0fb6442432           movzx    eax, byte ptr [rsp + 0x32]
0000000140cb623c  410fb6d5             movzx    edx, r13b
0000000140cb6240  41888758060000       mov      byte ptr [r15 + 0x658], al
0000000140cb6247  498bcf               mov      rcx, r15
0000000140cb624a  0fb6442433           movzx    eax, byte ptr [rsp + 0x33]
0000000140cb624f  41888759060000       mov      byte ptr [r15 + 0x659], al
0000000140cb6256  f3450f11b710060000   movss    dword ptr [r15 + 0x610], xmm14
0000000140cb625f  4588af52060000       mov      byte ptr [r15 + 0x652], r13b
0000000140cb6266  e8552effff           call     0x140ca90c0
0000000140cb626b  0fb6442434           movzx    eax, byte ptr [rsp + 0x34]
0000000140cb6270  488d5500             lea      rdx, [rbp]
0000000140cb6274  498b8fd81a0000       mov      rcx, qword ptr [r15 + 0x1ad8]
0000000140cb627b  418887771a0000       mov      byte ptr [r15 + 0x1a77], al
0000000140cb6282  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000140cb6287  498987b0190000       mov      qword ptr [r15 + 0x19b0], rax
0000000140cb628e  8b44244c             mov      eax, dword ptr [rsp + 0x4c]
0000000140cb6292  f3450f11afb8190000   movss    dword ptr [r15 + 0x19b8], xmm13
0000000140cb629b  41895f78             mov      dword ptr [r15 + 0x78], ebx
0000000140cb629f  4189477c             mov      dword ptr [r15 + 0x7c], eax
0000000140cb62a3  450f11bf80000000     movups   xmmword ptr [r15 + 0x80], xmm15
0000000140cb62ab  410f11b790000000     movups   xmmword ptr [r15 + 0x90], xmm6
0000000140cb62b3  440f296500           movaps   xmmword ptr [rbp], xmm12
0000000140cb62b8  e8f36e0002           call     0x142cbd1b0
0000000140cb62bd  498b07               mov      rax, qword ptr [r15]
0000000140cb62c0  498bcf               mov      rcx, r15
0000000140cb62c3  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cb62c9  488d8d20090000       lea      rcx, [rbp + 0x920]
0000000140cb62d0  e80bac96ff           call     0x140620ee0
0000000140cb62d5  488b95d8080000       mov      rdx, qword ptr [rbp + 0x8d8]
0000000140cb62dc  440f28bc2440fe0000   movaps   xmm15, xmmword ptr [rsp + 0xfe40]
0000000140cb62e5  440f28b42450fe0000   movaps   xmm14, xmmword ptr [rsp + 0xfe50]
0000000140cb62ee  440f28ac2460fe0000   movaps   xmm13, xmmword ptr [rsp + 0xfe60]
0000000140cb62f7  440f28a42470fe0000   movaps   xmm12, xmmword ptr [rsp + 0xfe70]
0000000140cb6300  0f28b424d0fe0000     movaps   xmm6, xmmword ptr [rsp + 0xfed0]
0000000140cb6308  4c8bbc24e0fe0000     mov      r15, qword ptr [rsp + 0xfee0]
0000000140cb6310  4c8bac24f0fe0000     mov      r13, qword ptr [rsp + 0xfef0]
0000000140cb6318  488bbc2400ff0000     mov      rdi, qword ptr [rsp + 0xff00]
0000000140cb6320  488b9c2438ff0000     mov      rbx, qword ptr [rsp + 0xff38]
0000000140cb6328  4885d2               test     rdx, rdx
0000000140cb632b  7426                 je       0x140cb6353
0000000140cb632d  83bde408000000       cmp      dword ptr [rbp + 0x8e4], 0
0000000140cb6334  7c1d                 jl       0x140cb6353
0000000140cb6336  488d0ddbb9d402       lea      rcx, [rip + 0x2d4b9db]
0000000140cb633d  e84e1e8cff           call     0x140578190
0000000140cb6342  81a5e408000000000080 and      dword ptr [rbp + 0x8e4], 0x80000000
0000000140cb634c  4889b5d8080000       mov      qword ptr [rbp + 0x8d8], rsi
0000000140cb6353  488b9520fc0000       mov      rdx, qword ptr [rbp + 0xfc20]
0000000140cb635a  89b5e0080000         mov      dword ptr [rbp + 0x8e0], esi
0000000140cb6360  4885d2               test     rdx, rdx
0000000140cb6363  7426                 je       0x140cb638b
0000000140cb6365  83bd2cfc000000       cmp      dword ptr [rbp + 0xfc2c], 0
0000000140cb636c  7c1d                 jl       0x140cb638b
0000000140cb636e  488d0da3b9d402       lea      rcx, [rip + 0x2d4b9a3]
0000000140cb6375  e8161e8cff           call     0x140578190
0000000140cb637a  81a52cfc000000000080 and      dword ptr [rbp + 0xfc2c], 0x80000000
0000000140cb6384  4889b520fc0000       mov      qword ptr [rbp + 0xfc20], rsi
0000000140cb638b  488d8de00b0000       lea      rcx, [rbp + 0xbe0]
0000000140cb6392  89b528fc0000         mov      dword ptr [rbp + 0xfc28], esi
0000000140cb6398  e863380300           call     0x140ce9c00
0000000140cb639d  488b8d30fd0000       mov      rcx, qword ptr [rbp + 0xfd30]
0000000140cb63a4  4833cc               xor      rcx, rsp
0000000140cb63a7  e894d9a001           call     0x1426c3d40
0000000140cb63ac  4881c408ff0000       add      rsp, 0xff08
0000000140cb63b3  5e                   pop      rsi
0000000140cb63b4  5d                   pop      rbp
0000000140cb63b5  c3                   ret      
