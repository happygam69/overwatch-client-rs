; 0x14203f140..0x14203f4d2 linear .pdata disassembly
000000014203f140  4c8bdc               mov      r11, rsp
000000014203f143  4d894318             mov      qword ptr [r11 + 0x18], r8
000000014203f147  55                   push     rbp
000000014203f148  57                   push     rdi
000000014203f149  4156                 push     r14
000000014203f14b  4881ec80000000       sub      rsp, 0x80
000000014203f152  488b8120060000       mov      rax, qword ptr [rcx + 0x620]
000000014203f159  4d8bf0               mov      r14, r8
000000014203f15c  488bfa               mov      rdi, rdx
000000014203f15f  488be9               mov      rbp, rcx
000000014203f162  4885c0               test     rax, rax
000000014203f165  0f845b030000         je       0x14203f4c6
000000014203f16b  0fb788f8310000       movzx    ecx, word ptr [rax + 0x31f8]
000000014203f172  b8ffff0000           mov      eax, 0xffff
000000014203f177  663bc8               cmp      cx, ax
000000014203f17a  0f8446030000         je       0x14203f4c6
000000014203f180  488b85a8060000       mov      rax, qword ptr [rbp + 0x6a8]
000000014203f187  48ba3c5c868c8656be4b movabs   rdx, 0x4bbe56868c865c3c
000000014203f191  482bc2               sub      rax, rdx
000000014203f194  48ba8e000c5cd2fc064d movabs   rdx, 0x4d06fcd25c0c008e
000000014203f19e  4833c2               xor      rax, rdx
000000014203f1a1  48ba4a40573863a13a6c movabs   rdx, 0x6c3aa1633857404a
000000014203f1ab  833c1005             cmp      dword ptr [rax + rdx], 5
000000014203f1af  0f8511030000         jne      0x14203f4c6
000000014203f1b5  f30f108528060000     movss    xmm0, dword ptr [rbp + 0x628]
000000014203f1bd  498d5398             lea      rdx, [r11 - 0x68]
000000014203f1c1  49895b08             mov      qword ptr [r11 + 8], rbx
000000014203f1c5  49897310             mov      qword ptr [r11 + 0x10], rsi
000000014203f1c9  4d896320             mov      qword ptr [r11 + 0x20], r12
000000014203f1cd  4d896be0             mov      qword ptr [r11 - 0x20], r13
000000014203f1d1  440fb6ad54040000     movzx    r13d, byte ptr [rbp + 0x454]
000000014203f1d9  4d897bd8             mov      qword ptr [r11 - 0x28], r15
000000014203f1dd  0fc6c000             shufps   xmm0, xmm0, 0
000000014203f1e1  0f598530060000       mulps    xmm0, xmmword ptr [rbp + 0x630]
000000014203f1e8  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
000000014203f1ed  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
000000014203f1f2  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
000000014203f1f7  e8e457c800           call     0x142cc49e0
000000014203f1fc  4180e501             and      r13b, 1
000000014203f200  7531                 jne      0x14203f233
000000014203f202  498b4e08             mov      rcx, qword ptr [r14 + 8]
000000014203f206  4885c9               test     rcx, rcx
000000014203f209  7428                 je       0x14203f233
000000014203f20b  488b8520060000       mov      rax, qword ptr [rbp + 0x620]
000000014203f212  48898868310000       mov      qword ptr [rax + 0x3168], rcx
000000014203f219  488b8d20060000       mov      rcx, qword ptr [rbp + 0x620]
000000014203f220  488d9160310000       lea      rdx, [rcx + 0x3160]
000000014203f227  0fb789f8310000       movzx    ecx, word ptr [rcx + 0x31f8]
000000014203f22e  e8ed57c800           call     0x142cc4a20
000000014203f233  488d053eb41702       lea      rax, [rip + 0x217b43e]
000000014203f23a  48897c2438           mov      qword ptr [rsp + 0x38], rdi
000000014203f23f  33db                 xor      ebx, ebx
000000014203f241  4889442430           mov      qword ptr [rsp + 0x30], rax
000000014203f246  0fb605f3869901       movzx    eax, byte ptr [rip + 0x19986f3]
000000014203f24d  48895c2440           mov      qword ptr [rsp + 0x40], rbx
000000014203f252  88442448             mov      byte ptr [rsp + 0x48], al
000000014203f256  84c0                 test     al, al
000000014203f258  740f                 je       0x14203f269
000000014203f25a  4885ff               test     rdi, rdi
000000014203f25d  740a                 je       0x14203f269
000000014203f25f  e83cfdc0ff           call     0x141c4efa0
000000014203f264  4889442440           mov      qword ptr [rsp + 0x40], rax
000000014203f269  381dcba81702         cmp      byte ptr [rip + 0x217a8cb], bl
000000014203f26f  488b8520060000       mov      rax, qword ptr [rbp + 0x620]
000000014203f276  7516                 jne      0x14203f28e
000000014203f278  80b80432000001       cmp      byte ptr [rax + 0x3204], 1
000000014203f27f  7508                 jne      0x14203f289
000000014203f281  389805320000         cmp      byte ptr [rax + 0x3205], bl
000000014203f287  7405                 je       0x14203f28e
000000014203f289  4032f6               xor      sil, sil
000000014203f28c  eb03                 jmp      0x14203f291
000000014203f28e  40b601               mov      sil, 1
000000014203f291  889805320000         mov      byte ptr [rax + 0x3205], bl
000000014203f297  488b8d20060000       mov      rcx, qword ptr [rbp + 0x620]
000000014203f29e  e8adba0500           call     0x14209ad50
000000014203f2a3  381d7aa81702         cmp      byte ptr [rip + 0x217a87a], bl
000000014203f2a9  0f57ff               xorps    xmm7, xmm7
000000014203f2ac  7405                 je       0x14203f2b3
000000014203f2ae  0f57c0               xorps    xmm0, xmm0
000000014203f2b1  eb08                 jmp      0x14203f2bb
000000014203f2b3  f30f1005b5b2f400     movss    xmm0, dword ptr [rip + 0xf4b2b5]
000000014203f2bb  488b8520060000       mov      rax, qword ptr [rbp + 0x620]
000000014203f2c2  f30f114008           movss    dword ptr [rax + 8], xmm0
000000014203f2c7  4084f6               test     sil, sil
000000014203f2ca  7405                 je       0x14203f2d1
000000014203f2cc  0f57f6               xorps    xmm6, xmm6
000000014203f2cf  eb10                 jmp      0x14203f2e1
000000014203f2d1  f30f10353b112401     movss    xmm6, dword ptr [rip + 0x124113b]
000000014203f2d9  f30f5db5ec060000     minss    xmm6, dword ptr [rbp + 0x6ec]
000000014203f2e1  488b8d20060000       mov      rcx, qword ptr [rbp + 0x620]
000000014203f2e8  41b902000000         mov      r9d, 2
000000014203f2ee  41b808000000         mov      r8d, 8
000000014203f2f4  c644242001           mov      byte ptr [rsp + 0x20], 1
000000014203f2f9  0f28ce               movaps   xmm1, xmm6
000000014203f2fc  0fb789f8310000       movzx    ecx, word ptr [rcx + 0x31f8]
000000014203f303  e83859c800           call     0x142cc4c40
000000014203f308  0f2ef7               ucomiss  xmm6, xmm7
000000014203f30b  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
000000014203f310  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
000000014203f315  7513                 jne      0x14203f32a
000000014203f317  488b8d20060000       mov      rcx, qword ptr [rbp + 0x620]
000000014203f31e  0fb789f8310000       movzx    ecx, word ptr [rcx + 0x31f8]
000000014203f325  e8b648c800           call     0x142cc3be0
000000014203f32a  488d4c2430           lea      rcx, [rsp + 0x30]
000000014203f32f  e88c8dfeff           call     0x1420280c0
000000014203f334  488d05ddb31702       lea      rax, [rip + 0x217b3dd]
000000014203f33b  48897c2438           mov      qword ptr [rsp + 0x38], rdi
000000014203f340  4889442430           mov      qword ptr [rsp + 0x30], rax
000000014203f345  0fb605f4859901       movzx    eax, byte ptr [rip + 0x19985f4]
000000014203f34c  48895c2440           mov      qword ptr [rsp + 0x40], rbx
000000014203f351  88442448             mov      byte ptr [rsp + 0x48], al
000000014203f355  84c0                 test     al, al
000000014203f357  740f                 je       0x14203f368
000000014203f359  4885ff               test     rdi, rdi
000000014203f35c  740a                 je       0x14203f368
000000014203f35e  e83dfcc0ff           call     0x141c4efa0
000000014203f363  4889442440           mov      qword ptr [rsp + 0x40], rax
000000014203f368  4c8bbd20060000       mov      r15, qword ptr [rbp + 0x620]
000000014203f36f  498bcf               mov      rcx, r15
000000014203f372  e8a9d00500           call     0x14209c420
000000014203f377  488b4508             mov      rax, qword ptr [rbp + 8]
000000014203f37b  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
000000014203f385  4c8ba5a8060000       mov      r12, qword ptr [rbp + 0x6a8]
000000014203f38c  4803c1               add      rax, rcx
000000014203f38f  48c1c822             ror      rax, 0x22
000000014203f393  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014203f39d  4833c1               xor      rax, rcx
000000014203f3a0  48c1c82b             ror      rax, 0x2b
000000014203f3a4  488b7028             mov      rsi, qword ptr [rax + 0x28]
000000014203f3a8  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
000000014203f3b2  482bf0               sub      rsi, rax
000000014203f3b5  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
000000014203f3bf  4833f0               xor      rsi, rax
000000014203f3c2  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
000000014203f3cc  482bf0               sub      rsi, rax
000000014203f3cf  48b83c5c868c8656be4b movabs   rax, 0x4bbe56868c865c3c
000000014203f3d9  4c2be0               sub      r12, rax
000000014203f3dc  48b88e000c5cd2fc064d movabs   rax, 0x4d06fcd25c0c008e
000000014203f3e6  4c33e0               xor      r12, rax
000000014203f3e9  48b86a3e573863a13a6c movabs   rax, 0x6c3aa16338573e6a
000000014203f3f3  4903c4               add      rax, r12
000000014203f3f6  7410                 je       0x14203f408
000000014203f3f8  48b8f240573863a13a6c movabs   rax, 0x6c3aa163385740f2
000000014203f402  4d8b2404             mov      r12, qword ptr [r12 + rax]
000000014203f406  eb03                 jmp      0x14203f40b
000000014203f408  4c8be3               mov      r12, rbx
000000014203f40b  418b4748             mov      eax, dword ptr [r15 + 0x48]
000000014203f40f  85c0                 test     eax, eax
000000014203f411  7e66                 jle      0x14203f479
000000014203f413  8bf8                 mov      edi, eax
000000014203f415  4d85e4               test     r12, r12
000000014203f418  7446                 je       0x14203f460
000000014203f41a  660f1f440000         nop      word ptr [rax + rax]
000000014203f420  4d8b7740             mov      r14, qword ptr [r15 + 0x40]
000000014203f424  4c03f3               add      r14, rbx
000000014203f427  4584ed               test     r13b, r13b
000000014203f42a  750e                 jne      0x14203f43a
000000014203f42c  4d8bc4               mov      r8, r12
000000014203f42f  488bd6               mov      rdx, rsi
000000014203f432  498bce               mov      rcx, r14
000000014203f435  e896ba0500           call     0x14209aed0
000000014203f43a  488bd6               mov      rdx, rsi
000000014203f43d  498bce               mov      rcx, r14
000000014203f440  e85bcb0500           call     0x14209bfa0
000000014203f445  4883c360             add      rbx, 0x60
000000014203f449  4883ef01             sub      rdi, 1
000000014203f44d  75d1                 jne      0x14203f420
000000014203f44f  4c8bb424b0000000     mov      r14, qword ptr [rsp + 0xb0]
000000014203f457  eb20                 jmp      0x14203f479
000000014203f459  0f1f8000000000       nop      dword ptr [rax]
000000014203f460  498b4f40             mov      rcx, qword ptr [r15 + 0x40]
000000014203f464  488bd6               mov      rdx, rsi
000000014203f467  4803cb               add      rcx, rbx
000000014203f46a  e831cb0500           call     0x14209bfa0
000000014203f46f  4883c360             add      rbx, 0x60
000000014203f473  4883ef01             sub      rdi, 1
000000014203f477  75e7                 jne      0x14203f460
000000014203f479  488d4c2430           lea      rcx, [rsp + 0x30]
000000014203f47e  e83d8cfeff           call     0x1420280c0
000000014203f483  4c8b7c2470           mov      r15, qword ptr [rsp + 0x70]
000000014203f488  4584ed               test     r13b, r13b
000000014203f48b  4c8b6c2478           mov      r13, qword ptr [rsp + 0x78]
000000014203f490  4c8ba424b8000000     mov      r12, qword ptr [rsp + 0xb8]
000000014203f498  488bb424a8000000     mov      rsi, qword ptr [rsp + 0xa8]
000000014203f4a0  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
000000014203f4a8  751c                 jne      0x14203f4c6
000000014203f4aa  49837e0800           cmp      qword ptr [r14 + 8], 0
000000014203f4af  7415                 je       0x14203f4c6
000000014203f4b1  488b8d20060000       mov      rcx, qword ptr [rbp + 0x620]
000000014203f4b8  33d2                 xor      edx, edx
000000014203f4ba  0fb789f8310000       movzx    ecx, word ptr [rcx + 0x31f8]
000000014203f4c1  e85a55c800           call     0x142cc4a20
000000014203f4c6  4881c480000000       add      rsp, 0x80
000000014203f4cd  415e                 pop      r14
000000014203f4cf  5f                   pop      rdi
000000014203f4d0  5d                   pop      rbp
000000014203f4d1  c3                   ret      
