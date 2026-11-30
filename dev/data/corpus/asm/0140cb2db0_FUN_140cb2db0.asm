; 0x140cb2db0..0x140cb3211 linear .pdata disassembly
0000000140cb2db0  488bc4               mov      rax, rsp
0000000140cb2db3  48895818             mov      qword ptr [rax + 0x18], rbx
0000000140cb2db7  48897020             mov      qword ptr [rax + 0x20], rsi
0000000140cb2dbb  55                   push     rbp
0000000140cb2dbc  57                   push     rdi
0000000140cb2dbd  4154                 push     r12
0000000140cb2dbf  4156                 push     r14
0000000140cb2dc1  4157                 push     r15
0000000140cb2dc3  488d68b9             lea      rbp, [rax - 0x47]
0000000140cb2dc7  4881ecd0000000       sub      rsp, 0xd0
0000000140cb2dce  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cb2dd2  458be1               mov      r12d, r9d
0000000140cb2dd5  4c896810             mov      qword ptr [rax + 0x10], r13
0000000140cb2dd9  4c8d4d4f             lea      r9, [rbp + 0x4f]
0000000140cb2ddd  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb2de7  4d8bf0               mov      r14, r8
0000000140cb2dea  4c8bfa               mov      r15, rdx
0000000140cb2ded  4c8d458f             lea      r8, [rbp - 0x71]
0000000140cb2df1  488bf9               mov      rdi, rcx
0000000140cb2df4  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cb2df8  49bd28a398471a42e201 movabs   r13, 0x1e2421a4798a328
0000000140cb2e02  488d4daf             lea      rcx, [rbp - 0x51]
0000000140cb2e06  4903dd               add      rbx, r13
0000000140cb2e09  48c1cb22             ror      rbx, 0x22
0000000140cb2e0d  4833d8               xor      rbx, rax
0000000140cb2e10  48c1cb2b             ror      rbx, 0x2b
0000000140cb2e14  e86785fcff           call     0x140c7b380
0000000140cb2e19  448b454f             mov      r8d, dword ptr [rbp + 0x4f]
0000000140cb2e1d  8b4d8f               mov      ecx, dword ptr [rbp - 0x71]
0000000140cb2e20  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb2e28  488bf2               mov      rsi, rdx
0000000140cb2e2b  482355b7             and      rdx, qword ptr [rbp - 0x49]
0000000140cb2e2f  482375af             and      rsi, qword ptr [rbp - 0x51]
0000000140cb2e33  488bc2               mov      rax, rdx
0000000140cb2e36  48d1e8               shr      rax, 1
0000000140cb2e39  48d3ee               shr      rsi, cl
0000000140cb2e3c  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb2e46  4823c1               and      rax, rcx
0000000140cb2e49  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cb2e53  482bd0               sub      rdx, rax
0000000140cb2e56  488bc2               mov      rax, rdx
0000000140cb2e59  4823d1               and      rdx, rcx
0000000140cb2e5c  48c1e802             shr      rax, 2
0000000140cb2e60  4823c1               and      rax, rcx
0000000140cb2e63  4803c2               add      rax, rdx
0000000140cb2e66  488bc8               mov      rcx, rax
0000000140cb2e69  48c1e904             shr      rcx, 4
0000000140cb2e6d  4803c8               add      rcx, rax
0000000140cb2e70  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb2e7a  4823c8               and      rcx, rax
0000000140cb2e7d  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb2e87  480fafc8             imul     rcx, rax
0000000140cb2e8b  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb2e94  48c1e938             shr      rcx, 0x38
0000000140cb2e98  4803c8               add      rcx, rax
0000000140cb2e9b  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb2ea2  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb2ea6  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb2eb0  48c1ca38             ror      rdx, 0x38
0000000140cb2eb4  488d4d9f             lea      rcx, [rbp - 0x61]
0000000140cb2eb8  4803d0               add      rdx, rax
0000000140cb2ebb  488b05d666ec02       mov      rax, qword ptr [rip + 0x2ec66d6]
0000000140cb2ec2  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb2ec9  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb2ed3  4833d0               xor      rdx, rax
0000000140cb2ed6  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb2ee0  482bd0               sub      rdx, rax
0000000140cb2ee3  0fb6050952b902       movzx    eax, byte ptr [rip + 0x2b95209]
0000000140cb2eea  4833d0               xor      rdx, rax
0000000140cb2eed  4889559f             mov      qword ptr [rbp - 0x61], rdx
0000000140cb2ef1  e84a0589ff           call     0x140543440
0000000140cb2ef6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb2f00  7615                 jbe      0x140cb2f17
0000000140cb2f02  86e4                 xchg     ah, ah
0000000140cb2f04  7730                 ja       0x140cb2f36
0000000140cb2f06  90                   nop      
0000000140cb2f07  90                   nop      
0000000140cb2f08  c7c798f31d19         mov      edi, 0x191df398
0000000140cb2f0e  81eebc9b949d         sub      esi, 0x9d949bbc
0000000140cb2f14  81c19e907613         add      ecx, 0x1376909e
0000000140cb2f1a  81c3db54f3bd         add      ebx, 0xbdf354db
0000000140cb2f20  51                   push     rcx
0000000140cb2f21  83c15b               add      ecx, 0x5b
0000000140cb2f24  7056                 jo       0x140cb2f7c
0000000140cb2f26  80ed5a               sub      ch, 0x5a
0000000140cb2f29  81eda5bb760c         sub      ebp, 0xc76bba5
0000000140cb2f2f  83c2ee               add      edx, -0x12
0000000140cb2f32  5c                   pop      rsp
0000000140cb2f33  5d                   pop      rbp
0000000140cb2f34  c1af77033969e7       shr      dword ptr [rdi + 0x69390377], 0xe7
0000000140cb2f3b  488b459f             mov      rax, qword ptr [rbp - 0x61]
0000000140cb2f3f  f7de                 neg      esi
0000000140cb2f41  488bd8               mov      rbx, rax
0000000140cb2f44  0f29b424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm6
0000000140cb2f4c  48c1e32b             shl      rbx, 0x2b
0000000140cb2f50  48c1e815             shr      rax, 0x15
0000000140cb2f54  480bd8               or       rbx, rax
0000000140cb2f57  4863c6               movsxd   rax, esi
0000000140cb2f5a  4823d8               and      rbx, rax
0000000140cb2f5d  807d7f00             cmp      byte ptr [rbp + 0x7f], 0
0000000140cb2f61  0f8589000000         jne      0x140cb2ff0
0000000140cb2f67  4c8d457f             lea      r8, [rbp + 0x7f]
0000000140cb2f6b  c6457f00             mov      byte ptr [rbp + 0x7f], 0
0000000140cb2f6f  498bd7               mov      rdx, r15
0000000140cb2f72  488bcf               mov      rcx, rdi
0000000140cb2f75  e83666ffff           call     0x140ca95b0
0000000140cb2f7a  807d7f00             cmp      byte ptr [rbp + 0x7f], 0
0000000140cb2f7e  0f28f0               movaps   xmm6, xmm0
0000000140cb2f81  7463                 je       0x140cb2fe6
0000000140cb2f83  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000140cb2f87  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb2f91  4903cd               add      rcx, r13
0000000140cb2f94  48c1c922             ror      rcx, 0x22
0000000140cb2f98  4833c8               xor      rcx, rax
0000000140cb2f9b  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cb2fa5  48c1c92b             ror      rcx, 0x2b
0000000140cb2fa9  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000140cb2fad  482bc8               sub      rcx, rax
0000000140cb2fb0  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cb2fba  4833c8               xor      rcx, rax
0000000140cb2fbd  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cb2fc7  482bc8               sub      rcx, rax
0000000140cb2fca  e8e15ef7ff           call     0x140c28eb0
0000000140cb2fcf  4885c0               test     rax, rax
0000000140cb2fd2  7412                 je       0x140cb2fe6
0000000140cb2fd4  488b08               mov      rcx, qword ptr [rax]
0000000140cb2fd7  ba12000000           mov      edx, 0x12
0000000140cb2fdc  4c8b4118             mov      r8, qword ptr [rcx + 0x18]
0000000140cb2fe0  488bc8               mov      rcx, rax
0000000140cb2fe3  41ffd0               call     r8
0000000140cb2fe6  f30f59b764060000     mulss    xmm6, dword ptr [rdi + 0x664]
0000000140cb2fee  eb08                 jmp      0x140cb2ff8
0000000140cb2ff0  f30f1035ec7a2c02     movss    xmm6, dword ptr [rip + 0x22c7aec]
0000000140cb2ff8  0f29bc24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm7
0000000140cb3000  4c8bac2408010000     mov      r13, qword ptr [rsp + 0x108]
0000000140cb3008  4885db               test     rbx, rbx
0000000140cb300b  0f84d2010000         je       0x140cb31e3
0000000140cb3011  0f57ff               xorps    xmm7, xmm7
0000000140cb3014  0f2ff7               comiss   xmm6, xmm7
0000000140cb3017  0f86c6010000         jbe      0x140cb31e3
0000000140cb301d  488d5320             lea      rdx, [rbx + 0x20]
0000000140cb3021  8b5b28               mov      ebx, dword ptr [rbx + 0x28]
0000000140cb3024  ffc3                 inc      ebx
0000000140cb3026  4103dc               add      ebx, r12d
0000000140cb3029  807d6f00             cmp      byte ptr [rbp + 0x6f], 0
0000000140cb302d  7561                 jne      0x140cb3090
0000000140cb302f  807d7700             cmp      byte ptr [rbp + 0x77], 0
0000000140cb3033  745b                 je       0x140cb3090
0000000140cb3035  0f28c6               movaps   xmm0, xmm6
0000000140cb3038  488d4d9f             lea      rcx, [rbp - 0x61]
0000000140cb303c  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb3040  4533c9               xor      r9d, r9d
0000000140cb3043  410f5906             mulps    xmm0, xmmword ptr [r14]
0000000140cb3047  41b802000000         mov      r8d, 2
0000000140cb304d  48ff87e0190000       inc      qword ptr [rdi + 0x19e0]
0000000140cb3054  488b87e0190000       mov      rax, qword ptr [rdi + 0x19e0]
0000000140cb305b  0f29459f             movaps   xmmword ptr [rbp - 0x61], xmm0
0000000140cb305f  f30f10059ddf2c02     movss    xmm0, dword ptr [rip + 0x22cdf9d]
0000000140cb3067  f30f11442438         movss    dword ptr [rsp + 0x38], xmm0
0000000140cb306d  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000140cb3072  488bcf               mov      rcx, rdi
0000000140cb3075  895c2428             mov      dword ptr [rsp + 0x28], ebx
0000000140cb3079  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb307e  e8fd020000           call     0x140cb3380
0000000140cb3083  8bc3                 mov      eax, ebx
0000000140cb3085  899fe4100000         mov      dword ptr [rdi + 0x10e4], ebx
0000000140cb308b  e955010000           jmp      0x140cb31e5
0000000140cb3090  0f28c6               movaps   xmm0, xmm6
0000000140cb3093  488d4d9f             lea      rcx, [rbp - 0x61]
0000000140cb3097  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb309b  4533c9               xor      r9d, r9d
0000000140cb309e  410f5906             mulps    xmm0, xmmword ptr [r14]
0000000140cb30a2  41b801000000         mov      r8d, 1
0000000140cb30a8  48ff87e0190000       inc      qword ptr [rdi + 0x19e0]
0000000140cb30af  488b87e0190000       mov      rax, qword ptr [rdi + 0x19e0]
0000000140cb30b6  0f29459f             movaps   xmmword ptr [rbp - 0x61], xmm0
0000000140cb30ba  f30f100542df2c02     movss    xmm0, dword ptr [rip + 0x22cdf42]
0000000140cb30c2  f30f11442438         movss    dword ptr [rsp + 0x38], xmm0
0000000140cb30c8  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000140cb30cd  488bcf               mov      rcx, rdi
0000000140cb30d0  895c2428             mov      dword ptr [rsp + 0x28], ebx
0000000140cb30d4  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb30d9  e8a2020000           call     0x140cb3380
0000000140cb30de  f30f100d4ad74502     movss    xmm1, dword ptr [rip + 0x245d74a]
0000000140cb30e6  0f57c0               xorps    xmm0, xmm0
0000000140cb30e9  f3480f2a0516edbb02   cvtsi2ss xmm0, qword ptr [rip + 0x2bbed16]
0000000140cb30f2  f30f5ec8             divss    xmm1, xmm0
0000000140cb30f6  0f2fcf               comiss   xmm1, xmm7
0000000140cb30f9  730a                 jae      0x140cb3105
0000000140cb30fb  f30f5c0df5de2c02     subss    xmm1, dword ptr [rip + 0x22cdef5]
0000000140cb3103  eb08                 jmp      0x140cb310d
0000000140cb3105  f30f580debde2c02     addss    xmm1, dword ptr [rip + 0x22cdeeb]
0000000140cb310d  48ff87e0190000       inc      qword ptr [rdi + 0x19e0]
0000000140cb3114  4c8db770080000       lea      r14, [rdi + 0x870]
0000000140cb311b  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb3123  488bb7e0190000       mov      rsi, qword ptr [rdi + 0x19e0]
0000000140cb312a  f3440f2cf9           cvttss2si r15d, xmm1
0000000140cb312f  7454                 je       0x140cb3185
0000000140cb3131  488d05e8cf4502       lea      rax, [rip + 0x245cfe8]
0000000140cb3138  c745dfffffffff       mov      dword ptr [rbp - 0x21], 0xffffffff
0000000140cb313f  488d55bf             lea      rdx, [rbp - 0x41]
0000000140cb3143  488945bf             mov      qword ptr [rbp - 0x41], rax
0000000140cb3147  498bce               mov      rcx, r14
0000000140cb314a  c745c703000000       mov      dword ptr [rbp - 0x39], 3
0000000140cb3151  488975cf             mov      qword ptr [rbp - 0x31], rsi
0000000140cb3155  895ddb               mov      dword ptr [rbp - 0x25], ebx
0000000140cb3158  c745e704000000       mov      dword ptr [rbp - 0x19], 4
0000000140cb315f  c745eb01000000       mov      dword ptr [rbp - 0x15], 1
0000000140cb3166  48c745ef0ad7233c     mov      qword ptr [rbp - 0x11], 0x3c23d70a
0000000140cb316e  c745d700000000       mov      dword ptr [rbp - 0x29], 0
0000000140cb3175  e866ceffff           call     0x140caffe0
0000000140cb317a  488b07               mov      rax, qword ptr [rdi]
0000000140cb317d  b201                 mov      dl, 1
0000000140cb317f  488bcf               mov      rcx, rdi
0000000140cb3182  ff5068               call     qword ptr [rax + 0x68]
0000000140cb3185  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb318d  418d141f             lea      edx, [r15 + rbx]
0000000140cb3191  743d                 je       0x140cb31d0
0000000140cb3193  418b4608             mov      eax, dword ptr [r14 + 8]
0000000140cb3197  83e801               sub      eax, 1
0000000140cb319a  7825                 js       0x140cb31c1
0000000140cb319c  4863c8               movsxd   rcx, eax
0000000140cb319f  486bc138             imul     rax, rcx, 0x38
0000000140cb31a3  490306               add      rax, qword ptr [r14]
0000000140cb31a6  83780803             cmp      dword ptr [rax + 8], 3
0000000140cb31aa  7506                 jne      0x140cb31b2
0000000140cb31ac  48397010             cmp      qword ptr [rax + 0x10], rsi
0000000140cb31b0  740c                 je       0x140cb31be
0000000140cb31b2  4883e838             sub      rax, 0x38
0000000140cb31b6  4883e901             sub      rcx, 1
0000000140cb31ba  79ea                 jns      0x140cb31a6
0000000140cb31bc  eb03                 jmp      0x140cb31c1
0000000140cb31be  895020               mov      dword ptr [rax + 0x20], edx
0000000140cb31c1  488b0f               mov      rcx, qword ptr [rdi]
0000000140cb31c4  b201                 mov      dl, 1
0000000140cb31c6  4c8b4168             mov      r8, qword ptr [rcx + 0x68]
0000000140cb31ca  488bcf               mov      rcx, rdi
0000000140cb31cd  41ffd0               call     r8
0000000140cb31d0  80bf851a000000       cmp      byte ptr [rdi + 0x1a85], 0
0000000140cb31d7  7406                 je       0x140cb31df
0000000140cb31d9  899fe4100000         mov      dword ptr [rdi + 0x10e4], ebx
0000000140cb31df  8bc3                 mov      eax, ebx
0000000140cb31e1  eb02                 jmp      0x140cb31e5
0000000140cb31e3  33c0                 xor      eax, eax
0000000140cb31e5  0f28bc24b0000000     movaps   xmm7, xmmword ptr [rsp + 0xb0]
0000000140cb31ed  4c8d9c24d0000000     lea      r11, [rsp + 0xd0]
0000000140cb31f5  498b5b40             mov      rbx, qword ptr [r11 + 0x40]
0000000140cb31f9  498b7348             mov      rsi, qword ptr [r11 + 0x48]
0000000140cb31fd  0f28b424c0000000     movaps   xmm6, xmmword ptr [rsp + 0xc0]
0000000140cb3205  498be3               mov      rsp, r11
0000000140cb3208  415f                 pop      r15
0000000140cb320a  415e                 pop      r14
0000000140cb320c  415c                 pop      r12
0000000140cb320e  5f                   pop      rdi
0000000140cb320f  5d                   pop      rbp
0000000140cb3210  c3                   ret      
