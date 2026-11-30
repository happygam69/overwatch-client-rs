; 0x14068c310..0x14068c5d9 linear .pdata disassembly
000000014068c310  48894c2408           mov      qword ptr [rsp + 8], rcx
000000014068c315  53                   push     rbx
000000014068c316  55                   push     rbp
000000014068c317  57                   push     rdi
000000014068c318  4156                 push     r14
000000014068c31a  4157                 push     r15
000000014068c31c  4883ec50             sub      rsp, 0x50
000000014068c320  488bca               mov      rcx, rdx
000000014068c323  4c8bfa               mov      r15, rdx
000000014068c326  e835a00f00           call     0x140786360
000000014068c32b  488bf8               mov      rdi, rax
000000014068c32e  4885c0               test     rax, rax
000000014068c331  0f8415020000         je       0x14068c54c
000000014068c337  4c8d8c2490000000     lea      r9, [rsp + 0x90]
000000014068c33f  4c8d842498000000     lea      r8, [rsp + 0x98]
000000014068c347  488d542430           lea      rdx, [rsp + 0x30]
000000014068c34c  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068c351  e8cace6100           call     0x140ca9220
000000014068c356  448b842490000000     mov      r8d, dword ptr [rsp + 0x90]
000000014068c35e  8b8c2498000000       mov      ecx, dword ptr [rsp + 0x98]
000000014068c365  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014068c36d  488bda               mov      rbx, rdx
000000014068c370  4823542430           and      rdx, qword ptr [rsp + 0x30]
000000014068c375  48235c2428           and      rbx, qword ptr [rsp + 0x28]
000000014068c37a  488bc2               mov      rax, rdx
000000014068c37d  48d1e8               shr      rax, 1
000000014068c380  48d3eb               shr      rbx, cl
000000014068c383  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068c38d  4823c1               and      rax, rcx
000000014068c390  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014068c39a  482bd0               sub      rdx, rax
000000014068c39d  488bc2               mov      rax, rdx
000000014068c3a0  4823d1               and      rdx, rcx
000000014068c3a3  48c1e802             shr      rax, 2
000000014068c3a7  4823c1               and      rax, rcx
000000014068c3aa  4803c2               add      rax, rdx
000000014068c3ad  488bc8               mov      rcx, rax
000000014068c3b0  48c1e904             shr      rcx, 4
000000014068c3b4  4803c8               add      rcx, rax
000000014068c3b7  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068c3c1  4823c8               and      rcx, rax
000000014068c3c4  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068c3ce  480fafc8             imul     rcx, rax
000000014068c3d2  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014068c3db  48c1e938             shr      rcx, 0x38
000000014068c3df  4803c8               add      rcx, rax
000000014068c3e2  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014068c3e9  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068c3ed  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068c3f7  48c1ca38             ror      rdx, 0x38
000000014068c3fb  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068c400  4803d0               add      rdx, rax
000000014068c403  488b058ed14e03       mov      rax, qword ptr [rip + 0x34ed18e]
000000014068c40a  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068c411  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068c41b  4833d0               xor      rdx, rax
000000014068c41e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068c428  482bd0               sub      rdx, rax
000000014068c42b  0fb605c1bc1b03       movzx    eax, byte ptr [rip + 0x31bbcc1]
000000014068c432  4833d0               xor      rdx, rax
000000014068c435  4889542420           mov      qword ptr [rsp + 0x20], rdx
000000014068c43a  e80170ebff           call     0x140543440
000000014068c43f  90                   nop      
000000014068c440  a9e40815fc           test     eax, 0xfc1508e4
000000014068c445  86c0                 xchg     al, al
000000014068c447  732c                 jae      0x14068c475
000000014068c449  6690                 nop      
000000014068c44b  6690                 nop      
000000014068c44d  80c08d               add      al, 0x8d
000000014068c450  80eda4               sub      ch, 0xa4
000000014068c453  c6c5f6               mov      ch, 0xf6
000000014068c456  58                   pop      rax
000000014068c457  0f8b73200100         jnp      0x14069e4d0
000000014068c45d  80eb68               sub      bl, 0x68
000000014068c460  c6c6a0               mov      dh, 0xa0
000000014068c463  f6d9                 neg      cl
000000014068c465  e843d70000           call     0x140699bad
000000014068c46a  83c53b               add      ebp, 0x3b
000000014068c46d  0f80f0c20100         jo       0x1406a8763
000000014068c473  6baa86ed73e0b9       imul     ebp, dword ptr [rdx - 0x1f8c127a], -0x47
000000014068c47a  21488b               and      dword ptr [rax - 0x75], ecx
000000014068c47d  442420               and      al, 0x20
000000014068c480  f7db                 neg      ebx
000000014068c482  4c8bf0               mov      r14, rax
000000014068c485  48c1e815             shr      rax, 0x15
000000014068c489  49c1e62b             shl      r14, 0x2b
000000014068c48d  4c0bf0               or       r14, rax
000000014068c490  4863c3               movsxd   rax, ebx
000000014068c493  4c23f0               and      r14, rax
000000014068c496  0f84b0000000         je       0x14068c54c
000000014068c49c  8b0d86d0b903         mov      ecx, dword ptr [rip + 0x3b9d086]
000000014068c4a2  33ed                 xor      ebp, ebp
000000014068c4a4  65488b042558000000   mov      rax, qword ptr gs:[0x58]
000000014068c4ad  8b5c243c             mov      ebx, dword ptr [rsp + 0x3c]
000000014068c4b1  8b7c243c             mov      edi, dword ptr [rsp + 0x3c]
000000014068c4b5  4889b42488000000     mov      qword ptr [rsp + 0x88], rsi
000000014068c4bd  488b04c8             mov      rax, qword ptr [rax + rcx*8]
000000014068c4c1  8b74243c             mov      esi, dword ptr [rsp + 0x3c]
000000014068c4c5  4c89642448           mov      qword ptr [rsp + 0x48], r12
000000014068c4ca  448be5               mov      r12d, ebp
000000014068c4cd  ba50000000           mov      edx, 0x50
000000014068c4d2  4803c2               add      rax, rdx
000000014068c4d5  4c896c2440           mov      qword ptr [rsp + 0x40], r13
000000014068c4da  4889442420           mov      qword ptr [rsp + 0x20], rax
000000014068c4df  90                   nop      
000000014068c4e0  8b00                 mov      eax, dword ptr [rax]
000000014068c4e2  39056cba4f03         cmp      dword ptr [rip + 0x34fba6c], eax
000000014068c4e8  4d636f60             movsxd   r13, dword ptr [r15 + 0x60]
000000014068c4ec  7f73                 jg       0x14068c561
000000014068c4ee  488d0d2b821c03       lea      rcx, [rip + 0x31c822b]
000000014068c4f5  498bc5               mov      rax, r13
000000014068c4f8  4803c0               add      rax, rax
000000014068c4fb  4d8bc6               mov      r8, r14
000000014068c4fe  498bd7               mov      rdx, r15
000000014068c501  0f100cc1             movups   xmm1, xmmword ptr [rcx + rax*8]
000000014068c505  48634cc108           movsxd   rcx, dword ptr [rcx + rax*8 + 8]
000000014068c50a  48038c2480000000     add      rcx, qword ptr [rsp + 0x80]
000000014068c512  66480f7ec8           movq     rax, xmm1
000000014068c517  ffd0                 call     rax
000000014068c519  41ffc4               inc      r12d
000000014068c51c  4181fc10270000       cmp      r12d, 0x2710
000000014068c523  7f09                 jg       0x14068c52e
000000014068c525  84c0                 test     al, al
000000014068c527  488b442420           mov      rax, qword ptr [rsp + 0x20]
000000014068c52c  75b2                 jne      0x14068c4e0
000000014068c52e  4c8b642448           mov      r12, qword ptr [rsp + 0x48]
000000014068c533  488bb42488000000     mov      rsi, qword ptr [rsp + 0x88]
000000014068c53b  4c8b6c2440           mov      r13, qword ptr [rsp + 0x40]
000000014068c540  4883c450             add      rsp, 0x50
000000014068c544  415f                 pop      r15
000000014068c546  415e                 pop      r14
000000014068c548  5f                   pop      rdi
000000014068c549  5d                   pop      rbp
000000014068c54a  5b                   pop      rbx
000000014068c54b  c3                   ret      
000000014068c54c  33ed                 xor      ebp, ebp
000000014068c54e  4189afe0040000       mov      dword ptr [r15 + 0x4e0], ebp
000000014068c555  4883c450             add      rsp, 0x50
000000014068c559  415f                 pop      r15
000000014068c55b  415e                 pop      r14
000000014068c55d  5f                   pop      rdi
000000014068c55e  5d                   pop      rbp
000000014068c55f  5b                   pop      rbx
000000014068c560  c3                   ret      
000000014068c561  488d0decb94f03       lea      rcx, [rip + 0x34fb9ec]
000000014068c568  e85f760302           call     0x1426c3bcc
000000014068c56d  833de0b94f03ff       cmp      dword ptr [rip + 0x34fb9e0], -1
000000014068c574  0f8574ffffff         jne      0x14068c4ee
000000014068c57a  488d05ffe2ffff       lea      rax, [rip - 0x1d01]
000000014068c581  892da1811c03         mov      dword ptr [rip + 0x31c81a1], ebp
000000014068c587  48890592811c03       mov      qword ptr [rip + 0x31c8192], rax
000000014068c58e  488d0dbfb94f03       lea      rcx, [rip + 0x34fb9bf]
000000014068c595  488d05a4edffff       lea      rax, [rip - 0x125c]
000000014068c59c  891d8a811c03         mov      dword ptr [rip + 0x31c818a], ebx
000000014068c5a2  48890587811c03       mov      qword ptr [rip + 0x31c8187], rax
000000014068c5a9  488d0550e8ffff       lea      rax, [rip - 0x17b0]
000000014068c5b0  48890589811c03       mov      qword ptr [rip + 0x31c8189], rax
000000014068c5b7  892d7b811c03         mov      dword ptr [rip + 0x31c817b], ebp
000000014068c5bd  893d79811c03         mov      dword ptr [rip + 0x31c8179], edi
000000014068c5c3  892d7f811c03         mov      dword ptr [rip + 0x31c817f], ebp
000000014068c5c9  89357d811c03         mov      dword ptr [rip + 0x31c817d], esi
000000014068c5cf  e88c750302           call     0x1426c3b60
000000014068c5d4  e915ffffff           jmp      0x14068c4ee
