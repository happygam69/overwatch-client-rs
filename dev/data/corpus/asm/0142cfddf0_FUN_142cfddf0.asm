; 0x142cfddf0..0x142cfdf41 linear .pdata disassembly
0000000142cfddf0  4c8bdc               mov      r11, rsp
0000000142cfddf3  49895b08             mov      qword ptr [r11 + 8], rbx
0000000142cfddf7  55                   push     rbp
0000000142cfddf8  56                   push     rsi
0000000142cfddf9  57                   push     rdi
0000000142cfddfa  4156                 push     r14
0000000142cfddfc  4157                 push     r15
0000000142cfddfe  4881ec00010000       sub      rsp, 0x100
0000000142cfde05  488b053481dc00       mov      rax, qword ptr [rip + 0xdc8134]
0000000142cfde0c  4833c4               xor      rax, rsp
0000000142cfde0f  48898424f0000000     mov      qword ptr [rsp + 0xf0], rax
0000000142cfde17  49634120             movsxd   rax, dword ptr [r9 + 0x20]
0000000142cfde1b  4c8bfa               mov      r15, rdx
0000000142cfde1e  498b90b8020000       mov      rdx, qword ptr [r8 + 0x2b8]
0000000142cfde25  498bf8               mov      rdi, r8
0000000142cfde28  0f2805d16b2800       movaps   xmm0, xmmword ptr [rip + 0x286bd1]
0000000142cfde2f  488bb42450010000     mov      rsi, qword ptr [rsp + 0x150]
0000000142cfde37  488bac2458010000     mov      rbp, qword ptr [rsp + 0x158]
0000000142cfde3f  488d1c40             lea      rbx, [rax + rax*2]
0000000142cfde43  4c8bb42460010000     mov      r14, qword ptr [rsp + 0x160]
0000000142cfde4b  33c0                 xor      eax, eax
0000000142cfde4d  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cfde52  89442428             mov      dword ptr [rsp + 0x28], eax
0000000142cfde56  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cfde5b  89442448             mov      dword ptr [rsp + 0x48], eax
0000000142cfde5f  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cfde64  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cfde69  41884398             mov      byte ptr [r11 - 0x68], al
0000000142cfde6d  49634114             movsxd   rax, dword ptr [r9 + 0x14]
0000000142cfde71  48c1e306             shl      rbx, 6
0000000142cfde75  4803da               add      rbx, rdx
0000000142cfde78  488d0c40             lea      rcx, [rax + rax*2]
0000000142cfde7c  48c1e106             shl      rcx, 6
0000000142cfde80  4803ca               add      rcx, rdx
0000000142cfde83  498d53a8             lea      rdx, [r11 - 0x58]
0000000142cfde87  e8c4aafbff           call     0x142cb8950
0000000142cfde8c  4c8bc7               mov      r8, rdi
0000000142cfde8f  488d9424d0000000     lea      rdx, [rsp + 0xd0]
0000000142cfde97  488bcb               mov      rcx, rbx
0000000142cfde9a  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfde9d  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cfdea2  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cfdea6  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cfdeab  e8a0aafbff           call     0x142cb8950
0000000142cfdeb0  488d542420           lea      rdx, [rsp + 0x20]
0000000142cfdeb5  498bcf               mov      rcx, r15
0000000142cfdeb8  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfdebb  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cfdec0  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cfdec4  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cfdec7  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000142cfdecc  0f104e10             movups   xmm1, xmmword ptr [rsi + 0x10]
0000000142cfded0  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cfded5  0f104d10             movups   xmm1, xmmword ptr [rbp + 0x10]
0000000142cfded9  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cfdede  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000142cfdee2  0f298c2490000000     movaps   xmmword ptr [rsp + 0x90], xmm1
0000000142cfdeea  0f280d2fce3600       movaps   xmm1, xmmword ptr [rip + 0x36ce2f]
0000000142cfdef1  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000142cfdef9  410f1006             movups   xmm0, xmmword ptr [r14]
0000000142cfdefd  0f298c24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm1
0000000142cfdf05  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000142cfdf0d  c68424c100000001     mov      byte ptr [rsp + 0xc1], 1
0000000142cfdf15  e846b5fcff           call     0x142cc9460
0000000142cfdf1a  488b8c24f0000000     mov      rcx, qword ptr [rsp + 0xf0]
0000000142cfdf22  4833cc               xor      rcx, rsp
0000000142cfdf25  e8165e9cff           call     0x1426c3d40
0000000142cfdf2a  488b9c2430010000     mov      rbx, qword ptr [rsp + 0x130]
0000000142cfdf32  4881c400010000       add      rsp, 0x100
0000000142cfdf39  415f                 pop      r15
0000000142cfdf3b  415e                 pop      r14
0000000142cfdf3d  5f                   pop      rdi
0000000142cfdf3e  5e                   pop      rsi
0000000142cfdf3f  5d                   pop      rbp
0000000142cfdf40  c3                   ret      
