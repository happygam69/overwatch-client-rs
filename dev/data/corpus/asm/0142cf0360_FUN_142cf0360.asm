; 0x142cf0360..0x142cf07ce linear .pdata disassembly
0000000142cf0360  4889542410           mov      qword ptr [rsp + 0x10], rdx
0000000142cf0365  53                   push     rbx
0000000142cf0366  55                   push     rbp
0000000142cf0367  56                   push     rsi
0000000142cf0368  57                   push     rdi
0000000142cf0369  4154                 push     r12
0000000142cf036b  4155                 push     r13
0000000142cf036d  4156                 push     r14
0000000142cf036f  4157                 push     r15
0000000142cf0371  4883ec58             sub      rsp, 0x58
0000000142cf0375  8b4130               mov      eax, dword ptr [rcx + 0x30]
0000000142cf0378  488bd9               mov      rbx, rcx
0000000142cf037b  488b7a08             mov      rdi, qword ptr [rdx + 8]
0000000142cf037f  4c8b2a               mov      r13, qword ptr [rdx]
0000000142cf0382  4c89ac24b8000000     mov      qword ptr [rsp + 0xb8], r13
0000000142cf038a  8d0c40               lea      ecx, [rax + rax*2]
0000000142cf038d  c1e104               shl      ecx, 4
0000000142cf0390  4885ff               test     rdi, rdi
0000000142cf0393  0f85bb000000         jne      0x142cf0454
0000000142cf0399  488d3d60a62800       lea      rdi, [rip + 0x28a660]
0000000142cf03a0  4533c9               xor      r9d, r9d
0000000142cf03a3  4c8bc7               mov      r8, rdi
0000000142cf03a6  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf03ab  ba10000000           mov      edx, 0x10
0000000142cf03b0  e82bdbfbff           call     0x142cadee0
0000000142cf03b5  488903               mov      qword ptr [rbx], rax
0000000142cf03b8  4533c9               xor      r9d, r9d
0000000142cf03bb  8b4340               mov      eax, dword ptr [rbx + 0x40]
0000000142cf03be  4c8bc7               mov      r8, rdi
0000000142cf03c1  ba10000000           mov      edx, 0x10
0000000142cf03c6  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf03cb  8d0c40               lea      ecx, [rax + rax*2]
0000000142cf03ce  c1e105               shl      ecx, 5
0000000142cf03d1  e80adbfbff           call     0x142cadee0
0000000142cf03d6  8b4b48               mov      ecx, dword ptr [rbx + 0x48]
0000000142cf03d9  4533c9               xor      r9d, r9d
0000000142cf03dc  c1e103               shl      ecx, 3
0000000142cf03df  4c8bc7               mov      r8, rdi
0000000142cf03e2  ba10000000           mov      edx, 0x10
0000000142cf03e7  48894308             mov      qword ptr [rbx + 8], rax
0000000142cf03eb  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf03f0  e8ebdafbff           call     0x142cadee0
0000000142cf03f5  8b4b30               mov      ecx, dword ptr [rbx + 0x30]
0000000142cf03f8  4533c9               xor      r9d, r9d
0000000142cf03fb  c1e103               shl      ecx, 3
0000000142cf03fe  4c8bc7               mov      r8, rdi
0000000142cf0401  ba10000000           mov      edx, 0x10
0000000142cf0406  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cf040a  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf040f  e8ccdafbff           call     0x142cadee0
0000000142cf0414  8b4b44               mov      ecx, dword ptr [rbx + 0x44]
0000000142cf0417  4533c9               xor      r9d, r9d
0000000142cf041a  c1e104               shl      ecx, 4
0000000142cf041d  4c8bc7               mov      r8, rdi
0000000142cf0420  ba10000000           mov      edx, 0x10
0000000142cf0425  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cf0429  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf042e  e8addafbff           call     0x142cadee0
0000000142cf0433  8b4b48               mov      ecx, dword ptr [rbx + 0x48]
0000000142cf0436  4533c9               xor      r9d, r9d
0000000142cf0439  c1e103               shl      ecx, 3
0000000142cf043c  4c8bc7               mov      r8, rdi
0000000142cf043f  ba10000000           mov      edx, 0x10
0000000142cf0444  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142cf0448  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf044d  e88edafbff           call     0x142cadee0
0000000142cf0452  eb66                 jmp      0x142cf04ba
0000000142cf0454  8bd1                 mov      edx, ecx
0000000142cf0456  488bcf               mov      rcx, rdi
0000000142cf0459  e882dcffff           call     0x142cee0e0
0000000142cf045e  488903               mov      qword ptr [rbx], rax
0000000142cf0461  488bcf               mov      rcx, rdi
0000000142cf0464  8b4340               mov      eax, dword ptr [rbx + 0x40]
0000000142cf0467  8d1440               lea      edx, [rax + rax*2]
0000000142cf046a  c1e205               shl      edx, 5
0000000142cf046d  e86edcffff           call     0x142cee0e0
0000000142cf0472  8b5348               mov      edx, dword ptr [rbx + 0x48]
0000000142cf0475  488bcf               mov      rcx, rdi
0000000142cf0478  c1e203               shl      edx, 3
0000000142cf047b  48894308             mov      qword ptr [rbx + 8], rax
0000000142cf047f  e85cdcffff           call     0x142cee0e0
0000000142cf0484  8b5330               mov      edx, dword ptr [rbx + 0x30]
0000000142cf0487  488bcf               mov      rcx, rdi
0000000142cf048a  c1e203               shl      edx, 3
0000000142cf048d  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cf0491  e84adcffff           call     0x142cee0e0
0000000142cf0496  8b5344               mov      edx, dword ptr [rbx + 0x44]
0000000142cf0499  488bcf               mov      rcx, rdi
0000000142cf049c  c1e204               shl      edx, 4
0000000142cf049f  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cf04a3  e838dcffff           call     0x142cee0e0
0000000142cf04a8  8b5348               mov      edx, dword ptr [rbx + 0x48]
0000000142cf04ab  488bcf               mov      rcx, rdi
0000000142cf04ae  c1e203               shl      edx, 3
0000000142cf04b1  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142cf04b5  e826dcffff           call     0x142cee0e0
0000000142cf04ba  48894328             mov      qword ptr [rbx + 0x28], rax
0000000142cf04be  0f57d2               xorps    xmm2, xmm2
0000000142cf04c1  418b6d18             mov      ebp, dword ptr [r13 + 0x18]
0000000142cf04c5  33c0                 xor      eax, eax
0000000142cf04c7  8bd0                 mov      edx, eax
0000000142cf04c9  898424a0000000       mov      dword ptr [rsp + 0xa0], eax
0000000142cf04d0  8bf0                 mov      esi, eax
0000000142cf04d2  488d3c76             lea      rdi, [rsi + rsi*2]
0000000142cf04d6  899424b0000000       mov      dword ptr [rsp + 0xb0], edx
0000000142cf04dd  4c8bfe               mov      r15, rsi
0000000142cf04e0  48c1e704             shl      rdi, 4
0000000142cf04e4  49c1e704             shl      r15, 4
0000000142cf04e8  488d0c76             lea      rcx, [rsi + rsi*2]
0000000142cf04ec  48c1e105             shl      rcx, 5
0000000142cf04f0  4c8d34f500000000     lea      r14, [rsi*8]
0000000142cf04f8  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142cf04fd  4c8be1               mov      r12, rcx
0000000142cf0500  8bc5                 mov      eax, ebp
0000000142cf0502  4d8b4d08             mov      r9, qword ptr [r13 + 8]
0000000142cf0506  4898                 cdqe     
0000000142cf0508  4c63c2               movsxd   r8, edx
0000000142cf050b  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142cf0510  4c8d1480             lea      r10, [rax + rax*4]
0000000142cf0514  4b6304d1             movsxd   rax, dword ptr [r9 + r10*8]
0000000142cf0518  4b634cd108           movsxd   rcx, dword ptr [r9 + r10*8 + 8]
0000000142cf051d  48c1e105             shl      rcx, 5
0000000142cf0521  4c8d1c80             lea      r11, [rax + rax*4]
0000000142cf0525  498b4500             mov      rax, qword ptr [r13]
0000000142cf0529  4f8d2c40             lea      r13, [r8 + r8*2]
0000000142cf052d  49c1e504             shl      r13, 4
0000000142cf0531  0f100c01             movups   xmm1, xmmword ptr [rcx + rax]
0000000142cf0535  f20f10440110         movsd    xmm0, qword ptr [rcx + rax + 0x10]
0000000142cf053b  4b8d0c40             lea      rcx, [r8 + r8*2]
0000000142cf053f  488b03               mov      rax, qword ptr [rbx]
0000000142cf0542  48c1e105             shl      rcx, 5
0000000142cf0546  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000142cf054b  0f110c07             movups   xmmword ptr [rdi + rax], xmm1
0000000142cf054f  f20f11440710         movsd    qword ptr [rdi + rax + 0x10], xmm0
0000000142cf0555  48034b08             add      rcx, qword ptr [rbx + 8]
0000000142cf0559  488b03               mov      rax, qword ptr [rbx]
0000000142cf055c  48894c0720           mov      qword ptr [rdi + rax + 0x20], rcx
0000000142cf0561  33c9                 xor      ecx, ecx
0000000142cf0563  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0567  49890c04             mov      qword ptr [r12 + rax], rcx
0000000142cf056b  49894c0408           mov      qword ptr [r12 + rax + 8], rcx
0000000142cf0570  49894c0410           mov      qword ptr [r12 + rax + 0x10], rcx
0000000142cf0575  41894c0418           mov      dword ptr [r12 + rax + 0x18], ecx
0000000142cf057a  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf057e  488b0b               mov      rcx, qword ptr [rbx]
0000000142cf0581  4903cd               add      rcx, r13
0000000142cf0584  49894c0438           mov      qword ptr [r12 + rax + 0x38], rcx
0000000142cf0589  8d4aff               lea      ecx, [rdx - 1]
0000000142cf058c  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0590  49c744042000000000   mov      qword ptr [r12 + rax + 0x20], 0
0000000142cf0599  33c0                 xor      eax, eax
0000000142cf059b  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000142cf059f  85c9                 test     ecx, ecx
0000000142cf05a1  0f4fc1               cmovg    eax, ecx
0000000142cf05a4  4898                 cdqe     
0000000142cf05a6  488d0c40             lea      rcx, [rax + rax*2]
0000000142cf05aa  8b8424a0000000       mov      eax, dword ptr [rsp + 0xa0]
0000000142cf05b1  48c1e105             shl      rcx, 5
0000000142cf05b5  ffc0                 inc      eax
0000000142cf05b7  4803ca               add      rcx, rdx
0000000142cf05ba  898424a0000000       mov      dword ptr [rsp + 0xa0], eax
0000000142cf05c1  4a894c2228           mov      qword ptr [rdx + r12 + 0x28], rcx
0000000142cf05c6  8b4b34               mov      ecx, dword ptr [rbx + 0x34]
0000000142cf05c9  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000142cf05cd  ffc9                 dec      ecx
0000000142cf05cf  3bc8                 cmp      ecx, eax
0000000142cf05d1  0f4cc1               cmovl    eax, ecx
0000000142cf05d4  49c1e004             shl      r8, 4
0000000142cf05d8  4898                 cdqe     
0000000142cf05da  488d0c40             lea      rcx, [rax + rax*2]
0000000142cf05de  48c1e105             shl      rcx, 5
0000000142cf05e2  4803ca               add      rcx, rdx
0000000142cf05e5  4a894c2230           mov      qword ptr [rdx + r12 + 0x30], rcx
0000000142cf05ea  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf05ee  49c744044000000000   mov      qword ptr [r12 + rax + 0x40], 0
0000000142cf05f7  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf05fb  4c034320             add      r8, qword ptr [rbx + 0x20]
0000000142cf05ff  4d89440448           mov      qword ptr [r12 + rax + 0x48], r8
0000000142cf0604  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
0000000142cf0608  4b8b44d114           mov      rax, qword ptr [r9 + r10*8 + 0x14]
0000000142cf060d  4989040f             mov      qword ptr [r15 + rcx], rax
0000000142cf0611  4b8b44d11c           mov      rax, qword ptr [r9 + r10*8 + 0x1c]
0000000142cf0616  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
0000000142cf061a  4a89443908           mov      qword ptr [rcx + r15 + 8], rax
0000000142cf061f  43807cd92500         cmp      byte ptr [r9 + r11*8 + 0x25], 0
0000000142cf0625  430fb644d125         movzx    eax, byte ptr [r9 + r10*8 + 0x25]
0000000142cf062b  7560                 jne      0x142cf068d
0000000142cf062d  84c0                 test     al, al
0000000142cf062f  0f84b4000000         je       0x142cf06e9
0000000142cf0635  438b44d120           mov      eax, dword ptr [r9 + r10*8 + 0x20]
0000000142cf063a  0f57c0               xorps    xmm0, xmm0
0000000142cf063d  432b44d118           sub      eax, dword ptr [r9 + r10*8 + 0x18]
0000000142cf0642  4863d0               movsxd   rdx, eax
0000000142cf0645  438b44d914           mov      eax, dword ptr [r9 + r11*8 + 0x14]
0000000142cf064a  432b44d91c           sub      eax, dword ptr [r9 + r11*8 + 0x1c]
0000000142cf064f  4898                 cdqe     
0000000142cf0651  480fafd0             imul     rdx, rax
0000000142cf0655  438b44d918           mov      eax, dword ptr [r9 + r11*8 + 0x18]
0000000142cf065a  432b44d920           sub      eax, dword ptr [r9 + r11*8 + 0x20]
0000000142cf065f  4863c8               movsxd   rcx, eax
0000000142cf0662  438b44d11c           mov      eax, dword ptr [r9 + r10*8 + 0x1c]
0000000142cf0667  432b44d114           sub      eax, dword ptr [r9 + r10*8 + 0x14]
0000000142cf066c  4898                 cdqe     
0000000142cf066e  480fafc8             imul     rcx, rax
0000000142cf0672  b800000000           mov      eax, 0
0000000142cf0677  482bd1               sub      rdx, rcx
0000000142cf067a  b904000000           mov      ecx, 4
0000000142cf067f  f2480f2ac2           cvtsi2sd xmm0, rdx
0000000142cf0684  660f2fc2             comisd   xmm0, xmm2
0000000142cf0688  0f47c8               cmova    ecx, eax
0000000142cf068b  eb63                 jmp      0x142cf06f0
0000000142cf068d  84c0                 test     al, al
0000000142cf068f  7558                 jne      0x142cf06e9
0000000142cf0691  438b44d118           mov      eax, dword ptr [r9 + r10*8 + 0x18]
0000000142cf0696  0f57c0               xorps    xmm0, xmm0
0000000142cf0699  432b44d120           sub      eax, dword ptr [r9 + r10*8 + 0x20]
0000000142cf069e  4863d0               movsxd   rdx, eax
0000000142cf06a1  438b44d91c           mov      eax, dword ptr [r9 + r11*8 + 0x1c]
0000000142cf06a6  432b44d914           sub      eax, dword ptr [r9 + r11*8 + 0x14]
0000000142cf06ab  4898                 cdqe     
0000000142cf06ad  480fafd0             imul     rdx, rax
0000000142cf06b1  438b44d920           mov      eax, dword ptr [r9 + r11*8 + 0x20]
0000000142cf06b6  432b44d918           sub      eax, dword ptr [r9 + r11*8 + 0x18]
0000000142cf06bb  4863c8               movsxd   rcx, eax
0000000142cf06be  438b44d114           mov      eax, dword ptr [r9 + r10*8 + 0x14]
0000000142cf06c3  432b44d11c           sub      eax, dword ptr [r9 + r10*8 + 0x1c]
0000000142cf06c8  4898                 cdqe     
0000000142cf06ca  480fafc8             imul     rcx, rax
0000000142cf06ce  b801000000           mov      eax, 1
0000000142cf06d3  482bd1               sub      rdx, rcx
0000000142cf06d6  b905000000           mov      ecx, 5
0000000142cf06db  f2480f2ac2           cvtsi2sd xmm0, rdx
0000000142cf06e0  660f2fc2             comisd   xmm0, xmm2
0000000142cf06e4  0f47c8               cmova    ecx, eax
0000000142cf06e7  eb07                 jmp      0x142cf06f0
0000000142cf06e9  f6d8                 neg      al
0000000142cf06eb  1bc9                 sbb      ecx, ecx
0000000142cf06ed  83c103               add      ecx, 3
0000000142cf06f0  488b03               mov      rax, qword ptr [rbx]
0000000142cf06f3  48ffc6               inc      rsi
0000000142cf06f6  8b9424a0000000       mov      edx, dword ptr [rsp + 0xa0]
0000000142cf06fd  4983c460             add      r12, 0x60
0000000142cf0701  4983c710             add      r15, 0x10
0000000142cf0705  894c0728             mov      dword ptr [rdi + rax + 0x28], ecx
0000000142cf0709  4883c730             add      rdi, 0x30
0000000142cf070d  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142cf0711  488b0b               mov      rcx, qword ptr [rbx]
0000000142cf0714  4903cd               add      rcx, r13
0000000142cf0717  4c8bac24b8000000     mov      r13, qword ptr [rsp + 0xb8]
0000000142cf071f  49890c06             mov      qword ptr [r14 + rax], rcx
0000000142cf0723  4983c608             add      r14, 8
0000000142cf0727  438b44d104           mov      eax, dword ptr [r9 + r10*8 + 4]
0000000142cf072c  3bc5                 cmp      eax, ebp
0000000142cf072e  0f85cefdffff         jne      0x142cf0502
0000000142cf0734  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142cf0738  488b542438           mov      rdx, qword ptr [rsp + 0x38]
0000000142cf073d  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cf0742  4803c1               add      rax, rcx
0000000142cf0745  4889441128           mov      qword ptr [rcx + rdx + 0x28], rax
0000000142cf074a  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000142cf074e  48638424b0000000     movsxd   rax, dword ptr [rsp + 0xb0]
0000000142cf0756  488d0c40             lea      rcx, [rax + rax*2]
0000000142cf075a  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cf075f  48c1e105             shl      rcx, 5
0000000142cf0763  4803ca               add      rcx, rdx
0000000142cf0766  488d0440             lea      rax, [rax + rax*2]
0000000142cf076a  48c1e005             shl      rax, 5
0000000142cf076e  48894c1030           mov      qword ptr [rax + rdx + 0x30], rcx
0000000142cf0773  8b9424a0000000       mov      edx, dword ptr [rsp + 0xa0]
0000000142cf077a  4863c5               movsxd   rax, ebp
0000000142cf077d  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf0781  498b4508             mov      rax, qword ptr [r13 + 8]
0000000142cf0785  8b6cc810             mov      ebp, dword ptr [rax + rcx*8 + 0x10]
0000000142cf0789  83fdff               cmp      ebp, -1
0000000142cf078c  0f8540fdffff         jne      0x142cf04d2
0000000142cf0792  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000142cf0796  4c8d0de3e6ffff       lea      r9, [rip - 0x191d]
0000000142cf079d  4c634330             movsxd   r8, dword ptr [rbx + 0x30]
0000000142cf07a1  4a8d14c1             lea      rdx, [rcx + r8*8]
0000000142cf07a5  e896e3ffff           call     0x142ceeb40
0000000142cf07aa  33c0                 xor      eax, eax
0000000142cf07ac  89434c               mov      dword ptr [rbx + 0x4c], eax
0000000142cf07af  488b8424a8000000     mov      rax, qword ptr [rsp + 0xa8]
0000000142cf07b7  8b4010               mov      eax, dword ptr [rax + 0x10]
0000000142cf07ba  894358               mov      dword ptr [rbx + 0x58], eax
0000000142cf07bd  4883c458             add      rsp, 0x58
0000000142cf07c1  415f                 pop      r15
0000000142cf07c3  415e                 pop      r14
0000000142cf07c5  415d                 pop      r13
0000000142cf07c7  415c                 pop      r12
0000000142cf07c9  5f                   pop      rdi
0000000142cf07ca  5e                   pop      rsi
0000000142cf07cb  5d                   pop      rbp
0000000142cf07cc  5b                   pop      rbx
0000000142cf07cd  c3                   ret      
