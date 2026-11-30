; 0x142cc2ae0..0x142cc304a linear .pdata disassembly
0000000142cc2ae0  4c8bdc               mov      r11, rsp
0000000142cc2ae3  55                   push     rbp
0000000142cc2ae4  53                   push     rbx
0000000142cc2ae5  56                   push     rsi
0000000142cc2ae6  57                   push     rdi
0000000142cc2ae7  4155                 push     r13
0000000142cc2ae9  4156                 push     r14
0000000142cc2aeb  4157                 push     r15
0000000142cc2aed  498dab48feffff       lea      rbp, [r11 - 0x1b8]
0000000142cc2af4  4881ec80020000       sub      rsp, 0x280
0000000142cc2afb  410f2973b8           movaps   xmmword ptr [r11 - 0x48], xmm6
0000000142cc2b00  410f297ba8           movaps   xmmword ptr [r11 - 0x58], xmm7
0000000142cc2b05  450f294398           movaps   xmmword ptr [r11 - 0x68], xmm8
0000000142cc2b0a  488b052f34e000       mov      rax, qword ptr [rip + 0xe0342f]
0000000142cc2b11  4833c4               xor      rax, rsp
0000000142cc2b14  48898540010000       mov      qword ptr [rbp + 0x140], rax
0000000142cc2b1b  48639988010000       movsxd   rbx, dword ptr [rcx + 0x188]
0000000142cc2b22  4c8db190000000       lea      r14, [rcx + 0x90]
0000000142cc2b29  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142cc2b2e  488bf1               mov      rsi, rcx
0000000142cc2b31  498bce               mov      rcx, r14
0000000142cc2b34  4d896318             mov      qword ptr [r11 + 0x18], r12
0000000142cc2b38  8d149d00000000       lea      edx, [rbx*4]
0000000142cc2b3f  e89cb50200           call     0x142cee0e0
0000000142cc2b44  8bd3                 mov      edx, ebx
0000000142cc2b46  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cc2b4b  498bce               mov      rcx, r14
0000000142cc2b4e  488bf8               mov      rdi, rax
0000000142cc2b51  e88ab50200           call     0x142cee0e0
0000000142cc2b56  4c8beb               mov      r13, rbx
0000000142cc2b59  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cc2b5e  488d1c9d00000000     lea      rbx, [rbx*4]
0000000142cc2b66  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cc2b6b  4c8bc3               mov      r8, rbx
0000000142cc2b6e  33d2                 xor      edx, edx
0000000142cc2b70  488bcf               mov      rcx, rdi
0000000142cc2b73  4c8bf8               mov      r15, rax
0000000142cc2b76  e8d5bd2300           call     0x142efe950
0000000142cc2b7b  4c8bc3               mov      r8, rbx
0000000142cc2b7e  33d2                 xor      edx, edx
0000000142cc2b80  498bcf               mov      rcx, r15
0000000142cc2b83  e8c8bd2300           call     0x142efe950
0000000142cc2b88  660f6f3560372e00     movdqa   xmm6, xmmword ptr [rip + 0x2e3760]
0000000142cc2b90  660f6f3d98e46c00     movdqa   xmm7, xmmword ptr [rip + 0x6ce498]
0000000142cc2b98  66440f6f054f7f2b00   movdqa   xmm8, xmmword ptr [rip + 0x2b7f4f]
0000000142cc2ba1  eb14                 jmp      0x142cc2bb7
0000000142cc2ba3  0f1f4000             nop      dword ptr [rax]
0000000142cc2ba7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cc2bb0  4c8db690000000       lea      r14, [rsi + 0x90]
0000000142cc2bb7  83be8801000000       cmp      dword ptr [rsi + 0x188], 0
0000000142cc2bbe  0f84de000000         je       0x142cc2ca2
0000000142cc2bc4  ba000a0000           mov      edx, 0xa00
0000000142cc2bc9  498bce               mov      rcx, r14
0000000142cc2bcc  e80fb50200           call     0x142cee0e0
0000000142cc2bd1  4c8be0               mov      r12, rax
0000000142cc2bd4  41bd08000000         mov      r13d, 8
0000000142cc2bda  8b8688010000         mov      eax, dword ptr [rsi + 0x188]
0000000142cc2be0  3d00020000           cmp      eax, 0x200
0000000142cc2be5  7e0f                 jle      0x142cc2bf6
0000000142cc2be7  83c03f               add      eax, 0x3f
0000000142cc2bea  99                   cdq      
0000000142cc2beb  83e23f               and      edx, 0x3f
0000000142cc2bee  448d2c02             lea      r13d, [rdx + rax]
0000000142cc2bf2  41c1fd06             sar      r13d, 6
0000000142cc2bf6  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cc2bfb  e830209dff           call     0x142694c30
0000000142cc2c00  33d2                 xor      edx, edx
0000000142cc2c02  498d7c2418           lea      rdi, [r12 + 0x18]
0000000142cc2c07  4533ff               xor      r15d, r15d
0000000142cc2c0a  4c8db670010000       lea      r14, [rsi + 0x170]
0000000142cc2c11  8b8e88010000         mov      ecx, dword ptr [rsi + 0x188]
0000000142cc2c17  3bd1                 cmp      edx, ecx
0000000142cc2c19  7d5b                 jge      0x142cc2c76
0000000142cc2c1b  428d1c2a             lea      ebx, [rdx + r13]
0000000142cc2c1f  895708               mov      dword ptr [rdi + 8], edx
0000000142cc2c22  3bcb                 cmp      ecx, ebx
0000000142cc2c24  488977e8             mov      qword ptr [rdi - 0x18], rsi
0000000142cc2c28  488d442438           lea      rax, [rsp + 0x38]
0000000142cc2c2d  488947f0             mov      qword ptr [rdi - 0x10], rax
0000000142cc2c31  4b8d14bf             lea      rdx, [r15 + r15*4]
0000000142cc2c35  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cc2c3a  4d8d04d4             lea      r8, [r12 + rdx*8]
0000000142cc2c3e  488907               mov      qword ptr [rdi], rax
0000000142cc2c41  4c8db670010000       lea      r14, [rsi + 0x170]
0000000142cc2c48  488b442428           mov      rax, qword ptr [rsp + 0x28]
0000000142cc2c4d  488d15dcddffff       lea      rdx, [rip - 0x2224]
0000000142cc2c54  0f4cd9               cmovl    ebx, ecx
0000000142cc2c57  488947f8             mov      qword ptr [rdi - 8], rax
0000000142cc2c5b  895f0c               mov      dword ptr [rdi + 0xc], ebx
0000000142cc2c5e  498b0e               mov      rcx, qword ptr [r14]
0000000142cc2c61  488b01               mov      rax, qword ptr [rcx]
0000000142cc2c64  ff5018               call     qword ptr [rax + 0x18]
0000000142cc2c67  41ffc7               inc      r15d
0000000142cc2c6a  4883c728             add      rdi, 0x28
0000000142cc2c6e  8bd3                 mov      edx, ebx
0000000142cc2c70  4183ff40             cmp      r15d, 0x40
0000000142cc2c74  7c9b                 jl       0x142cc2c11
0000000142cc2c76  498b0e               mov      rcx, qword ptr [r14]
0000000142cc2c79  488b01               mov      rax, qword ptr [rcx]
0000000142cc2c7c  ff5030               call     qword ptr [rax + 0x30]
0000000142cc2c7f  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cc2c84  e8977787fd           call     0x14053a420
0000000142cc2c89  498bd4               mov      rdx, r12
0000000142cc2c8c  488d8e90000000       lea      rcx, [rsi + 0x90]
0000000142cc2c93  e868b60200           call     0x142cee300
0000000142cc2c98  4c8b7c2428           mov      r15, qword ptr [rsp + 0x28]
0000000142cc2c9d  4c8b6c2440           mov      r13, qword ptr [rsp + 0x40]
0000000142cc2ca2  33ff                 xor      edi, edi
0000000142cc2ca4  32db                 xor      bl, bl
0000000142cc2ca6  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cc2cab  4d85ed               test     r13, r13
0000000142cc2cae  0f8e32030000         jle      0x142cc2fe6
0000000142cc2cb4  4533f6               xor      r14d, r14d
0000000142cc2cb7  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142cc2cbc  0f1f4000             nop      dword ptr [rax]
0000000142cc2cc0  41803c3f00           cmp      byte ptr [r15 + rdi], 0
0000000142cc2cc5  0f8461020000         je       0x142cc2f2c
0000000142cc2ccb  488b8680010000       mov      rax, qword ptr [rsi + 0x180]
0000000142cc2cd2  4533e4               xor      r12d, r12d
0000000142cc2cd5  33db                 xor      ebx, ebx
0000000142cc2cd7  41bb01000000         mov      r11d, 1
0000000142cc2cdd  458bfb               mov      r15d, r11d
0000000142cc2ce0  48630cb8             movsxd   rcx, dword ptr [rax + rdi*4]
0000000142cc2ce4  488b8688020000       mov      rax, qword ptr [rsi + 0x288]
0000000142cc2ceb  4869d1c0010000       imul     rdx, rcx, 0x1c0
0000000142cc2cf2  440fb68402b2010000   movzx    r8d, byte ptr [rdx + rax + 0x1b2]
0000000142cc2cfb  894d30               mov      dword ptr [rbp + 0x30], ecx
0000000142cc2cfe  8b8c0258010000       mov      ecx, dword ptr [rdx + rax + 0x158]
0000000142cc2d05  4488442420           mov      byte ptr [rsp + 0x20], r8b
0000000142cc2d0a  83f9ff               cmp      ecx, -1
0000000142cc2d0d  0f842b010000         je       0x142cc2e3e
0000000142cc2d13  0f1f4000             nop      dword ptr [rax]
0000000142cc2d17  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cc2d20  4863c1               movsxd   rax, ecx
0000000142cc2d23  4c8d2c40             lea      r13, [rax + rax*2]
0000000142cc2d27  488b86b8020000       mov      rax, qword ptr [rsi + 0x2b8]
0000000142cc2d2e  49c1e506             shl      r13, 6
0000000142cc2d32  4c896c2458           mov      qword ptr [rsp + 0x58], r13
0000000142cc2d37  468b442848           mov      r8d, dword ptr [rax + r13 + 0x48]
0000000142cc2d3c  4183f8ff             cmp      r8d, -1
0000000142cc2d40  0f84d4000000         je       0x142cc2e1a
0000000142cc2d46  440fb66c2420         movzx    r13d, byte ptr [rsp + 0x20]
0000000142cc2d4c  0f1f4000             nop      dword ptr [rax]
0000000142cc2d50  4883fb20             cmp      rbx, 0x20
0000000142cc2d54  0f8dbb000000         jge      0x142cc2e15
0000000142cc2d5a  458bc8               mov      r9d, r8d
0000000142cc2d5d  4183e001             and      r8d, 1
0000000142cc2d61  41d1f9               sar      r9d, 1
0000000142cc2d64  4963c1               movsxd   rax, r9d
0000000142cc2d67  486bd058             imul     rdx, rax, 0x58
0000000142cc2d6b  4b8d0440             lea      rax, [r8 + r8*2]
0000000142cc2d6f  418bf8               mov      edi, r8d
0000000142cc2d72  48039648030000       add      rdx, qword ptr [rsi + 0x348]
0000000142cc2d79  488d0c8500000000     lea      rcx, [rax*4]
0000000142cc2d81  837a3800             cmp      dword ptr [rdx + 0x38], 0
0000000142cc2d85  448b44111c           mov      r8d, dword ptr [rcx + rdx + 0x1c]
0000000142cc2d8a  747f                 je       0x142cc2e0b
0000000142cc2d8c  488bc2               mov      rax, rdx
0000000142cc2d8f  482bc1               sub      rax, rcx
0000000142cc2d92  48634020             movsxd   rax, dword ptr [rax + 0x20]
0000000142cc2d96  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc2d9a  488b86b8020000       mov      rax, qword ptr [rsi + 0x2b8]
0000000142cc2da1  48c1e106             shl      rcx, 6
0000000142cc2da5  80bc01b000000001     cmp      byte ptr [rcx + rax + 0xb0], 1
0000000142cc2dad  755c                 jne      0x142cc2e0b
0000000142cc2daf  4c63740150           movsxd   r14, dword ptr [rcx + rax + 0x50]
0000000142cc2db4  488b8688020000       mov      rax, qword ptr [rsi + 0x288]
0000000142cc2dbb  4969cec0010000       imul     rcx, r14, 0x1c0
0000000142cc2dc2  440fb69401ac010000   movzx    r10d, byte ptr [rcx + rax + 0x1ac]
0000000142cc2dcb  4584ed               test     r13b, r13b
0000000142cc2dce  7407                 je       0x142cc2dd7
0000000142cc2dd0  4584d2               test     r10b, r10b
0000000142cc2dd3  7436                 je       0x142cc2e0b
0000000142cc2dd5  eb06                 jmp      0x142cc2ddd
0000000142cc2dd7  4180fa02             cmp      r10b, 2
0000000142cc2ddb  752e                 jne      0x142cc2e0b
0000000142cc2ddd  85ff                 test     edi, edi
0000000142cc2ddf  7407                 je       0x142cc2de8
0000000142cc2de1  33c0                 xor      eax, eax
0000000142cc2de3  418bcb               mov      ecx, r11d
0000000142cc2de6  eb05                 jmp      0x142cc2ded
0000000142cc2de8  418bc3               mov      eax, r11d
0000000142cc2deb  33c9                 xor      ecx, ecx
0000000142cc2ded  890a                 mov      dword ptr [rdx], ecx
0000000142cc2def  41ffc4               inc      r12d
0000000142cc2df2  894204               mov      dword ptr [rdx + 4], eax
0000000142cc2df5  41ffc3               inc      r11d
0000000142cc2df8  44898c9dc0000000     mov      dword ptr [rbp + rbx*4 + 0xc0], r9d
0000000142cc2e00  48ffc3               inc      rbx
0000000142cc2e03  468974bd30           mov      dword ptr [rbp + r15*4 + 0x30], r14d
0000000142cc2e08  49ffc7               inc      r15
0000000142cc2e0b  4183f8ff             cmp      r8d, -1
0000000142cc2e0f  0f853bffffff         jne      0x142cc2d50
0000000142cc2e15  4c8b6c2458           mov      r13, qword ptr [rsp + 0x58]
0000000142cc2e1a  488b86b8020000       mov      rax, qword ptr [rsi + 0x2b8]
0000000142cc2e21  428b4c2854           mov      ecx, dword ptr [rax + r13 + 0x54]
0000000142cc2e26  83f9ff               cmp      ecx, -1
0000000142cc2e29  0f85f1feffff         jne      0x142cc2d20
0000000142cc2e2f  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142cc2e34  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142cc2e39  4c8b6c2440           mov      r13, qword ptr [rsp + 0x40]
0000000142cc2e3e  0f281ddb7e3a00       movaps   xmm3, xmmword ptr [rip + 0x3a7edb]
0000000142cc2e45  488d4e08             lea      rcx, [rsi + 8]
0000000142cc2e49  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cc2e4e  0f28d3               movaps   xmm2, xmm3
0000000142cc2e51  0f28cf               movaps   xmm1, xmm7
0000000142cc2e54  66c745a80000         mov      word ptr [rbp - 0x58], 0
0000000142cc2e5a  c745a414000000       mov      dword ptr [rbp - 0x5c], 0x14
0000000142cc2e61  4533c0               xor      r8d, r8d
0000000142cc2e64  c645aa00             mov      byte ptr [rbp - 0x56], 0
0000000142cc2e68  bae0000000           mov      edx, 0xe0
0000000142cc2e6d  f30f1004b8           movss    xmm0, dword ptr [rax + rdi*4]
0000000142cc2e72  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142cc2e77  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc2e7b  0f5cd0               subps    xmm2, xmm0
0000000142cc2e7e  44895d00             mov      dword ptr [rbp], r11d
0000000142cc2e82  410f28c0             movaps   xmm0, xmm8
0000000142cc2e86  44896510             mov      dword ptr [rbp + 0x10], r12d
0000000142cc2e8a  48c7451800000000     mov      qword ptr [rbp + 0x18], 0
0000000142cc2e92  c7452000000000       mov      dword ptr [rbp + 0x20], 0
0000000142cc2e99  0f295dd0             movaps   xmmword ptr [rbp - 0x30], xmm3
0000000142cc2e9d  0f5910               mulps    xmm2, xmmword ptr [rax]
0000000142cc2ea0  8b4030               mov      eax, dword ptr [rax + 0x30]
0000000142cc2ea3  8945a0               mov      dword ptr [rbp - 0x60], eax
0000000142cc2ea6  488d4530             lea      rax, [rbp + 0x30]
0000000142cc2eaa  488945f8             mov      qword ptr [rbp - 8], rax
0000000142cc2eae  488d85c0000000       lea      rax, [rbp + 0xc0]
0000000142cc2eb5  48894508             mov      qword ptr [rbp + 8], rax
0000000142cc2eb9  0f54c2               andps    xmm0, xmm2
0000000142cc2ebc  0f2955b0             movaps   xmmword ptr [rbp - 0x50], xmm2
0000000142cc2ec0  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc2ec4  0f28c6               movaps   xmm0, xmm6
0000000142cc2ec7  488975f0             mov      qword ptr [rbp - 0x10], rsi
0000000142cc2ecb  0f5ec2               divps    xmm0, xmm2
0000000142cc2ece  0f54c1               andps    xmm0, xmm1
0000000142cc2ed1  0f550d281b2c00       andnps   xmm1, xmmword ptr [rip + 0x2c1b28]
0000000142cc2ed8  0f56c1               orps     xmm0, xmm1
0000000142cc2edb  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cc2edf  0f2845a0             movaps   xmm0, xmmword ptr [rbp - 0x60]
0000000142cc2ee3  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cc2ee7  e854af0200           call     0x142cede40
0000000142cc2eec  488d55b0             lea      rdx, [rbp - 0x50]
0000000142cc2ef0  488bc8               mov      rcx, rax
0000000142cc2ef3  488bd8               mov      rbx, rax
0000000142cc2ef6  e8954b0300           call     0x142cf7a90
0000000142cc2efb  4c89b3d0000000       mov      qword ptr [rbx + 0xd0], r14
0000000142cc2f02  4c8bc3               mov      r8, rbx
0000000142cc2f05  488b8e70010000       mov      rcx, qword ptr [rsi + 0x170]
0000000142cc2f0c  4c8bf3               mov      r14, rbx
0000000142cc2f0f  48895c2448           mov      qword ptr [rsp + 0x48], rbx
0000000142cc2f14  488b11               mov      rdx, qword ptr [rcx]
0000000142cc2f17  4c8b4a28             mov      r9, qword ptr [rdx + 0x28]
0000000142cc2f1b  488d157e6a0300       lea      rdx, [rip + 0x36a7e]
0000000142cc2f22  41ffd1               call     r9
0000000142cc2f25  4c8b7c2428           mov      r15, qword ptr [rsp + 0x28]
0000000142cc2f2a  b301                 mov      bl, 1
0000000142cc2f2c  48ffc7               inc      rdi
0000000142cc2f2f  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cc2f34  493bfd               cmp      rdi, r13
0000000142cc2f37  0f8c83fdffff         jl       0x142cc2cc0
0000000142cc2f3d  4d85f6               test     r14, r14
0000000142cc2f40  740d                 je       0x142cc2f4f
0000000142cc2f42  488b8e70010000       mov      rcx, qword ptr [rsi + 0x170]
0000000142cc2f49  488b01               mov      rax, qword ptr [rcx]
0000000142cc2f4c  ff5030               call     qword ptr [rax + 0x30]
0000000142cc2f4f  84db                 test     bl, bl
0000000142cc2f51  0f848f000000         je       0x142cc2fe6
0000000142cc2f57  4d85f6               test     r14, r14
0000000142cc2f5a  7438                 je       0x142cc2f94
0000000142cc2f5c  0f1f4000             nop      dword ptr [rax]
0000000142cc2f60  498b9ed0000000       mov      rbx, qword ptr [r14 + 0xd0]
0000000142cc2f67  498bce               mov      rcx, r14
0000000142cc2f6a  e8e14e0300           call     0x142cf7e50
0000000142cc2f6f  498bce               mov      rcx, r14
0000000142cc2f72  e8994c0300           call     0x142cf7c10
0000000142cc2f77  4533c9               xor      r9d, r9d
0000000142cc2f7a  488d4e08             lea      rcx, [rsi + 8]
0000000142cc2f7e  41b8e0000000         mov      r8d, 0xe0
0000000142cc2f84  498bd6               mov      rdx, r14
0000000142cc2f87  e8d4b00200           call     0x142cee060
0000000142cc2f8c  4c8bf3               mov      r14, rbx
0000000142cc2f8f  4885db               test     rbx, rbx
0000000142cc2f92  75cc                 jne      0x142cc2f60
0000000142cc2f94  33db                 xor      ebx, ebx
0000000142cc2f96  41803c1f00           cmp      byte ptr [r15 + rbx], 0
0000000142cc2f9b  7421                 je       0x142cc2fbe
0000000142cc2f9d  488b8680010000       mov      rax, qword ptr [rsi + 0x180]
0000000142cc2fa4  488bd6               mov      rdx, rsi
0000000142cc2fa7  48630c98             movsxd   rcx, dword ptr [rax + rbx*4]
0000000142cc2fab  4869c9c0010000       imul     rcx, rcx, 0x1c0
0000000142cc2fb2  48038e88020000       add      rcx, qword ptr [rsi + 0x288]
0000000142cc2fb9  e87203ffff           call     0x142cb3330
0000000142cc2fbe  48ffc3               inc      rbx
0000000142cc2fc1  493bdd               cmp      rbx, r13
0000000142cc2fc4  7cd0                 jl       0x142cc2f96
0000000142cc2fc6  488d8eb0010000       lea      rcx, [rsi + 0x1b0]
0000000142cc2fcd  488bd6               mov      rdx, rsi
0000000142cc2fd0  e89bc9feff           call     0x142caf970
0000000142cc2fd5  80be9101000000       cmp      byte ptr [rsi + 0x191], 0
0000000142cc2fdc  0f84cefbffff         je       0x142cc2bb0
0000000142cc2fe2  32c0                 xor      al, al
0000000142cc2fe4  eb02                 jmp      0x142cc2fe8
0000000142cc2fe6  b001                 mov      al, 1
0000000142cc2fe8  498bd7               mov      rdx, r15
0000000142cc2feb  888692010000         mov      byte ptr [rsi + 0x192], al
0000000142cc2ff1  488d8e90000000       lea      rcx, [rsi + 0x90]
0000000142cc2ff8  e803b30200           call     0x142cee300
0000000142cc2ffd  488b542430           mov      rdx, qword ptr [rsp + 0x30]
0000000142cc3002  488d8e90000000       lea      rcx, [rsi + 0x90]
0000000142cc3009  e8f2b20200           call     0x142cee300
0000000142cc300e  4c8ba424d0020000     mov      r12, qword ptr [rsp + 0x2d0]
0000000142cc3016  488b8d40010000       mov      rcx, qword ptr [rbp + 0x140]
0000000142cc301d  4833cc               xor      rcx, rsp
0000000142cc3020  e81b0da0ff           call     0x1426c3d40
0000000142cc3025  4c8d9c2480020000     lea      r11, [rsp + 0x280]
0000000142cc302d  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cc3032  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cc3037  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cc303c  498be3               mov      rsp, r11
0000000142cc303f  415f                 pop      r15
0000000142cc3041  415e                 pop      r14
0000000142cc3043  415d                 pop      r13
0000000142cc3045  5f                   pop      rdi
0000000142cc3046  5e                   pop      rsi
0000000142cc3047  5b                   pop      rbx
0000000142cc3048  5d                   pop      rbp
0000000142cc3049  c3                   ret      
