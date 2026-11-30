; 0x14204a2f0..0x14204a51f linear .pdata disassembly
000000014204a2f0  4053                 push     rbx
000000014204a2f2  4156                 push     r14
000000014204a2f4  4883ec68             sub      rsp, 0x68
000000014204a2f8  33db                 xor      ebx, ebx
000000014204a2fa  4c8bf1               mov      r14, rcx
000000014204a2fd  3999c0000000         cmp      dword ptr [rcx + 0xc0], ebx
000000014204a303  0f8e0e020000         jle      0x14204a517
000000014204a309  4889742458           mov      qword ptr [rsp + 0x58], rsi
000000014204a30e  8bf3                 mov      esi, ebx
000000014204a310  4c89642448           mov      qword ptr [rsp + 0x48], r12
000000014204a315  49bc5555555555555555 movabs   r12, 0x5555555555555555
000000014204a31f  4c896c2440           mov      qword ptr [rsp + 0x40], r13
000000014204a324  49bd0f0f0f0f0f0f0f0f movabs   r13, 0xf0f0f0f0f0f0f0f
000000014204a32e  4c897c2438           mov      qword ptr [rsp + 0x38], r15
000000014204a333  49bf3333333333333333 movabs   r15, 0x3333333333333333
000000014204a33d  48896c2460           mov      qword ptr [rsp + 0x60], rbp
000000014204a342  48897c2450           mov      qword ptr [rsp + 0x50], rdi
000000014204a347  660f1f840000000000   nop      word ptr [rax + rax]
000000014204a350  498b86b8000000       mov      rax, qword ptr [r14 + 0xb8]
000000014204a357  8b4c0644             mov      ecx, dword ptr [rsi + rax + 0x44]
000000014204a35b  c7440644ffffffff     mov      dword ptr [rsi + rax + 0x44], 0xffffffff
000000014204a363  83f9ff               cmp      ecx, -1
000000014204a366  0f847a010000         je       0x14204a4e6
000000014204a36c  e84f81c0ff           call     0x141c524c0
000000014204a371  488bf8               mov      rdi, rax
000000014204a374  4885c0               test     rax, rax
000000014204a377  0f8469010000         je       0x14204a4e6
000000014204a37d  4c8d8c2480000000     lea      r9, [rsp + 0x80]
000000014204a385  4c8d842488000000     lea      r8, [rsp + 0x88]
000000014204a38d  488d542420           lea      rdx, [rsp + 0x20]
000000014204a392  488d8c2498000000     lea      rcx, [rsp + 0x98]
000000014204a39a  e8f1e5fcff           call     0x142018990
000000014204a39f  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014204a3a7  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
000000014204a3ae  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014204a3b6  488bea               mov      rbp, rdx
000000014204a3b9  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204a3be  4823ac2498000000     and      rbp, qword ptr [rsp + 0x98]
000000014204a3c6  488bc2               mov      rax, rdx
000000014204a3c9  48d1e8               shr      rax, 1
000000014204a3cc  4923c4               and      rax, r12
000000014204a3cf  48d3ed               shr      rbp, cl
000000014204a3d2  482bd0               sub      rdx, rax
000000014204a3d5  488bc2               mov      rax, rdx
000000014204a3d8  4923d7               and      rdx, r15
000000014204a3db  48c1e802             shr      rax, 2
000000014204a3df  4923c7               and      rax, r15
000000014204a3e2  4803c2               add      rax, rdx
000000014204a3e5  488bc8               mov      rcx, rax
000000014204a3e8  48c1e904             shr      rcx, 4
000000014204a3ec  4803c8               add      rcx, rax
000000014204a3ef  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204a3f9  4923cd               and      rcx, r13
000000014204a3fc  480fafc8             imul     rcx, rax
000000014204a400  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014204a409  48c1e938             shr      rcx, 0x38
000000014204a40d  4803c8               add      rcx, rax
000000014204a410  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014204a417  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204a41b  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204a425  48c1ca38             ror      rdx, 0x38
000000014204a429  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014204a431  4803d0               add      rdx, rax
000000014204a434  488b055df1b201       mov      rax, qword ptr [rip + 0x1b2f15d]
000000014204a43b  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204a442  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204a44c  4833d0               xor      rdx, rax
000000014204a44f  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204a459  482bd0               sub      rdx, rax
000000014204a45c  0fb60590dc7f01       movzx    eax, byte ptr [rip + 0x17fdc90]
000000014204a463  4833d0               xor      rdx, rax
000000014204a466  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
000000014204a46e  e8cd8f4ffe           call     0x140543440
000000014204a473  701b                 jo       0x14204a490
000000014204a475  8ad2                 mov      dl, dl
000000014204a477  7106                 jno      0x14204a47f
000000014204a479  f6d8                 neg      al
000000014204a47b  f6db                 neg      bl
000000014204a47d  81c2712d7e44         add      edx, 0x447e2d71
000000014204a483  5f                   pop      rdi
000000014204a484  5c                   pop      rsp
000000014204a485  f6da                 neg      dl
000000014204a487  81c06389543c         add      eax, 0x3c548963
000000014204a48d  7421                 je       0x14204a4b0
000000014204a48f  e8701c0100           call     0x14205c104
000000014204a494  e87b9b0100           call     0x142064014
000000014204a499  80ee8e               sub      dh, 0x8e
000000014204a49c  6a29                 push     0x29
000000014204a49e  5a                   pop      rdx
000000014204a49f  51                   push     rcx
000000014204a4a0  83c5eb               add      ebp, -0x15
000000014204a4a3  80c531               add      ch, 0x31
000000014204a4a6  f6db                 neg      bl
000000014204a4a8  4b81903f2d03488b8c2490 adc      qword ptr [r8 + 0x48032d3f], -0x6fdb7375
000000014204a4b3  0000                 add      byte ptr [rax], al
000000014204a4b5  00f7                 add      bh, dh
000000014204a4b7  dd488b               fisttp   qword ptr [rax - 0x75]
000000014204a4ba  c148c1e9             ror      dword ptr [rax - 0x3f], 0xe9
000000014204a4be  1548c1e02b           adc      eax, 0x2be0c148
000000014204a4c3  480bc1               or       rax, rcx
000000014204a4c6  4863cd               movsxd   rcx, ebp
000000014204a4c9  4823c1               and      rax, rcx
000000014204a4cc  740e                 je       0x14204a4dc
000000014204a4ce  0f100553dc1302       movups   xmm0, xmmword ptr [rip + 0x213dc53]
000000014204a4d5  0f1180b8020000       movups   xmmword ptr [rax + 0x2b8], xmm0
000000014204a4dc  33d2                 xor      edx, edx
000000014204a4de  488bcf               mov      rcx, rdi
000000014204a4e1  e8ca34c1ff           call     0x141c5d9b0
000000014204a4e6  ffc3                 inc      ebx
000000014204a4e8  4883c650             add      rsi, 0x50
000000014204a4ec  413b9ec0000000       cmp      ebx, dword ptr [r14 + 0xc0]
000000014204a4f3  0f8c57feffff         jl       0x14204a350
000000014204a4f9  4c8b7c2438           mov      r15, qword ptr [rsp + 0x38]
000000014204a4fe  4c8b6c2440           mov      r13, qword ptr [rsp + 0x40]
000000014204a503  4c8b642448           mov      r12, qword ptr [rsp + 0x48]
000000014204a508  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
000000014204a50d  488b742458           mov      rsi, qword ptr [rsp + 0x58]
000000014204a512  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
000000014204a517  4883c468             add      rsp, 0x68
000000014204a51b  415e                 pop      r14
000000014204a51d  5b                   pop      rbx
000000014204a51e  c3                   ret      
