; 0x14068e190..0x14068e529 linear .pdata disassembly
000000014068e190  488bc4               mov      rax, rsp
000000014068e193  53                   push     rbx
000000014068e194  55                   push     rbp
000000014068e195  56                   push     rsi
000000014068e196  57                   push     rdi
000000014068e197  4154                 push     r12
000000014068e199  4155                 push     r13
000000014068e19b  4156                 push     r14
000000014068e19d  4157                 push     r15
000000014068e19f  4883ec38             sub      rsp, 0x38
000000014068e1a3  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014068e1a7  4c8d4808             lea      r9, [rax + 8]
000000014068e1ab  488bea               mov      rbp, rdx
000000014068e1ae  4c8d4010             lea      r8, [rax + 0x10]
000000014068e1b2  488bf9               mov      rdi, rcx
000000014068e1b5  488d50a8             lea      rdx, [rax - 0x58]
000000014068e1b9  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
000000014068e1c3  488d4820             lea      rcx, [rax + 0x20]
000000014068e1c7  4903df               add      rbx, r15
000000014068e1ca  49bc0d1708b33c9e37e1 movabs   r12, 0xe1379e3cb308170d
000000014068e1d4  48c1cb22             ror      rbx, 0x22
000000014068e1d8  4933dc               xor      rbx, r12
000000014068e1db  48c1cb2b             ror      rbx, 0x2b
000000014068e1df  e85cbc0f00           call     0x140789e40
000000014068e1e4  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014068e1ec  49be3333333333333333 movabs   r14, 0x3333333333333333
000000014068e1f6  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
000000014068e1fd  49bd5555555555555555 movabs   r13, 0x5555555555555555
000000014068e207  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068e20f  488bf2               mov      rsi, rdx
000000014068e212  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014068e217  4823b42498000000     and      rsi, qword ptr [rsp + 0x98]
000000014068e21f  488bc2               mov      rax, rdx
000000014068e222  48d1e8               shr      rax, 1
000000014068e225  4923c5               and      rax, r13
000000014068e228  48d3ee               shr      rsi, cl
000000014068e22b  482bd0               sub      rdx, rax
000000014068e22e  488bc2               mov      rax, rdx
000000014068e231  4923d6               and      rdx, r14
000000014068e234  48c1e802             shr      rax, 2
000000014068e238  4923c6               and      rax, r14
000000014068e23b  4803c2               add      rax, rdx
000000014068e23e  488bc8               mov      rcx, rax
000000014068e241  48c1e904             shr      rcx, 4
000000014068e245  4803c8               add      rcx, rax
000000014068e248  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068e252  4823c8               and      rcx, rax
000000014068e255  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068e25f  480fafc8             imul     rcx, rax
000000014068e263  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068e26c  48c1e938             shr      rcx, 0x38
000000014068e270  4803c8               add      rcx, rax
000000014068e273  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068e27a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068e27e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068e288  48c1ca38             ror      rdx, 0x38
000000014068e28c  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014068e294  4803d0               add      rdx, rax
000000014068e297  488b05fab24e03       mov      rax, qword ptr [rip + 0x34eb2fa]
000000014068e29e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068e2a5  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068e2af  4833d0               xor      rdx, rax
000000014068e2b2  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068e2bc  482bd0               sub      rdx, rax
000000014068e2bf  0fb6052d9e1b03       movzx    eax, byte ptr [rip + 0x31b9e2d]
000000014068e2c6  4833d0               xor      rdx, rax
000000014068e2c9  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
000000014068e2d1  e86a51ebff           call     0x140543440
000000014068e2d6  66660f1f840000000000 nop      word ptr [rax + rax]
000000014068e2e0  84f5                 test     ch, dh
000000014068e2e2  8ae4                 mov      ah, ah
000000014068e2e4  7321                 jae      0x14068e307
000000014068e2e6  f6da                 neg      dl
000000014068e2e8  e8d2810000           call     0x1406964bf
000000014068e2ed  80c5ce               add      ch, 0xce
000000014068e2f0  83c0f0               add      eax, -0x10
000000014068e2f3  81ea78d22166         sub      edx, 0x6621d278
000000014068e2f9  68c157fa67           push     0x67fa57c1
000000014068e2fe  c6c03b               mov      al, 0x3b
000000014068e301  52                   push     rdx
000000014068e302  80ef50               sub      bh, 0x50
000000014068e305  81c390731108         add      ebx, 0x8117390
000000014068e30b  c7c5f9b5bad9         mov      ebp, 0xd9bab5f9
000000014068e311  f6db                 neg      bl
000000014068e313  81ea1179c305         sub      edx, 0x5c37911
000000014068e319  1b88488b8424         sbb      ecx, dword ptr [rax + 0x24848b48]
000000014068e31f  90                   nop      
000000014068e320  0000                 add      byte ptr [rax], al
000000014068e322  00f7                 add      bh, dh
000000014068e324  de488b               fimul    word ptr [rax - 0x75]
000000014068e327  c848c1e8             enter    -0x3eb8, -0x18
000000014068e32b  1548c1e12b           adc      eax, 0x2be1c148
000000014068e330  480bc8               or       rcx, rax
000000014068e333  4863c6               movsxd   rax, esi
000000014068e336  4823c8               and      rcx, rax
000000014068e339  740a                 je       0x14068e345
000000014068e33b  48396920             cmp      qword ptr [rcx + 0x20], rbp
000000014068e33f  7504                 jne      0x14068e345
000000014068e341  48897920             mov      qword ptr [rcx + 0x20], rdi
000000014068e345  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014068e349  4c8d8c2480000000     lea      r9, [rsp + 0x80]
000000014068e351  4903df               add      rbx, r15
000000014068e354  4c8d842488000000     lea      r8, [rsp + 0x88]
000000014068e35c  48c1cb22             ror      rbx, 0x22
000000014068e360  488d542420           lea      rdx, [rsp + 0x20]
000000014068e365  4933dc               xor      rbx, r12
000000014068e368  488d8c2498000000     lea      rcx, [rsp + 0x98]
000000014068e370  48c1cb2b             ror      rbx, 0x2b
000000014068e374  e8270c5c00           call     0x140c4efa0
000000014068e379  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014068e381  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
000000014068e388  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068e390  488bf2               mov      rsi, rdx
000000014068e393  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014068e398  4823b42498000000     and      rsi, qword ptr [rsp + 0x98]
000000014068e3a0  488bc2               mov      rax, rdx
000000014068e3a3  48d1e8               shr      rax, 1
000000014068e3a6  4923c5               and      rax, r13
000000014068e3a9  48d3ee               shr      rsi, cl
000000014068e3ac  482bd0               sub      rdx, rax
000000014068e3af  488bc2               mov      rax, rdx
000000014068e3b2  4923d6               and      rdx, r14
000000014068e3b5  48c1e802             shr      rax, 2
000000014068e3b9  4923c6               and      rax, r14
000000014068e3bc  4803c2               add      rax, rdx
000000014068e3bf  488bc8               mov      rcx, rax
000000014068e3c2  48c1e904             shr      rcx, 4
000000014068e3c6  4803c8               add      rcx, rax
000000014068e3c9  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068e3d3  4823c8               and      rcx, rax
000000014068e3d6  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068e3e0  480fafc8             imul     rcx, rax
000000014068e3e4  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068e3ed  48c1e938             shr      rcx, 0x38
000000014068e3f1  4803c8               add      rcx, rax
000000014068e3f4  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068e3fb  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068e3ff  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068e409  48c1ca38             ror      rdx, 0x38
000000014068e40d  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014068e415  4803d0               add      rdx, rax
000000014068e418  488b0579b14e03       mov      rax, qword ptr [rip + 0x34eb179]
000000014068e41f  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068e426  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068e430  4833d0               xor      rdx, rax
000000014068e433  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068e43d  482bd0               sub      rdx, rax
000000014068e440  0fb605ac9c1b03       movzx    eax, byte ptr [rip + 0x31b9cac]
000000014068e447  4833d0               xor      rdx, rax
000000014068e44a  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
000000014068e452  e8e94febff           call     0x140543440
000000014068e457  660f1f840000000000   nop      word ptr [rax + rax]
000000014068e460  7f2b                 jg       0x14068e48d
000000014068e462  86c9                 xchg     cl, cl
000000014068e464  7e1e                 jle      0x14068e484
000000014068e466  e81cc70000           call     0x14069ab87
000000014068e46b  80ea8d               sub      dl, 0x8d
000000014068e46e  e85a830100           call     0x1406a67cd
000000014068e473  81eaac7e2384         sub      edx, 0x84237eac
000000014068e479  6afd                 push     -3
000000014068e47b  80c1eb               add      cl, 0xeb
000000014068e47e  0f31                 rdtsc    
000000014068e480  83c2d0               add      edx, -0x30
000000014068e483  e87ef00000           call     0x14069d506
000000014068e488  c6c64a               mov      dh, 0x4a
000000014068e48b  0f857f0c0000         jne      0x14068f110
000000014068e491  55                   push     rbp
000000014068e492  5e                   pop      rsi
000000014068e493  c7c72c1d681b         mov      edi, 0x1b681d2c
000000014068e499  0192488b8424         add      dword ptr [rdx + 0x24848b48], edx
000000014068e49f  90                   nop      
000000014068e4a0  0000                 add      byte ptr [rax], al
000000014068e4a2  00f7                 add      bh, dh
000000014068e4a4  de488b               fimul    word ptr [rax - 0x75]
000000014068e4a7  c848c1e8             enter    -0x3eb8, -0x18
000000014068e4ab  1548c1e12b           adc      eax, 0x2be1c148
000000014068e4b0  480bc8               or       rcx, rax
000000014068e4b3  4863c6               movsxd   rax, esi
000000014068e4b6  4823c8               and      rcx, rax
000000014068e4b9  7404                 je       0x14068e4bf
000000014068e4bb  48897968             mov      qword ptr [rcx + 0x68], rdi
000000014068e4bf  4533db               xor      r11d, r11d
000000014068e4c2  4c8d5518             lea      r10, [rbp + 0x18]
000000014068e4c6  44395f28             cmp      dword ptr [rdi + 0x28], r11d
000000014068e4ca  7e4c                 jle      0x14068e518
000000014068e4cc  4533c9               xor      r9d, r9d
000000014068e4cf  90                   nop      
000000014068e4d0  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014068e4d4  33d2                 xor      edx, edx
000000014068e4d6  4a8b0c08             mov      rcx, qword ptr [rax + r9]
000000014068e4da  395120               cmp      dword ptr [rcx + 0x20], edx
000000014068e4dd  7e2c                 jle      0x14068e50b
000000014068e4df  4533c0               xor      r8d, r8d
000000014068e4e2  498b0c01             mov      rcx, qword ptr [r9 + rax]
000000014068e4e6  488b4918             mov      rcx, qword ptr [rcx + 0x18]
000000014068e4ea  4e391401             cmp      qword ptr [rcx + r8], r10
000000014068e4ee  7508                 jne      0x14068e4f8
000000014068e4f0  488d4718             lea      rax, [rdi + 0x18]
000000014068e4f4  4a890401             mov      qword ptr [rcx + r8], rax
000000014068e4f8  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014068e4fc  ffc2                 inc      edx
000000014068e4fe  4983c010             add      r8, 0x10
000000014068e502  4a8b0c08             mov      rcx, qword ptr [rax + r9]
000000014068e506  3b5120               cmp      edx, dword ptr [rcx + 0x20]
000000014068e509  7cd7                 jl       0x14068e4e2
000000014068e50b  41ffc3               inc      r11d
000000014068e50e  4983c108             add      r9, 8
000000014068e512  443b5f28             cmp      r11d, dword ptr [rdi + 0x28]
000000014068e516  7cb8                 jl       0x14068e4d0
000000014068e518  4883c438             add      rsp, 0x38
000000014068e51c  415f                 pop      r15
000000014068e51e  415e                 pop      r14
000000014068e520  415d                 pop      r13
000000014068e522  415c                 pop      r12
000000014068e524  5f                   pop      rdi
000000014068e525  5e                   pop      rsi
000000014068e526  5d                   pop      rbp
000000014068e527  5b                   pop      rbx
000000014068e528  c3                   ret      
