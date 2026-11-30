; 0x142cf0ae0..0x142cf0cb1 linear .pdata disassembly
0000000142cf0ae0  4053                 push     rbx
0000000142cf0ae2  55                   push     rbp
0000000142cf0ae3  57                   push     rdi
0000000142cf0ae4  4154                 push     r12
0000000142cf0ae6  33db                 xor      ebx, ebx
0000000142cf0ae8  4c8bda               mov      r11, rdx
0000000142cf0aeb  488bf9               mov      rdi, rcx
0000000142cf0aee  448bd3               mov      r10d, ebx
0000000142cf0af1  395a08               cmp      dword ptr [rdx + 8], ebx
0000000142cf0af4  7e2d                 jle      0x142cf0b23
0000000142cf0af6  448bc3               mov      r8d, ebx
0000000142cf0af9  448bcb               mov      r9d, ebx
0000000142cf0afc  0f1f4000             nop      dword ptr [rax]
0000000142cf0b00  488b07               mov      rax, qword ptr [rdi]
0000000142cf0b03  4d8d4930             lea      r9, [r9 + 0x30]
0000000142cf0b07  488b0a               mov      rcx, qword ptr [rdx]
0000000142cf0b0a  4d8d4010             lea      r8, [r8 + 0x10]
0000000142cf0b0e  41ffc2               inc      r10d
0000000142cf0b11  410f104401d0         movups   xmm0, xmmword ptr [r9 + rax - 0x30]
0000000142cf0b17  410f114408f0         movups   xmmword ptr [r8 + rcx - 0x10], xmm0
0000000142cf0b1d  443b5208             cmp      r10d, dword ptr [rdx + 8]
0000000142cf0b21  7cdd                 jl       0x142cf0b00
0000000142cf0b23  4c8b27               mov      r12, qword ptr [rdi]
0000000142cf0b26  488b6f10             mov      rbp, qword ptr [rdi + 0x10]
0000000142cf0b2a  395a18               cmp      dword ptr [rdx + 0x18], ebx
0000000142cf0b2d  0f8e78010000         jle      0x142cf0cab
0000000142cf0b33  4889742428           mov      qword ptr [rsp + 0x28], rsi
0000000142cf0b38  488bcd               mov      rcx, rbp
0000000142cf0b3b  4c896c2430           mov      qword ptr [rsp + 0x30], r13
0000000142cf0b40  4c8bd3               mov      r10, rbx
0000000142cf0b43  4c89742438           mov      qword ptr [rsp + 0x38], r14
0000000142cf0b48  488bf3               mov      rsi, rbx
0000000142cf0b4b  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000142cf0b50  49bdabaaaaaaaaaaaa2a movabs   r13, 0x2aaaaaaaaaaaaaab
0000000142cf0b5a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf0b60  488b0c0e             mov      rcx, qword ptr [rsi + rcx]
0000000142cf0b64  498bc5               mov      rax, r13
0000000142cf0b67  4d8b4b10             mov      r9, qword ptr [r11 + 0x10]
0000000142cf0b6b  4c8b4120             mov      r8, qword ptr [rcx + 0x20]
0000000142cf0b6f  4c8b7130             mov      r14, qword ptr [rcx + 0x30]
0000000142cf0b73  4c8b7928             mov      r15, qword ptr [rcx + 0x28]
0000000142cf0b77  488b4938             mov      rcx, qword ptr [rcx + 0x38]
0000000142cf0b7b  492bcc               sub      rcx, r12
0000000142cf0b7e  48f7e9               imul     rcx
0000000142cf0b81  48c1fa03             sar      rdx, 3
0000000142cf0b85  488bc2               mov      rax, rdx
0000000142cf0b88  48c1e83f             shr      rax, 0x3f
0000000142cf0b8c  4803d0               add      rdx, rax
0000000142cf0b8f  43891411             mov      dword ptr [r9 + r10], edx
0000000142cf0b93  4d85c0               test     r8, r8
0000000142cf0b96  7507                 jne      0x142cf0b9f
0000000142cf0b98  b8ffffffff           mov      eax, 0xffffffff
0000000142cf0b9d  eb23                 jmp      0x142cf0bc2
0000000142cf0b9f  498b4040             mov      rax, qword ptr [r8 + 0x40]
0000000142cf0ba3  488b08               mov      rcx, qword ptr [rax]
0000000142cf0ba6  482bc5               sub      rax, rbp
0000000142cf0ba9  48c1f803             sar      rax, 3
0000000142cf0bad  8d0440               lea      eax, [rax + rax*2]
0000000142cf0bb0  493bc8               cmp      rcx, r8
0000000142cf0bb3  740d                 je       0x142cf0bc2
0000000142cf0bb5  4c394130             cmp      qword ptr [rcx + 0x30], r8
0000000142cf0bb9  7504                 jne      0x142cf0bbf
0000000142cf0bbb  ffc0                 inc      eax
0000000142cf0bbd  eb03                 jmp      0x142cf0bc2
0000000142cf0bbf  83c002               add      eax, 2
0000000142cf0bc2  4389441104           mov      dword ptr [r9 + r10 + 4], eax
0000000142cf0bc7  498bc5               mov      rax, r13
0000000142cf0bca  498b4e38             mov      rcx, qword ptr [r14 + 0x38]
0000000142cf0bce  4d8b4620             mov      r8, qword ptr [r14 + 0x20]
0000000142cf0bd2  492bcc               sub      rcx, r12
0000000142cf0bd5  4d8b4b10             mov      r9, qword ptr [r11 + 0x10]
0000000142cf0bd9  48f7e9               imul     rcx
0000000142cf0bdc  48c1fa03             sar      rdx, 3
0000000142cf0be0  488bc2               mov      rax, rdx
0000000142cf0be3  48c1e83f             shr      rax, 0x3f
0000000142cf0be7  4803d0               add      rdx, rax
0000000142cf0bea  4389541108           mov      dword ptr [r9 + r10 + 8], edx
0000000142cf0bef  4d85c0               test     r8, r8
0000000142cf0bf2  7507                 jne      0x142cf0bfb
0000000142cf0bf4  b8ffffffff           mov      eax, 0xffffffff
0000000142cf0bf9  eb23                 jmp      0x142cf0c1e
0000000142cf0bfb  498b4040             mov      rax, qword ptr [r8 + 0x40]
0000000142cf0bff  488b08               mov      rcx, qword ptr [rax]
0000000142cf0c02  482bc5               sub      rax, rbp
0000000142cf0c05  48c1f803             sar      rax, 3
0000000142cf0c09  8d0440               lea      eax, [rax + rax*2]
0000000142cf0c0c  493bc8               cmp      rcx, r8
0000000142cf0c0f  740d                 je       0x142cf0c1e
0000000142cf0c11  4c394130             cmp      qword ptr [rcx + 0x30], r8
0000000142cf0c15  7504                 jne      0x142cf0c1b
0000000142cf0c17  ffc0                 inc      eax
0000000142cf0c19  eb03                 jmp      0x142cf0c1e
0000000142cf0c1b  83c002               add      eax, 2
0000000142cf0c1e  438944110c           mov      dword ptr [r9 + r10 + 0xc], eax
0000000142cf0c23  498bc5               mov      rax, r13
0000000142cf0c26  498b4f38             mov      rcx, qword ptr [r15 + 0x38]
0000000142cf0c2a  4d8b4720             mov      r8, qword ptr [r15 + 0x20]
0000000142cf0c2e  492bcc               sub      rcx, r12
0000000142cf0c31  4d8b4b10             mov      r9, qword ptr [r11 + 0x10]
0000000142cf0c35  48f7e9               imul     rcx
0000000142cf0c38  48c1fa03             sar      rdx, 3
0000000142cf0c3c  488bc2               mov      rax, rdx
0000000142cf0c3f  48c1e83f             shr      rax, 0x3f
0000000142cf0c43  4803d0               add      rdx, rax
0000000142cf0c46  4389541110           mov      dword ptr [r9 + r10 + 0x10], edx
0000000142cf0c4b  4d85c0               test     r8, r8
0000000142cf0c4e  7507                 jne      0x142cf0c57
0000000142cf0c50  b8ffffffff           mov      eax, 0xffffffff
0000000142cf0c55  eb23                 jmp      0x142cf0c7a
0000000142cf0c57  498b4040             mov      rax, qword ptr [r8 + 0x40]
0000000142cf0c5b  488b08               mov      rcx, qword ptr [rax]
0000000142cf0c5e  482bc5               sub      rax, rbp
0000000142cf0c61  48c1f803             sar      rax, 3
0000000142cf0c65  8d0440               lea      eax, [rax + rax*2]
0000000142cf0c68  493bc8               cmp      rcx, r8
0000000142cf0c6b  740d                 je       0x142cf0c7a
0000000142cf0c6d  4c394130             cmp      qword ptr [rcx + 0x30], r8
0000000142cf0c71  7504                 jne      0x142cf0c77
0000000142cf0c73  ffc0                 inc      eax
0000000142cf0c75  eb03                 jmp      0x142cf0c7a
0000000142cf0c77  83c002               add      eax, 2
0000000142cf0c7a  4389441114           mov      dword ptr [r9 + r10 + 0x14], eax
0000000142cf0c7f  ffc3                 inc      ebx
0000000142cf0c81  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142cf0c85  4983c218             add      r10, 0x18
0000000142cf0c89  4883c608             add      rsi, 8
0000000142cf0c8d  413b5b18             cmp      ebx, dword ptr [r11 + 0x18]
0000000142cf0c91  0f8cc9feffff         jl       0x142cf0b60
0000000142cf0c97  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000142cf0c9c  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000142cf0ca1  4c8b6c2430           mov      r13, qword ptr [rsp + 0x30]
0000000142cf0ca6  488b742428           mov      rsi, qword ptr [rsp + 0x28]
0000000142cf0cab  415c                 pop      r12
0000000142cf0cad  5f                   pop      rdi
0000000142cf0cae  5d                   pop      rbp
0000000142cf0caf  5b                   pop      rbx
0000000142cf0cb0  c3                   ret      
