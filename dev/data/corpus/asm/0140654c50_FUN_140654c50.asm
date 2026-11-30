; 0x140654c50..0x140654e14 linear .pdata disassembly
0000000140654c50  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140654c55  44894c2420           mov      dword ptr [rsp + 0x20], r9d
0000000140654c5a  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000140654c5f  55                   push     rbp
0000000140654c60  56                   push     rsi
0000000140654c61  57                   push     rdi
0000000140654c62  4154                 push     r12
0000000140654c64  4155                 push     r13
0000000140654c66  4156                 push     r14
0000000140654c68  4157                 push     r15
0000000140654c6a  4883ec30             sub      rsp, 0x30
0000000140654c6e  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000140654c72  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140654c7c  4803c8               add      rcx, rax
0000000140654c7f  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140654c84  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
0000000140654c8e  498bd8               mov      rbx, r8
0000000140654c91  4833c8               xor      rcx, rax
0000000140654c94  4c8bea               mov      r13, rdx
0000000140654c97  e8545fefff           call     0x14054abf0
0000000140654c9c  33ed                 xor      ebp, ebp
0000000140654c9e  c7431cffffffff       mov      dword ptr [rbx + 0x1c], 0xffffffff
0000000140654ca5  896b18               mov      dword ptr [rbx + 0x18], ebp
0000000140654ca8  488d7b18             lea      rdi, [rbx + 0x18]
0000000140654cac  48896b08             mov      qword ptr [rbx + 8], rbp
0000000140654cb0  4c8d7b1c             lea      r15, [rbx + 0x1c]
0000000140654cb4  488d4850             lea      rcx, [rax + 0x50]
0000000140654cb8  40886b10             mov      byte ptr [rbx + 0x10], bpl
0000000140654cbc  f30f10b1a0000000     movss    xmm6, dword ptr [rcx + 0xa0]
0000000140654cc4  488d7310             lea      rsi, [rbx + 0x10]
0000000140654cc8  e8f30c5900           call     0x140be59c0
0000000140654ccd  f30f58c6             addss    xmm0, xmm6
0000000140654cd1  0f57c9               xorps    xmm1, xmm1
0000000140654cd4  f30f10c8             movss    xmm1, xmm0
0000000140654cd8  0f57c0               xorps    xmm0, xmm0
0000000140654cdb  0f28d0               movaps   xmm2, xmm0
0000000140654cde  f30f5fd1             maxss    xmm2, xmm1
0000000140654ce2  f30f591576c19202     mulss    xmm2, dword ptr [rip + 0x292c176]
0000000140654cea  0f2f159f2e9302       comiss   xmm2, dword ptr [rip + 0x2932e9f]
0000000140654cf1  f30f2cc2             cvttss2si eax, xmm2
0000000140654cf5  7205                 jb       0x140654cfc
0000000140654cf7  b8ffff0000           mov      eax, 0xffff
0000000140654cfc  0fb7d0               movzx    edx, ax
0000000140654cff  41b810000000         mov      r8d, 0x10
0000000140654d05  488bcb               mov      rcx, rbx
0000000140654d08  e8b317fdff           call     0x1406264c0
0000000140654d0d  e85e401400           call     0x140798d70
0000000140654d12  0fb6d0               movzx    edx, al
0000000140654d15  41b808000000         mov      r8d, 8
0000000140654d1b  488bcb               mov      rcx, rbx
0000000140654d1e  e89d17fdff           call     0x1406264c0
0000000140654d23  4d8db5300e0000       lea      r14, [r13 + 0xe30]
0000000140654d2a  488bd3               mov      rdx, rbx
0000000140654d2d  498bce               mov      rcx, r14
0000000140654d30  e84bf55b00           call     0x140c14280
0000000140654d35  40382e               cmp      byte ptr [rsi], bpl
0000000140654d38  0f8684000000         jbe      0x140654dc2
0000000140654d3e  8b07                 mov      eax, dword ptr [rdi]
0000000140654d40  8b4b14               mov      ecx, dword ptr [rbx + 0x14]
0000000140654d43  c1e803               shr      eax, 3
0000000140654d46  83c008               add      eax, 8
0000000140654d49  3bc1                 cmp      eax, ecx
0000000140654d4b  763f                 jbe      0x140654d8c
0000000140654d4d  8db0ff000000         lea      esi, [rax + 0xff]
0000000140654d53  81e600ffffff         and      esi, 0xffffff00
0000000140654d59  85c9                 test     ecx, ecx
0000000140654d5b  740c                 je       0x140654d69
0000000140654d5d  488b0b               mov      rcx, qword ptr [rbx]
0000000140654d60  8bd6                 mov      edx, esi
0000000140654d62  e8f9195601           call     0x141bb6760
0000000140654d67  eb08                 jmp      0x140654d71
0000000140654d69  488bce               mov      rcx, rsi
0000000140654d6c  e88f5d4c01           call     0x141b1ab00
0000000140654d71  488903               mov      qword ptr [rbx], rax
0000000140654d74  4c8d5318             lea      r10, [rbx + 0x18]
0000000140654d78  897314               mov      dword ptr [rbx + 0x14], esi
0000000140654d7b  4c8d7b1c             lea      r15, [rbx + 0x1c]
0000000140654d7f  488d7310             lea      rsi, [rbx + 0x10]
0000000140654d83  4d8db5300e0000       lea      r14, [r13 + 0xe30]
0000000140654d8a  eb03                 jmp      0x140654d8f
0000000140654d8c  4c8bd7               mov      r10, rdi
0000000140654d8f  448b07               mov      r8d, dword ptr [rdi]
0000000140654d92  4c8d4b08             lea      r9, [rbx + 8]
0000000140654d96  0fb60e               movzx    ecx, byte ptr [rsi]
0000000140654d99  b801000000           mov      eax, 1
0000000140654d9e  488b13               mov      rdx, qword ptr [rbx]
0000000140654da1  498bfa               mov      rdi, r10
0000000140654da4  48d3e0               shl      rax, cl
0000000140654da7  49c1e803             shr      r8, 3
0000000140654dab  48ffc8               dec      rax
0000000140654dae  488bc8               mov      rcx, rax
0000000140654db1  492301               and      rax, qword ptr [r9]
0000000140654db4  48f7d1               not      rcx
0000000140654db7  49230c10             and      rcx, qword ptr [r8 + rdx]
0000000140654dbb  480bc8               or       rcx, rax
0000000140654dbe  49890c10             mov      qword ptr [r8 + rdx], rcx
0000000140654dc2  0fb606               movzx    eax, byte ptr [rsi]
0000000140654dc5  0107                 add      dword ptr [rdi], eax
0000000140654dc7  8b07                 mov      eax, dword ptr [rdi]
0000000140654dc9  83c03f               add      eax, 0x3f
0000000140654dcc  40882e               mov      byte ptr [rsi], bpl
0000000140654dcf  41892f               mov      dword ptr [r15], ebp
0000000140654dd2  a9c0ffffff           test     eax, 0xffffffc0
0000000140654dd7  7606                 jbe      0x140654ddf
0000000140654dd9  488b03               mov      rax, qword ptr [rbx]
0000000140654ddc  488b28               mov      rbp, qword ptr [rax]
0000000140654ddf  48896b08             mov      qword ptr [rbx + 8], rbp
0000000140654de3  418b06               mov      eax, dword ptr [r14]
0000000140654de6  488b4c2470           mov      rcx, qword ptr [rsp + 0x70]
0000000140654deb  488b5c2478           mov      rbx, qword ptr [rsp + 0x78]
0000000140654df0  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140654df5  894150               mov      dword ptr [rcx + 0x50], eax
0000000140654df8  8b842488000000       mov      eax, dword ptr [rsp + 0x88]
0000000140654dff  3b07                 cmp      eax, dword ptr [rdi]
0000000140654e01  0f93c0               setae    al
0000000140654e04  4883c430             add      rsp, 0x30
0000000140654e08  415f                 pop      r15
0000000140654e0a  415e                 pop      r14
0000000140654e0c  415d                 pop      r13
0000000140654e0e  415c                 pop      r12
0000000140654e10  5f                   pop      rdi
0000000140654e11  5e                   pop      rsi
0000000140654e12  5d                   pop      rbp
0000000140654e13  c3                   ret      
