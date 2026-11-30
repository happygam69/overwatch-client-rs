; 0x142caea70..0x142caed0a linear .pdata disassembly
0000000142caea70  4c8bdc               mov      r11, rsp
0000000142caea73  53                   push     rbx
0000000142caea74  4157                 push     r15
0000000142caea76  4881ecd8040000       sub      rsp, 0x4d8
0000000142caea7d  488b05bc74e100       mov      rax, qword ptr [rip + 0xe174bc]
0000000142caea84  4833c4               xor      rax, rsp
0000000142caea87  48898424a0040000     mov      qword ptr [rsp + 0x4a0], rax
0000000142caea8f  488b4120             mov      rax, qword ptr [rcx + 0x20]
0000000142caea93  488bda               mov      rbx, rdx
0000000142caea96  6644894c2430         mov      word ptr [rsp + 0x30], r9w
0000000142caea9c  4c8bf9               mov      r15, rcx
0000000142caea9f  4885c0               test     rax, rax
0000000142caeaa2  0f8447020000         je       0x142caecef
0000000142caeaa8  81794480000000       cmp      dword ptr [rcx + 0x44], 0x80
0000000142caeaaf  0f105110             movups   xmm2, xmmword ptr [rcx + 0x10]
0000000142caeab3  0f28da               movaps   xmm3, xmm2
0000000142caeab6  410f595010           mulps    xmm2, xmmword ptr [r8 + 0x10]
0000000142caeabb  410f5918             mulps    xmm3, xmmword ptr [r8]
0000000142caeabf  0f29942490000000     movaps   xmmword ptr [rsp + 0x90], xmm2
0000000142caeac7  0f299c2480000000     movaps   xmmword ptr [rsp + 0x80], xmm3
0000000142caeacf  0f8d1a020000         jge      0x142caecef
0000000142caead5  49896b20             mov      qword ptr [r11 + 0x20], rbp
0000000142caead9  498973e8             mov      qword ptr [r11 - 0x18], rsi
0000000142caeadd  49897be0             mov      qword ptr [r11 - 0x20], rdi
0000000142caeae1  4d8963d8             mov      qword ptr [r11 - 0x28], r12
0000000142caeae5  4d896bd0             mov      qword ptr [r11 - 0x30], r13
0000000142caeae9  41bd01000000         mov      r13d, 1
0000000142caeaef  458bd5               mov      r10d, r13d
0000000142caeaf2  4d8973c8             mov      qword ptr [r11 - 0x38], r14
0000000142caeaf6  498983b8fbffff       mov      qword ptr [r11 - 0x448], rax
0000000142caeafd  0f1f00               nop      dword ptr [rax]
0000000142caeb00  4a8b8cd498000000     mov      rcx, qword ptr [rsp + r10*8 + 0x98]
0000000142caeb08  498bd2               mov      rdx, r10
0000000142caeb0b  49ffca               dec      r10
0000000142caeb0e  458bc5               mov      r8d, r13d
0000000142caeb11  41ffcd               dec      r13d
0000000142caeb14  4c89542440           mov      qword ptr [rsp + 0x40], r10
0000000142caeb19  4c896c2438           mov      qword ptr [rsp + 0x38], r13
0000000142caeb1e  664485491c           test     word ptr [rcx + 0x1c], r9w
0000000142caeb23  0f848d010000         je       0x142caecb6
0000000142caeb29  0f10490c             movups   xmm1, xmmword ptr [rcx + 0xc]
0000000142caeb2d  0f28c2               movaps   xmm0, xmm2
0000000142caeb30  0f5c01               subps    xmm0, xmmword ptr [rcx]
0000000142caeb33  0f5ccb               subps    xmm1, xmm3
0000000142caeb36  0f56c8               orps     xmm1, xmm0
0000000142caeb39  0f50c1               movmskps eax, xmm1
0000000142caeb3c  a807                 test     al, 7
0000000142caeb3e  0f8572010000         jne      0x142caecb6
0000000142caeb44  0fb6411f             movzx    eax, byte ptr [rcx + 0x1f]
0000000142caeb48  48637118             movsxd   rsi, dword ptr [rcx + 0x18]
0000000142caeb4c  84c0                 test     al, al
0000000142caeb4e  752b                 jne      0x142caeb7b
0000000142caeb50  488bc6               mov      rax, rsi
0000000142caeb53  458d6801             lea      r13d, [r8 + 1]
0000000142caeb57  48c1e005             shl      rax, 5
0000000142caeb5b  4803c1               add      rax, rcx
0000000142caeb5e  4a8984d4a0000000     mov      qword ptr [rsp + r10*8 + 0xa0], rax
0000000142caeb66  488d4120             lea      rax, [rcx + 0x20]
0000000142caeb6a  488984d4a0000000     mov      qword ptr [rsp + rdx*8 + 0xa0], rax
0000000142caeb72  4c8d5201             lea      r10, [rdx + 1]
0000000142caeb76  e93b010000           jmp      0x142caecb6
0000000142caeb7b  33ed                 xor      ebp, ebp
0000000142caeb7d  4c8be0               mov      r12, rax
0000000142caeb80  84c0                 test     al, al
0000000142caeb82  0f842e010000         je       0x142caecb6
0000000142caeb88  488bfe               mov      rdi, rsi
0000000142caeb8b  4c8d2d6ebe2c00       lea      r13, [rip + 0x2cbe6e]
0000000142caeb92  48c1e705             shl      rdi, 5
0000000142caeb96  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142caeba0  498b5730             mov      rdx, qword ptr [r15 + 0x30]
0000000142caeba4  4803d7               add      rdx, rdi
0000000142caeba7  6644854a1c           test     word ptr [rdx + 0x1c], r9w
0000000142caebac  0f84d8000000         je       0x142caec8a
0000000142caebb2  498b4f28             mov      rcx, qword ptr [r15 + 0x28]
0000000142caebb6  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000142caebbb  48634208             movsxd   rax, dword ptr [rdx + 8]
0000000142caebbf  4c8d442460           lea      r8, [rsp + 0x60]
0000000142caebc4  4803c0               add      rax, rax
0000000142caebc7  0f1004c1             movups   xmm0, xmmword ptr [rcx + rax*8]
0000000142caebcb  48634204             movsxd   rax, dword ptr [rdx + 4]
0000000142caebcf  4803c0               add      rax, rax
0000000142caebd2  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142caebd7  0f1004c1             movups   xmm0, xmmword ptr [rcx + rax*8]
0000000142caebdb  486302               movsxd   rax, dword ptr [rdx]
0000000142caebde  488d542470           lea      rdx, [rsp + 0x70]
0000000142caebe3  4803c0               add      rax, rax
0000000142caebe6  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142caebeb  0f1004c1             movups   xmm0, xmmword ptr [rcx + rax*8]
0000000142caebef  488d8c2480000000     lea      rcx, [rsp + 0x80]
0000000142caebf7  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142caebfc  e89f6c0200           call     0x142cd58a0
0000000142caec01  84c0                 test     al, al
0000000142caec03  747f                 je       0x142caec84
0000000142caec05  8b8b08020000         mov      ecx, dword ptr [rbx + 0x208]
0000000142caec0b  398b0c020000         cmp      dword ptr [rbx + 0x20c], ecx
0000000142caec11  755a                 jne      0x142caec6d
0000000142caec13  8d0409               lea      eax, [rcx + rcx]
0000000142caec16  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142caec1b  8d0ccd00000000       lea      ecx, [rcx*8]
0000000142caec22  898308020000         mov      dword ptr [rbx + 0x208], eax
0000000142caec28  4533c9               xor      r9d, r9d
0000000142caec2b  4d8bc5               mov      r8, r13
0000000142caec2e  ba10000000           mov      edx, 0x10
0000000142caec33  e8a8f2ffff           call     0x142cadee0
0000000142caec38  4c63830c020000       movsxd   r8, dword ptr [rbx + 0x20c]
0000000142caec3f  488bc8               mov      rcx, rax
0000000142caec42  488b9300020000       mov      rdx, qword ptr [rbx + 0x200]
0000000142caec49  4c8bf0               mov      r14, rax
0000000142caec4c  49c1e002             shl      r8, 2
0000000142caec50  e85bf62400           call     0x142efe2b0
0000000142caec55  488b8b00020000       mov      rcx, qword ptr [rbx + 0x200]
0000000142caec5c  483bcb               cmp      rcx, rbx
0000000142caec5f  7405                 je       0x142caec66
0000000142caec61  e89af2ffff           call     0x142cadf00
0000000142caec66  4c89b300020000       mov      qword ptr [rbx + 0x200], r14
0000000142caec6d  48638b0c020000       movsxd   rcx, dword ptr [rbx + 0x20c]
0000000142caec74  488b8300020000       mov      rax, qword ptr [rbx + 0x200]
0000000142caec7b  893488               mov      dword ptr [rax + rcx*4], esi
0000000142caec7e  ff830c020000         inc      dword ptr [rbx + 0x20c]
0000000142caec84  440fb74c2430         movzx    r9d, word ptr [rsp + 0x30]
0000000142caec8a  ffc6                 inc      esi
0000000142caec8c  48ffc5               inc      rbp
0000000142caec8f  4883c720             add      rdi, 0x20
0000000142caec93  493bec               cmp      rbp, r12
0000000142caec96  0f8c04ffffff         jl       0x142caeba0
0000000142caec9c  0f28942490000000     movaps   xmm2, xmmword ptr [rsp + 0x90]
0000000142caeca4  0f289c2480000000     movaps   xmm3, xmmword ptr [rsp + 0x80]
0000000142caecac  4c8b6c2438           mov      r13, qword ptr [rsp + 0x38]
0000000142caecb1  4c8b542440           mov      r10, qword ptr [rsp + 0x40]
0000000142caecb6  4585ed               test     r13d, r13d
0000000142caecb9  0f8541feffff         jne      0x142caeb00
0000000142caecbf  4c8bb424b0040000     mov      r14, qword ptr [rsp + 0x4b0]
0000000142caecc7  4c8bac24b8040000     mov      r13, qword ptr [rsp + 0x4b8]
0000000142caeccf  4c8ba424c0040000     mov      r12, qword ptr [rsp + 0x4c0]
0000000142caecd7  488bbc24c8040000     mov      rdi, qword ptr [rsp + 0x4c8]
0000000142caecdf  488bb424d0040000     mov      rsi, qword ptr [rsp + 0x4d0]
0000000142caece7  488bac2408050000     mov      rbp, qword ptr [rsp + 0x508]
0000000142caecef  488b8c24a0040000     mov      rcx, qword ptr [rsp + 0x4a0]
0000000142caecf7  4833cc               xor      rcx, rsp
0000000142caecfa  e84150a1ff           call     0x1426c3d40
0000000142caecff  4881c4d8040000       add      rsp, 0x4d8
0000000142caed06  415f                 pop      r15
0000000142caed08  5b                   pop      rbx
0000000142caed09  c3                   ret      
