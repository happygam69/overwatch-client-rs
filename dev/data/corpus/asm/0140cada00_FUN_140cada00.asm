; 0x140cada00..0x140cadba0 linear .pdata disassembly
0000000140cada00  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cada05  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cada0a  57                   push     rdi
0000000140cada0b  4883ec30             sub      rsp, 0x30
0000000140cada0f  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140cada14  0f28f1               movaps   xmm6, xmm1
0000000140cada17  498be8               mov      rbp, r8
0000000140cada1a  4c8bd9               mov      r11, rcx
0000000140cada1d  4584c9               test     r9b, r9b
0000000140cada20  7478                 je       0x140cada9a
0000000140cada22  448b4918             mov      r9d, dword ptr [rcx + 0x18]
0000000140cada26  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cada29  413bc1               cmp      eax, r9d
0000000140cada2c  7339                 jae      0x140cada67
0000000140cada2e  498b5308             mov      rdx, qword ptr [r11 + 8]
0000000140cada32  448d4001             lea      r8d, [rax + 1]
0000000140cada36  8bc8                 mov      ecx, eax
0000000140cada38  4589431c             mov      dword ptr [r11 + 0x1c], r8d
0000000140cada3c  41c1e806             shr      r8d, 6
0000000140cada40  48d3ea               shr      rdx, cl
0000000140cada43  c1e806               shr      eax, 6
0000000140cada46  413bc0               cmp      eax, r8d
0000000140cada49  7417                 je       0x140cada62
0000000140cada4b  418d413f             lea      eax, [r9 + 0x3f]
0000000140cada4f  c1e806               shr      eax, 6
0000000140cada52  443bc0               cmp      r8d, eax
0000000140cada55  730b                 jae      0x140cada62
0000000140cada57  498b03               mov      rax, qword ptr [r11]
0000000140cada5a  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140cada5e  49894b08             mov      qword ptr [r11 + 8], rcx
0000000140cada62  f6c201               test     dl, 1
0000000140cada65  7533                 jne      0x140cada9a
0000000140cada67  f30f5935112d4602     mulss    xmm6, dword ptr [rip + 0x2462d11]
0000000140cada6f  f30f583581352d02     addss    xmm6, dword ptr [rip + 0x22d3581]
0000000140cada77  f30f2cce             cvttss2si ecx, xmm6
0000000140cada7b  8d41ff               lea      eax, [rcx - 1]
0000000140cada7e  660f6ec1             movd     xmm0, ecx
0000000140cada82  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cada85  0f2fc6               comiss   xmm0, xmm6
0000000140cada88  660f46c1             cmovbe   ax, cx
0000000140cada8c  0fb7c0               movzx    eax, ax
0000000140cada8f  660f6ec0             movd     xmm0, eax
0000000140cada93  32c0                 xor      al, al
0000000140cada95  e9ac000000           jmp      0x140cadb46
0000000140cada9a  418b7b18             mov      edi, dword ptr [r11 + 0x18]
0000000140cada9e  4c8d0d0b52bc02       lea      r9, [rip + 0x2bc520b]
0000000140cadaa5  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000140cadaaa  4533c0               xor      r8d, r8d
0000000140cadaad  0f1f00               nop      dword ptr [rax]
0000000140cadab0  418b431c             mov      eax, dword ptr [r11 + 0x1c]
0000000140cadab4  418b31               mov      esi, dword ptr [r9]
0000000140cadab7  3bc7                 cmp      eax, edi
0000000140cadab9  7338                 jae      0x140cadaf3
0000000140cadabb  498b5308             mov      rdx, qword ptr [r11 + 8]
0000000140cadabf  448d5001             lea      r10d, [rax + 1]
0000000140cadac3  8bc8                 mov      ecx, eax
0000000140cadac5  4589531c             mov      dword ptr [r11 + 0x1c], r10d
0000000140cadac9  41c1ea06             shr      r10d, 6
0000000140cadacd  48d3ea               shr      rdx, cl
0000000140cadad0  c1e806               shr      eax, 6
0000000140cadad3  413bc2               cmp      eax, r10d
0000000140cadad6  7416                 je       0x140cadaee
0000000140cadad8  8d473f               lea      eax, [rdi + 0x3f]
0000000140cadadb  c1e806               shr      eax, 6
0000000140cadade  443bd0               cmp      r10d, eax
0000000140cadae1  730b                 jae      0x140cadaee
0000000140cadae3  498b03               mov      rax, qword ptr [r11]
0000000140cadae6  4a8b0cd0             mov      rcx, qword ptr [rax + r10*8]
0000000140cadaea  49894b08             mov      qword ptr [r11 + 8], rcx
0000000140cadaee  f6c201               test     dl, 1
0000000140cadaf1  7578                 jne      0x140cadb6b
0000000140cadaf3  41ffc0               inc      r8d
0000000140cadaf6  4983c104             add      r9, 4
0000000140cadafa  4183f803             cmp      r8d, 3
0000000140cadafe  72b0                 jb       0x140cadab0
0000000140cadb00  ba20000000           mov      edx, 0x20
0000000140cadb05  498bcb               mov      rcx, r11
0000000140cadb08  e8e35797ff           call     0x1406232f0
0000000140cadb0d  448bc0               mov      r8d, eax
0000000140cadb10  f30f5935682c4602     mulss    xmm6, dword ptr [rip + 0x2462c68]
0000000140cadb18  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140cadb1d  f30f5835d3342d02     addss    xmm6, dword ptr [rip + 0x22d34d3]
0000000140cadb25  f30f2cce             cvttss2si ecx, xmm6
0000000140cadb29  8d41ff               lea      eax, [rcx - 1]
0000000140cadb2c  660f6ec1             movd     xmm0, ecx
0000000140cadb30  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cadb33  0f2fc6               comiss   xmm0, xmm6
0000000140cadb36  660f46c1             cmovbe   ax, cx
0000000140cadb3a  0fb7c0               movzx    eax, ax
0000000140cadb3d  4103c0               add      eax, r8d
0000000140cadb40  660f6ec0             movd     xmm0, eax
0000000140cadb44  b001                 mov      al, 1
0000000140cadb46  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cadb4b  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140cadb50  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cadb53  f30f5905052c4602     mulss    xmm0, dword ptr [rip + 0x2462c05]
0000000140cadb5b  f30f114500           movss    dword ptr [rbp], xmm0
0000000140cadb60  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140cadb65  4883c430             add      rsp, 0x30
0000000140cadb69  5f                   pop      rdi
0000000140cadb6a  c3                   ret      
0000000140cadb6b  8bd6                 mov      edx, esi
0000000140cadb6d  498bcb               mov      rcx, r11
0000000140cadb70  e87b5797ff           call     0x1406232f0
0000000140cadb75  8d4eff               lea      ecx, [rsi - 1]
0000000140cadb78  4c8bc0               mov      r8, rax
0000000140cadb7b  0fb6d1               movzx    edx, cl
0000000140cadb7e  410fa3d0             bt       r8d, edx
0000000140cadb82  738c                 jae      0x140cadb10
0000000140cadb84  b920000000           mov      ecx, 0x20
0000000140cadb89  ba01000000           mov      edx, 1
0000000140cadb8e  2bce                 sub      ecx, esi
0000000140cadb90  d3e2                 shl      edx, cl
0000000140cadb92  8bce                 mov      ecx, esi
0000000140cadb94  ffca                 dec      edx
0000000140cadb96  d3e2                 shl      edx, cl
0000000140cadb98  440bc2               or       r8d, edx
0000000140cadb9b  e970ffffff           jmp      0x140cadb10
