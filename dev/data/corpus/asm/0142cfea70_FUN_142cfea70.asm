; 0x142cfea70..0x142cfebf1 linear .pdata disassembly
0000000142cfea70  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cfea75  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cfea7a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cfea7f  57                   push     rdi
0000000142cfea80  4883ec70             sub      rsp, 0x70
0000000142cfea84  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cfea88  488bfa               mov      rdi, rdx
0000000142cfea8b  0f280d2ee98e00       movaps   xmm1, xmmword ptr [rip + 0x8ee92e]
0000000142cfea92  488bd9               mov      rbx, rcx
0000000142cfea95  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142cfea9a  660f6f35fe2c2800     movdqa   xmm6, xmmword ptr [rip + 0x282cfe]
0000000142cfeaa2  488981b80c0000       mov      qword ptr [rcx + 0xcb8], rax
0000000142cfeaa9  0f57f1               xorps    xmm6, xmm1
0000000142cfeaac  448b5208             mov      r10d, dword ptr [rdx + 8]
0000000142cfeab0  4585d2               test     r10d, r10d
0000000142cfeab3  7e1b                 jle      0x142cfead0
0000000142cfeab5  488b02               mov      rax, qword ptr [rdx]
0000000142cfeab8  418bca               mov      ecx, r10d
0000000142cfeabb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cfeac0  0f5d08               minps    xmm1, xmmword ptr [rax]
0000000142cfeac3  0f5f30               maxps    xmm6, xmmword ptr [rax]
0000000142cfeac6  488d4010             lea      rax, [rax + 0x10]
0000000142cfeaca  4883e901             sub      rcx, 1
0000000142cfeace  75f0                 jne      0x142cfeac0
0000000142cfead0  0f58f1               addps    xmm6, xmm1
0000000142cfead3  41c1e204             shl      r10d, 4
0000000142cfead7  4c8d0522bf2700       lea      r8, [rip + 0x27bf22]
0000000142cfeade  4533c9               xor      r9d, r9d
0000000142cfeae1  ba10000000           mov      edx, 0x10
0000000142cfeae6  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cfeaeb  418bca               mov      ecx, r10d
0000000142cfeaee  0f5935bbe88e00       mulps    xmm6, xmmword ptr [rip + 0x8ee8bb]
0000000142cfeaf5  e8e6f3faff           call     0x142cadee0
0000000142cfeafa  33f6                 xor      esi, esi
0000000142cfeafc  488be8               mov      rbp, rax
0000000142cfeaff  448bc6               mov      r8d, esi
0000000142cfeb02  397708               cmp      dword ptr [rdi + 8], esi
0000000142cfeb05  7e24                 jle      0x142cfeb2b
0000000142cfeb07  8bd6                 mov      edx, esi
0000000142cfeb09  0f1f8000000000       nop      dword ptr [rax]
0000000142cfeb10  488b0f               mov      rcx, qword ptr [rdi]
0000000142cfeb13  41ffc0               inc      r8d
0000000142cfeb16  0f10040a             movups   xmm0, xmmword ptr [rdx + rcx]
0000000142cfeb1a  0f5cc6               subps    xmm0, xmm6
0000000142cfeb1d  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142cfeb21  4883c210             add      rdx, 0x10
0000000142cfeb25  443b4708             cmp      r8d, dword ptr [rdi + 8]
0000000142cfeb29  7ce5                 jl       0x142cfeb10
0000000142cfeb2b  488d542430           lea      rdx, [rsp + 0x30]
0000000142cfeb30  488bcb               mov      rcx, rbx
0000000142cfeb33  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cfeb36  0f104f10             movups   xmm1, xmmword ptr [rdi + 0x10]
0000000142cfeb3a  0f11442430           movups   xmmword ptr [rsp + 0x30], xmm0
0000000142cfeb3f  48896c2430           mov      qword ptr [rsp + 0x30], rbp
0000000142cfeb44  0f104720             movups   xmm0, xmmword ptr [rdi + 0x20]
0000000142cfeb48  0f114c2440           movups   xmmword ptr [rsp + 0x40], xmm1
0000000142cfeb4d  0f11442450           movups   xmmword ptr [rsp + 0x50], xmm0
0000000142cfeb52  40387710             cmp      byte ptr [rdi + 0x10], sil
0000000142cfeb56  7407                 je       0x142cfeb5f
0000000142cfeb58  e8c3030000           call     0x142cfef20
0000000142cfeb5d  eb05                 jmp      0x142cfeb64
0000000142cfeb5f  e89c000000           call     0x142cfec00
0000000142cfeb64  488bcd               mov      rcx, rbp
0000000142cfeb67  0fb6f8               movzx    edi, al
0000000142cfeb6a  e891f3faff           call     0x142cadf00
0000000142cfeb6f  4084ff               test     dil, dil
0000000142cfeb72  745e                 je       0x142cfebd2
0000000142cfeb74  397310               cmp      dword ptr [rbx + 0x10], esi
0000000142cfeb77  7e23                 jle      0x142cfeb9c
0000000142cfeb79  488bce               mov      rcx, rsi
0000000142cfeb7c  0f1f4000             nop      dword ptr [rax]
0000000142cfeb80  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cfeb84  0f28c6               movaps   xmm0, xmm6
0000000142cfeb87  ffc6                 inc      esi
0000000142cfeb89  0f58440830           addps    xmm0, xmmword ptr [rax + rcx + 0x30]
0000000142cfeb8e  0f11440830           movups   xmmword ptr [rax + rcx + 0x30], xmm0
0000000142cfeb93  4883c150             add      rcx, 0x50
0000000142cfeb97  3b7310               cmp      esi, dword ptr [rbx + 0x10]
0000000142cfeb9a  7ce4                 jl       0x142cfeb80
0000000142cfeb9c  488b4b48             mov      rcx, qword ptr [rbx + 0x48]
0000000142cfeba0  4885c9               test     rcx, rcx
0000000142cfeba3  741f                 je       0x142cfebc4
0000000142cfeba5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cfebb0  0f28c6               movaps   xmm0, xmm6
0000000142cfebb3  0f584140             addps    xmm0, xmmword ptr [rcx + 0x40]
0000000142cfebb7  0f114140             movups   xmmword ptr [rcx + 0x40], xmm0
0000000142cfebbb  488b4920             mov      rcx, qword ptr [rcx + 0x20]
0000000142cfebbf  4885c9               test     rcx, rcx
0000000142cfebc2  75ec                 jne      0x142cfebb0
0000000142cfebc4  0f58b3800c0000       addps    xmm6, xmmword ptr [rbx + 0xc80]
0000000142cfebcb  0f11b3800c0000       movups   xmmword ptr [rbx + 0xc80], xmm6
0000000142cfebd2  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cfebd7  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000142cfebdc  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
0000000142cfebe0  400fb6c7             movzx    eax, dil
0000000142cfebe4  498b6b20             mov      rbp, qword ptr [r11 + 0x20]
0000000142cfebe8  498b7328             mov      rsi, qword ptr [r11 + 0x28]
0000000142cfebec  498be3               mov      rsp, r11
0000000142cfebef  5f                   pop      rdi
0000000142cfebf0  c3                   ret      
