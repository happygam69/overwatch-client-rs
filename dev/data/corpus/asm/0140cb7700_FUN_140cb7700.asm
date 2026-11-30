; 0x140cb7700..0x140cb7eb3 linear .pdata disassembly
0000000140cb7700  4055                 push     rbp
0000000140cb7702  57                   push     rdi
0000000140cb7703  488d6c24b1           lea      rbp, [rsp - 0x4f]
0000000140cb7708  4881ec88000000       sub      rsp, 0x88
0000000140cb770f  488bf9               mov      rdi, rcx
0000000140cb7712  83fa04               cmp      edx, 4
0000000140cb7715  740d                 je       0x140cb7724
0000000140cb7717  0fb7c2               movzx    eax, dx
0000000140cb771a  4881c488000000       add      rsp, 0x88
0000000140cb7721  5f                   pop      rdi
0000000140cb7722  5d                   pop      rbp
0000000140cb7723  c3                   ret      
0000000140cb7724  48899c24a0000000     mov      qword ptr [rsp + 0xa0], rbx
0000000140cb772c  4c8d4d6f             lea      r9, [rbp + 0x6f]
0000000140cb7730  4889b42480000000     mov      qword ptr [rsp + 0x80], rsi
0000000140cb7738  4c8d4577             lea      r8, [rbp + 0x77]
0000000140cb773c  4c89642478           mov      qword ptr [rsp + 0x78], r12
0000000140cb7741  488d55ff             lea      rdx, [rbp - 1]
0000000140cb7745  4c896c2470           mov      qword ptr [rsp + 0x70], r13
0000000140cb774a  488d4df7             lea      rcx, [rbp - 9]
0000000140cb774e  4c89742468           mov      qword ptr [rsp + 0x68], r14
0000000140cb7753  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000140cb7758  e8b325faff           call     0x140c59d10
0000000140cb775d  448b456f             mov      r8d, dword ptr [rbp + 0x6f]
0000000140cb7761  49be3333333333333333 movabs   r14, 0x3333333333333333
0000000140cb776b  8b4d77               mov      ecx, dword ptr [rbp + 0x77]
0000000140cb776e  49bf5555555555555555 movabs   r15, 0x5555555555555555
0000000140cb7778  49bc0f0f0f0f0f0f0f0f movabs   r12, 0xf0f0f0f0f0f0f0f
0000000140cb7782  49bd0101010101010101 movabs   r13, 0x101010101010101
0000000140cb778c  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000140cb7794  488bf2               mov      rsi, rdx
0000000140cb7797  482355ff             and      rdx, qword ptr [rbp - 1]
0000000140cb779b  482375f7             and      rsi, qword ptr [rbp - 9]
0000000140cb779f  488bc2               mov      rax, rdx
0000000140cb77a2  48d1e8               shr      rax, 1
0000000140cb77a5  4923c7               and      rax, r15
0000000140cb77a8  48d3ee               shr      rsi, cl
0000000140cb77ab  482bd0               sub      rdx, rax
0000000140cb77ae  488bc2               mov      rax, rdx
0000000140cb77b1  4923d6               and      rdx, r14
0000000140cb77b4  48c1e802             shr      rax, 2
0000000140cb77b8  4923c6               and      rax, r14
0000000140cb77bb  4803c2               add      rax, rdx
0000000140cb77be  488bc8               mov      rcx, rax
0000000140cb77c1  48c1e904             shr      rcx, 4
0000000140cb77c5  4803c8               add      rcx, rax
0000000140cb77c8  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000140cb77d1  4923cc               and      rcx, r12
0000000140cb77d4  490fafcd             imul     rcx, r13
0000000140cb77d8  48c1e938             shr      rcx, 0x38
0000000140cb77dc  4803c8               add      rcx, rax
0000000140cb77df  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cb77e6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb77ea  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb77f4  48c1ca38             ror      rdx, 0x38
0000000140cb77f8  488d4d7f             lea      rcx, [rbp + 0x7f]
0000000140cb77fc  4803d0               add      rdx, rax
0000000140cb77ff  488b05921dec02       mov      rax, qword ptr [rip + 0x2ec1d92]
0000000140cb7806  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb780d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb7817  4833d0               xor      rdx, rax
0000000140cb781a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb7824  482bd0               sub      rdx, rax
0000000140cb7827  0fb605c508b902       movzx    eax, byte ptr [rip + 0x2b908c5]
0000000140cb782e  4833d0               xor      rdx, rax
0000000140cb7831  4889557f             mov      qword ptr [rbp + 0x7f], rdx
0000000140cb7835  e806bc88ff           call     0x140543440
0000000140cb783a  660f1f440000         nop      word ptr [rax + rax]
0000000140cb7840  7316                 jae      0x140cb7858
0000000140cb7842  86e4                 xchg     ah, ah
0000000140cb7844  7217                 jb       0x140cb785d
0000000140cb7846  90                   nop      
0000000140cb7847  90                   nop      
0000000140cb7848  c7c263427320         mov      edx, 0x20734263
0000000140cb784e  c6c7f5               mov      bh, 0xf5
0000000140cb7851  c6c058               mov      al, 0x58
0000000140cb7854  81c75fda73f2         add      edi, 0xf273da5f
0000000140cb785a  81ef9b721568         sub      edi, 0x6815729b
0000000140cb7860  f6db                 neg      bl
0000000140cb7862  80ed6b               sub      ch, 0x6b
0000000140cb7865  0f31                 rdtsc    
0000000140cb7867  54                   push     rsp
0000000140cb7868  80c166               add      cl, 0x66
0000000140cb786b  52                   push     rdx
0000000140cb786c  0f87730b0100         ja       0x140cc83e5
0000000140cb7872  0f80eb050100         jo       0x140cc7e63
0000000140cb7878  18a1d6488b45         sbb      byte ptr [rcx + 0x458b48d6], ah
0000000140cb787e  7ff7                 jg       0x140cb7877
0000000140cb7880  de488b               fimul    word ptr [rax - 0x75]
0000000140cb7883  d848c1               fmul     dword ptr [rax - 0x3f]
0000000140cb7886  e81548c1e3           call     0x1248cc0a0
0000000140cb788b  2b480b               sub      ecx, dword ptr [rax + 0xb]
0000000140cb788e  d84863               fmul     dword ptr [rax + 0x63]
0000000140cb7891  c6                   .byte    0xc6
0000000140cb7892  4823d8               and      rbx, rax
0000000140cb7895  0f858c020000         jne      0x140cb7b27
0000000140cb789b  33d2                 xor      edx, edx
0000000140cb789d  488bcf               mov      rcx, rdi
0000000140cb78a0  e8db50faff           call     0x140c5c980
0000000140cb78a5  488bd8               mov      rbx, rax
0000000140cb78a8  4885c0               test     rax, rax
0000000140cb78ab  0f842a010000         je       0x140cb79db
0000000140cb78b1  4c8d4d7f             lea      r9, [rbp + 0x7f]
0000000140cb78b5  4c8d45e7             lea      r8, [rbp - 0x19]
0000000140cb78b9  488d550f             lea      rdx, [rbp + 0xf]
0000000140cb78bd  488d4d07             lea      rcx, [rbp + 7]
0000000140cb78c1  e84a24faff           call     0x140c59d10
0000000140cb78c6  448b457f             mov      r8d, dword ptr [rbp + 0x7f]
0000000140cb78ca  8b4de7               mov      ecx, dword ptr [rbp - 0x19]
0000000140cb78cd  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb78d5  488bf2               mov      rsi, rdx
0000000140cb78d8  4823550f             and      rdx, qword ptr [rbp + 0xf]
0000000140cb78dc  48237507             and      rsi, qword ptr [rbp + 7]
0000000140cb78e0  488bc2               mov      rax, rdx
0000000140cb78e3  48d1e8               shr      rax, 1
0000000140cb78e6  4923c7               and      rax, r15
0000000140cb78e9  48d3ee               shr      rsi, cl
0000000140cb78ec  482bd0               sub      rdx, rax
0000000140cb78ef  488bc2               mov      rax, rdx
0000000140cb78f2  4923d6               and      rdx, r14
0000000140cb78f5  48c1e802             shr      rax, 2
0000000140cb78f9  4923c6               and      rax, r14
0000000140cb78fc  4803c2               add      rax, rdx
0000000140cb78ff  488bc8               mov      rcx, rax
0000000140cb7902  48c1e904             shr      rcx, 4
0000000140cb7906  4803c8               add      rcx, rax
0000000140cb7909  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb7912  4923cc               and      rcx, r12
0000000140cb7915  490fafcd             imul     rcx, r13
0000000140cb7919  48c1e938             shr      rcx, 0x38
0000000140cb791d  4803c8               add      rcx, rax
0000000140cb7920  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb7927  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb792b  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb7935  48c1ca38             ror      rdx, 0x38
0000000140cb7939  488d4def             lea      rcx, [rbp - 0x11]
0000000140cb793d  4803d0               add      rdx, rax
0000000140cb7940  488b05511cec02       mov      rax, qword ptr [rip + 0x2ec1c51]
0000000140cb7947  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb794e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb7958  4833d0               xor      rdx, rax
0000000140cb795b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb7965  482bd0               sub      rdx, rax
0000000140cb7968  0fb6058407b902       movzx    eax, byte ptr [rip + 0x2b90784]
0000000140cb796f  4833d0               xor      rdx, rax
0000000140cb7972  488955ef             mov      qword ptr [rbp - 0x11], rdx
0000000140cb7976  e8c5ba88ff           call     0x140543440
0000000140cb797b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cb7980  7d0a                 jge      0x140cb798c
0000000140cb7982  c0ea00               shr      dl, 0
0000000140cb7985  7c34                 jl       0x140cb79bb
0000000140cb7987  90                   nop      
0000000140cb7988  90                   nop      
0000000140cb7989  81c34e7d2dae         add      ebx, 0xae2d7d4e
0000000140cb798f  56                   push     rsi
0000000140cb7990  80ef52               sub      bh, 0x52
0000000140cb7993  56                   push     rsi
0000000140cb7994  80c561               add      ch, 0x61
0000000140cb7997  57                   push     rdi
0000000140cb7998  80ea3c               sub      dl, 0x3c
0000000140cb799b  7487                 je       0x140cb7924
0000000140cb799d  5a                   pop      rdx
0000000140cb799e  c6c712               mov      bh, 0x12
0000000140cb79a1  c6c795               mov      bh, 0x95
0000000140cb79a4  e8b8d70000           call     0x140cc5161
0000000140cb79a9  80eb9e               sub      bl, 0x9e
0000000140cb79ac  0f31                 rdtsc    
0000000140cb79ae  e86cd00000           call     0x140cc4a1f
0000000140cb79b3  0f8c866d0000         jl       0x140cbe73f
0000000140cb79b9  8a95488b45ef         mov      dl, byte ptr [rbp - 0x10ba74b8]
0000000140cb79bf  f7de                 neg      esi
0000000140cb79c1  488bd8               mov      rbx, rax
0000000140cb79c4  48c1e815             shr      rax, 0x15
0000000140cb79c8  48c1e32b             shl      rbx, 0x2b
0000000140cb79cc  480bd8               or       rbx, rax
0000000140cb79cf  4863c6               movsxd   rax, esi
0000000140cb79d2  4823d8               and      rbx, rax
0000000140cb79d5  0f854c010000         jne      0x140cb7b27
0000000140cb79db  33d2                 xor      edx, edx
0000000140cb79dd  488bcf               mov      rcx, rdi
0000000140cb79e0  e89b4ffaff           call     0x140c5c980
0000000140cb79e5  488bf8               mov      rdi, rax
0000000140cb79e8  4885c0               test     rax, rax
0000000140cb79eb  0f848f040000         je       0x140cb7e80
0000000140cb79f1  4c8d4d6f             lea      r9, [rbp + 0x6f]
0000000140cb79f5  4c8d4577             lea      r8, [rbp + 0x77]
0000000140cb79f9  488d5507             lea      rdx, [rbp + 7]
0000000140cb79fd  488d4d0f             lea      rcx, [rbp + 0xf]
0000000140cb7a01  e89a75f9ff           call     0x140c4efa0
0000000140cb7a06  448b456f             mov      r8d, dword ptr [rbp + 0x6f]
0000000140cb7a0a  8b4d77               mov      ecx, dword ptr [rbp + 0x77]
0000000140cb7a0d  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000140cb7a15  488bda               mov      rbx, rdx
0000000140cb7a18  48235507             and      rdx, qword ptr [rbp + 7]
0000000140cb7a1c  48235d0f             and      rbx, qword ptr [rbp + 0xf]
0000000140cb7a20  488bc2               mov      rax, rdx
0000000140cb7a23  48d1e8               shr      rax, 1
0000000140cb7a26  4923c7               and      rax, r15
0000000140cb7a29  48d3eb               shr      rbx, cl
0000000140cb7a2c  482bd0               sub      rdx, rax
0000000140cb7a2f  488bc2               mov      rax, rdx
0000000140cb7a32  4923d6               and      rdx, r14
0000000140cb7a35  48c1e802             shr      rax, 2
0000000140cb7a39  4923c6               and      rax, r14
0000000140cb7a3c  4803c2               add      rax, rdx
0000000140cb7a3f  488bc8               mov      rcx, rax
0000000140cb7a42  48c1e904             shr      rcx, 4
0000000140cb7a46  4803c8               add      rcx, rax
0000000140cb7a49  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000140cb7a52  4923cc               and      rcx, r12
0000000140cb7a55  490fafcd             imul     rcx, r13
0000000140cb7a59  48c1e938             shr      rcx, 0x38
0000000140cb7a5d  4803c8               add      rcx, rax
0000000140cb7a60  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cb7a67  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb7a6b  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb7a75  48c1ca38             ror      rdx, 0x38
0000000140cb7a79  488d4d7f             lea      rcx, [rbp + 0x7f]
0000000140cb7a7d  4803d0               add      rdx, rax
0000000140cb7a80  488b05111bec02       mov      rax, qword ptr [rip + 0x2ec1b11]
0000000140cb7a87  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb7a8e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb7a98  4833d0               xor      rdx, rax
0000000140cb7a9b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb7aa5  482bd0               sub      rdx, rax
0000000140cb7aa8  0fb6054406b902       movzx    eax, byte ptr [rip + 0x2b90644]
0000000140cb7aaf  4833d0               xor      rdx, rax
0000000140cb7ab2  4889557f             mov      qword ptr [rbp + 0x7f], rdx
0000000140cb7ab6  e885b988ff           call     0x140543440
0000000140cb7abb  0f1f440000           nop      dword ptr [rax + rax]
0000000140cb7ac0  f9                   stc      
0000000140cb7ac1  8af6                 mov      dh, dh
0000000140cb7ac3  7633                 jbe      0x140cb7af8
0000000140cb7ac5  90                   nop      
0000000140cb7ac6  90                   nop      
0000000140cb7ac7  c7c50f14e908         mov      ebp, 0x8e9140f
0000000140cb7acd  f6da                 neg      dl
0000000140cb7acf  81ebd50d1896         sub      ebx, 0x96180dd5
0000000140cb7ad5  c6c19f               mov      cl, 0x9f
0000000140cb7ad8  c7c19135747a         mov      ecx, 0x7a743591
0000000140cb7ade  7e62                 jle      0x140cb7b42
0000000140cb7ae0  0f8e378b0100         jle      0x140cd061d
0000000140cb7ae6  6af1                 push     -0xf
0000000140cb7ae8  7d76                 jge      0x140cb7b60
0000000140cb7aea  c7c64f22aafe         mov      esi, 0xfeaa224f
0000000140cb7af0  83c598               add      ebp, -0x68
0000000140cb7af3  f6dd                 neg      ch
0000000140cb7af5  c1903390eb0048       rcl      dword ptr [rax + 0xeb9033], 0x48
0000000140cb7afc  8b457f               mov      eax, dword ptr [rbp + 0x7f]
0000000140cb7aff  f7db                 neg      ebx
0000000140cb7b01  488bc8               mov      rcx, rax
0000000140cb7b04  48c1e815             shr      rax, 0x15
0000000140cb7b08  48c1e12b             shl      rcx, 0x2b
0000000140cb7b0c  480bc8               or       rcx, rax
0000000140cb7b0f  4863c3               movsxd   rax, ebx
0000000140cb7b12  4823c8               and      rcx, rax
0000000140cb7b15  0f8465030000         je       0x140cb7e80
0000000140cb7b1b  0fbe81fa000000       movsx    eax, byte ptr [rcx + 0xfa]
0000000140cb7b22  e95e030000           jmp      0x140cb7e85
0000000140cb7b27  488b7f28             mov      rdi, qword ptr [rdi + 0x28]
0000000140cb7b2b  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
0000000140cb7b35  8b9bd8000000         mov      ebx, dword ptr [rbx + 0xd8]
0000000140cb7b3b  482bf9               sub      rdi, rcx
0000000140cb7b3e  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
0000000140cb7b48  4833f9               xor      rdi, rcx
0000000140cb7b4b  48b909439125fcebe8b9 movabs   rcx, 0xb9e8ebfc25914309
0000000140cb7b55  4803f9               add      rdi, rcx
0000000140cb7b58  488d4d0f             lea      rcx, [rbp + 0xf]
0000000140cb7b5c  0fb65708             movzx    edx, byte ptr [rdi + 8]
0000000140cb7b60  4c8d470c             lea      r8, [rdi + 0xc]
0000000140cb7b64  e827fa8aff           call     0x140567590
0000000140cb7b69  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
0000000140cb7b6d  48b872c09b0b3501cc73 movabs   rax, 0x73cc01350b9bc072
0000000140cb7b77  4833c8               xor      rcx, rax
0000000140cb7b7a  48ba0c6c111d537a3118 movabs   rdx, 0x18317a531d116c0c
0000000140cb7b84  48b8d35b4c36bd4d4e70 movabs   rax, 0x704e4dbd364c5bd3
0000000140cb7b8e  4533c0               xor      r8d, r8d
0000000140cb7b91  4803c8               add      rcx, rax
0000000140cb7b94  8bc3                 mov      eax, ebx
0000000140cb7b96  25ff0f0000           and      eax, 0xfff
0000000140cb7b9b  48c1c926             ror      rcx, 0x26
0000000140cb7b9f  48c1e004             shl      rax, 4
0000000140cb7ba3  4803c2               add      rax, rdx
0000000140cb7ba6  8b540808             mov      edx, dword ptr [rax + rcx + 8]
0000000140cb7baa  85d2                 test     edx, edx
0000000140cb7bac  7423                 je       0x140cb7bd1
0000000140cb7bae  488b0c08             mov      rcx, qword ptr [rax + rcx]
0000000140cb7bb2  ffca                 dec      edx
0000000140cb7bb4  48c1e204             shl      rdx, 4
0000000140cb7bb8  4803d1               add      rdx, rcx
0000000140cb7bbb  483bca               cmp      rcx, rdx
0000000140cb7bbe  7711                 ja       0x140cb7bd1
0000000140cb7bc0  3919                 cmp      dword ptr [rcx], ebx
0000000140cb7bc2  0f8465010000         je       0x140cb7d2d
0000000140cb7bc8  4883c110             add      rcx, 0x10
0000000140cb7bcc  483bca               cmp      rcx, rdx
0000000140cb7bcf  76ef                 jbe      0x140cb7bc0
0000000140cb7bd1  498bd8               mov      rbx, r8
0000000140cb7bd4  4438450f             cmp      byte ptr [rbp + 0xf], r8b
0000000140cb7bd8  7418                 je       0x140cb7bf2
0000000140cb7bda  488b4d17             mov      rcx, qword ptr [rbp + 0x17]
0000000140cb7bde  8b01                 mov      eax, dword ptr [rcx]
0000000140cb7be0  90                   nop      
0000000140cb7be1  0500f0ffff           add      eax, 0xfffff000
0000000140cb7be6  a900f0ffff           test     eax, 0xfffff000
0000000140cb7beb  440f45c0             cmovne   r8d, eax
0000000140cb7bef  448701               xchg     dword ptr [rcx], r8d
0000000140cb7bf2  4885db               test     rbx, rbx
0000000140cb7bf5  0f843b010000         je       0x140cb7d36
0000000140cb7bfb  4c8d4d6f             lea      r9, [rbp + 0x6f]
0000000140cb7bff  4c8d4577             lea      r8, [rbp + 0x77]
0000000140cb7c03  488d5507             lea      rdx, [rbp + 7]
0000000140cb7c07  488d4d0f             lea      rcx, [rbp + 0xf]
0000000140cb7c0b  e89073f9ff           call     0x140c4efa0
0000000140cb7c10  448b456f             mov      r8d, dword ptr [rbp + 0x6f]
0000000140cb7c14  48be31946f482d45794d movabs   rsi, 0x4d79452d486f9431
0000000140cb7c1e  8b4d77               mov      ecx, dword ptr [rbp + 0x77]
0000000140cb7c21  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb7c29  488bfa               mov      rdi, rdx
0000000140cb7c2c  48235507             and      rdx, qword ptr [rbp + 7]
0000000140cb7c30  48237d0f             and      rdi, qword ptr [rbp + 0xf]
0000000140cb7c34  488bc2               mov      rax, rdx
0000000140cb7c37  48d1e8               shr      rax, 1
0000000140cb7c3a  4923c7               and      rax, r15
0000000140cb7c3d  48d3ef               shr      rdi, cl
0000000140cb7c40  482bd0               sub      rdx, rax
0000000140cb7c43  488bc2               mov      rax, rdx
0000000140cb7c46  4923d6               and      rdx, r14
0000000140cb7c49  48c1e802             shr      rax, 2
0000000140cb7c4d  4923c6               and      rax, r14
0000000140cb7c50  4803c2               add      rax, rdx
0000000140cb7c53  488bc8               mov      rcx, rax
0000000140cb7c56  48c1e904             shr      rcx, 4
0000000140cb7c5a  4803c8               add      rcx, rax
0000000140cb7c5d  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb7c66  4923cc               and      rcx, r12
0000000140cb7c69  490fafcd             imul     rcx, r13
0000000140cb7c6d  48c1e938             shr      rcx, 0x38
0000000140cb7c71  4803c8               add      rcx, rax
0000000140cb7c74  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb7c7b  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb7c7f  488d4d7f             lea      rcx, [rbp + 0x7f]
0000000140cb7c83  488b050e19ec02       mov      rax, qword ptr [rip + 0x2ec190e]
0000000140cb7c8a  48c1ca38             ror      rdx, 0x38
0000000140cb7c8e  4803d6               add      rdx, rsi
0000000140cb7c91  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb7c98  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb7ca2  4833d0               xor      rdx, rax
0000000140cb7ca5  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb7caf  482bd0               sub      rdx, rax
0000000140cb7cb2  0fb6053a04b902       movzx    eax, byte ptr [rip + 0x2b9043a]
0000000140cb7cb9  4833d0               xor      rdx, rax
0000000140cb7cbc  4889557f             mov      qword ptr [rbp + 0x7f], rdx
0000000140cb7cc0  e87bb788ff           call     0x140543440
0000000140cb7cc5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb7cd0  772d                 ja       0x140cb7cff
0000000140cb7cd2  86f6                 xchg     dh, dh
0000000140cb7cd4  761b                 jbe      0x140cb7cf1
0000000140cb7cd6  90                   nop      
0000000140cb7cd7  90                   nop      
0000000140cb7cd8  6690                 nop      
0000000140cb7cda  c6c523               mov      ch, 0x23
0000000140cb7cdd  c7c790772996         mov      edi, 0x96297790
0000000140cb7ce3  0f31                 rdtsc    
0000000140cb7ce5  83c1f1               add      ecx, -0xf
0000000140cb7ce8  80c76a               add      bh, 0x6a
0000000140cb7ceb  7ada                 jp       0x140cb7cc7
0000000140cb7ced  83c0a3               add      eax, -0x5d
0000000140cb7cf0  e876030000           call     0x140cb806b
0000000140cb7cf5  e876130100           call     0x140cc9070
0000000140cb7cfa  6a1e                 push     0x1e
0000000140cb7cfc  81c66390ebdd         add      esi, 0xddeb9063
0000000140cb7d02  81c01c30735d         add      eax, 0x5d73301c
0000000140cb7d08  03b4ab488b457f       add      esi, dword ptr [rbx + rbp*4 + 0x7f458b48]
0000000140cb7d0f  f7df                 neg      edi
0000000140cb7d11  488bd0               mov      rdx, rax
0000000140cb7d14  48c1e815             shr      rax, 0x15
0000000140cb7d18  48c1e22b             shl      rdx, 0x2b
0000000140cb7d1c  480bd0               or       rdx, rax
0000000140cb7d1f  4863c7               movsxd   rax, edi
0000000140cb7d22  4823d0               and      rdx, rax
0000000140cb7d25  0f854c010000         jne      0x140cb7e77
0000000140cb7d2b  eb13                 jmp      0x140cb7d40
0000000140cb7d2d  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cb7d31  e99efeffff           jmp      0x140cb7bd4
0000000140cb7d36  48be31946f482d45794d movabs   rsi, 0x4d79452d486f9431
0000000140cb7d40  33d2                 xor      edx, edx
0000000140cb7d42  488bcb               mov      rcx, rbx
0000000140cb7d45  e8364cfaff           call     0x140c5c980
0000000140cb7d4a  488bf8               mov      rdi, rax
0000000140cb7d4d  4885c0               test     rax, rax
0000000140cb7d50  0f842a010000         je       0x140cb7e80
0000000140cb7d56  4c8d4d7f             lea      r9, [rbp + 0x7f]
0000000140cb7d5a  4c8d45e7             lea      r8, [rbp - 0x19]
0000000140cb7d5e  488d55f7             lea      rdx, [rbp - 9]
0000000140cb7d62  488d4dff             lea      rcx, [rbp - 1]
0000000140cb7d66  e83572f9ff           call     0x140c4efa0
0000000140cb7d6b  448b457f             mov      r8d, dword ptr [rbp + 0x7f]
0000000140cb7d6f  8b4de7               mov      ecx, dword ptr [rbp - 0x19]
0000000140cb7d72  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000140cb7d7a  488bda               mov      rbx, rdx
0000000140cb7d7d  482355f7             and      rdx, qword ptr [rbp - 9]
0000000140cb7d81  48235dff             and      rbx, qword ptr [rbp - 1]
0000000140cb7d85  488bc2               mov      rax, rdx
0000000140cb7d88  48d1e8               shr      rax, 1
0000000140cb7d8b  4923c7               and      rax, r15
0000000140cb7d8e  48d3eb               shr      rbx, cl
0000000140cb7d91  482bd0               sub      rdx, rax
0000000140cb7d94  488bc2               mov      rax, rdx
0000000140cb7d97  4923d6               and      rdx, r14
0000000140cb7d9a  48c1e802             shr      rax, 2
0000000140cb7d9e  4923c6               and      rax, r14
0000000140cb7da1  4803c2               add      rax, rdx
0000000140cb7da4  488bc8               mov      rcx, rax
0000000140cb7da7  48c1e904             shr      rcx, 4
0000000140cb7dab  4803c8               add      rcx, rax
0000000140cb7dae  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000140cb7db7  4923cc               and      rcx, r12
0000000140cb7dba  490fafcd             imul     rcx, r13
0000000140cb7dbe  48c1e938             shr      rcx, 0x38
0000000140cb7dc2  4803c8               add      rcx, rax
0000000140cb7dc5  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cb7dcc  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb7dd0  488d4def             lea      rcx, [rbp - 0x11]
0000000140cb7dd4  488b05bd17ec02       mov      rax, qword ptr [rip + 0x2ec17bd]
0000000140cb7ddb  48c1ca38             ror      rdx, 0x38
0000000140cb7ddf  4803d6               add      rdx, rsi
0000000140cb7de2  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb7de9  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb7df3  4833d0               xor      rdx, rax
0000000140cb7df6  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb7e00  482bd0               sub      rdx, rax
0000000140cb7e03  0fb605e902b902       movzx    eax, byte ptr [rip + 0x2b902e9]
0000000140cb7e0a  4833d0               xor      rdx, rax
0000000140cb7e0d  488955ef             mov      qword ptr [rbp - 0x11], rdx
0000000140cb7e11  e82ab688ff           call     0x140543440
0000000140cb7e16  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb7e20  a837                 test     al, 0x37
0000000140cb7e22  7305                 jae      0x140cb7e29
0000000140cb7e24  80c60e               add      dh, 0xe
0000000140cb7e27  0f8073300000         jo       0x140cbaea0
0000000140cb7e2d  81eea4556ae1         sub      esi, 0xe16a55a4
0000000140cb7e33  0f8742030100         ja       0x140cc817b
0000000140cb7e39  e8b8a10100           call     0x140cd1ff6
0000000140cb7e3e  7d27                 jge      0x140cb7e67
0000000140cb7e40  e8f4970000           call     0x140cc1639
0000000140cb7e45  81efb13502aa         sub      edi, 0xaa0235b1
0000000140cb7e4b  e81f080000           call     0x140cb866f
0000000140cb7e50  c7c0e73193e0         mov      eax, 0xe09331e7
0000000140cb7e56  69bd5d33d2488b45eff7 imul     edi, dword ptr [rbp + 0x48d2335d], 0xf7ef458b
0000000140cb7e60  db488b               fisttp   dword ptr [rax - 0x75]
0000000140cb7e63  d048c1               ror      byte ptr [rax - 0x3f], 1
0000000140cb7e66  e81548c1e2           call     0x1238cc680
0000000140cb7e6b  2b480b               sub      ecx, dword ptr [rax + 0xb]
0000000140cb7e6e  d04863               ror      byte ptr [rax + 0x63], 1
0000000140cb7e71  c3                   ret      
0000000140cb7e72  4823d0               and      rdx, rax
0000000140cb7e75  7409                 je       0x140cb7e80
0000000140cb7e77  0fbe82fa000000       movsx    eax, byte ptr [rdx + 0xfa]
0000000140cb7e7e  eb05                 jmp      0x140cb7e85
0000000140cb7e80  b8ffffffff           mov      eax, 0xffffffff
0000000140cb7e85  4c8b742468           mov      r14, qword ptr [rsp + 0x68]
0000000140cb7e8a  4c8b6c2470           mov      r13, qword ptr [rsp + 0x70]
0000000140cb7e8f  4c8b642478           mov      r12, qword ptr [rsp + 0x78]
0000000140cb7e94  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
0000000140cb7e9c  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
0000000140cb7ea4  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000140cb7ea9  4881c488000000       add      rsp, 0x88
0000000140cb7eb0  5f                   pop      rdi
0000000140cb7eb1  5d                   pop      rbp
0000000140cb7eb2  c3                   ret      
