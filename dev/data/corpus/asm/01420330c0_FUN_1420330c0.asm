; 0x1420330c0..0x142033305 linear .pdata disassembly
00000001420330c0  4889542410           mov      qword ptr [rsp + 0x10], rdx
00000001420330c5  53                   push     rbx
00000001420330c6  55                   push     rbp
00000001420330c7  56                   push     rsi
00000001420330c8  57                   push     rdi
00000001420330c9  4156                 push     r14
00000001420330cb  4883ec30             sub      rsp, 0x30
00000001420330cf  4c8bf1               mov      r14, rcx
00000001420330d2  488bf2               mov      rsi, rdx
00000001420330d5  4881c190000000       add      rcx, 0x90
00000001420330dc  e84f12afff           call     0x141b24330
00000001420330e1  488b7e08             mov      rdi, qword ptr [rsi + 8]
00000001420330e5  4c8d4c2460           lea      r9, [rsp + 0x60]
00000001420330ea  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
00000001420330f4  4c8d442470           lea      r8, [rsp + 0x70]
00000001420330f9  4803f8               add      rdi, rax
00000001420330fc  488d542428           lea      rdx, [rsp + 0x28]
0000000142033101  48c1cf22             ror      rdi, 0x22
0000000142033105  488d4c2420           lea      rcx, [rsp + 0x20]
000000014203310a  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142033114  4833f8               xor      rdi, rax
0000000142033117  48c1cf2b             ror      rdi, 0x2b
000000014203311b  e87058feff           call     0x142018990
0000000142033120  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000142033125  8b4c2470             mov      ecx, dword ptr [rsp + 0x70]
0000000142033129  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000142033131  488bea               mov      rbp, rdx
0000000142033134  4823542428           and      rdx, qword ptr [rsp + 0x28]
0000000142033139  48236c2420           and      rbp, qword ptr [rsp + 0x20]
000000014203313e  488bc2               mov      rax, rdx
0000000142033141  48d1e8               shr      rax, 1
0000000142033144  48d3ed               shr      rbp, cl
0000000142033147  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142033151  4823c1               and      rax, rcx
0000000142033154  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014203315e  482bd0               sub      rdx, rax
0000000142033161  488bc2               mov      rax, rdx
0000000142033164  4823d1               and      rdx, rcx
0000000142033167  48c1e802             shr      rax, 2
000000014203316b  4823c1               and      rax, rcx
000000014203316e  4803c2               add      rax, rdx
0000000142033171  488bc8               mov      rcx, rax
0000000142033174  48c1e904             shr      rcx, 4
0000000142033178  4803c8               add      rcx, rax
000000014203317b  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142033185  4823c8               and      rcx, rax
0000000142033188  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142033192  480fafc8             imul     rcx, rax
0000000142033196  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014203319f  48c1e938             shr      rcx, 0x38
00000001420331a3  4803c8               add      rcx, rax
00000001420331a6  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
00000001420331ad  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001420331b1  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
00000001420331bb  48c1ca38             ror      rdx, 0x38
00000001420331bf  488d4c2478           lea      rcx, [rsp + 0x78]
00000001420331c4  4803d0               add      rdx, rax
00000001420331c7  488b05ca63b401       mov      rax, qword ptr [rip + 0x1b463ca]
00000001420331ce  48339098010000       xor      rdx, qword ptr [rax + 0x198]
00000001420331d5  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
00000001420331df  4833d0               xor      rdx, rax
00000001420331e2  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
00000001420331ec  482bd0               sub      rdx, rax
00000001420331ef  0fb605fd4e8101       movzx    eax, byte ptr [rip + 0x1814efd]
00000001420331f6  4833d0               xor      rdx, rax
00000001420331f9  4889542478           mov      qword ptr [rsp + 0x78], rdx
00000001420331fe  e83d0251fe           call     0x140543440
0000000142033203  7839                 js       0x14203323e
0000000142033205  8ac0                 mov      al, al
0000000142033207  c0f400               sal      ah, 0
000000014203320a  7928                 jns      0x142033234
000000014203320c  0f8485580000         je       0x142038a97
0000000142033212  51                   push     rcx
0000000142033213  80ee99               sub      dh, 0x99
0000000142033216  80c0a1               add      al, 0xa1
0000000142033219  c6c34b               mov      bl, 0x4b
000000014203321c  f6d9                 neg      cl
000000014203321e  81c19d51956c         add      ecx, 0x6c95519d
0000000142033224  c7c208729108         mov      edx, 0x8917208
000000014203322a  81c7dc0471b5         add      edi, 0xb57104dc
0000000142033230  c7c684457908         mov      esi, 0x8794584
0000000142033236  e849a60100           call     0x14204d884
000000014203323b  13bc29488b4424       adc      edi, dword ptr [rcx + rbp + 0x24448b48]
0000000142033242  78f7                 js       0x14203323b
0000000142033244  dd488b               fisttp   qword ptr [rax - 0x75]
0000000142033247  c848c1e8             enter    -0x3eb8, -0x18
000000014203324b  1548c1e12b           adc      eax, 0x2be1c148
0000000142033250  480bc8               or       rcx, rax
0000000142033253  4863c5               movsxd   rax, ebp
0000000142033256  4823c8               and      rcx, rax
0000000142033259  7452                 je       0x1420332ad
000000014203325b  8b8120040000         mov      eax, dword ptr [rcx + 0x420]
0000000142033261  480fbae012           bt       rax, 0x12
0000000142033266  7345                 jae      0x1420332ad
0000000142033268  496386b0000000       movsxd   rax, dword ptr [r14 + 0xb0]
000000014203326f  33ff                 xor      edi, edi
0000000142033271  8bd7                 mov      edx, edi
0000000142033273  85c0                 test     eax, eax
0000000142033275  7e2d                 jle      0x1420332a4
0000000142033277  4c8bc0               mov      r8, rax
000000014203327a  8bcf                 mov      ecx, edi
000000014203327c  498b86a8000000       mov      rax, qword ptr [r14 + 0xa8]
0000000142033283  483930               cmp      qword ptr [rax], rsi
0000000142033286  7417                 je       0x14203329f
0000000142033288  ffc2                 inc      edx
000000014203328a  48ffc1               inc      rcx
000000014203328d  4883c008             add      rax, 8
0000000142033291  493bc8               cmp      rcx, r8
0000000142033294  7ced                 jl       0x142033283
0000000142033296  498d8ea8000000       lea      rcx, [r14 + 0xa8]
000000014203329d  eb4a                 jmp      0x1420332e9
000000014203329f  83faff               cmp      edx, -1
00000001420332a2  754f                 jne      0x1420332f3
00000001420332a4  498d8ea8000000       lea      rcx, [r14 + 0xa8]
00000001420332ab  eb3c                 jmp      0x1420332e9
00000001420332ad  496386a0000000       movsxd   rax, dword ptr [r14 + 0xa0]
00000001420332b4  33ff                 xor      edi, edi
00000001420332b6  8bd7                 mov      edx, edi
00000001420332b8  85c0                 test     eax, eax
00000001420332ba  7e26                 jle      0x1420332e2
00000001420332bc  4c8bc0               mov      r8, rax
00000001420332bf  8bcf                 mov      ecx, edi
00000001420332c1  498b8698000000       mov      rax, qword ptr [r14 + 0x98]
00000001420332c8  483930               cmp      qword ptr [rax], rsi
00000001420332cb  7410                 je       0x1420332dd
00000001420332cd  ffc2                 inc      edx
00000001420332cf  48ffc1               inc      rcx
00000001420332d2  4883c008             add      rax, 8
00000001420332d6  493bc8               cmp      rcx, r8
00000001420332d9  7ced                 jl       0x1420332c8
00000001420332db  eb05                 jmp      0x1420332e2
00000001420332dd  83faff               cmp      edx, -1
00000001420332e0  7511                 jne      0x1420332f3
00000001420332e2  498d8e98000000       lea      rcx, [r14 + 0x98]
00000001420332e9  488d542468           lea      rdx, [rsp + 0x68]
00000001420332ee  e8bd2a53fe           call     0x140565db0
00000001420332f3  4187be90000000       xchg     dword ptr [r14 + 0x90], edi
00000001420332fa  4883c430             add      rsp, 0x30
00000001420332fe  415e                 pop      r14
0000000142033300  5f                   pop      rdi
0000000142033301  5e                   pop      rsi
0000000142033302  5d                   pop      rbp
0000000142033303  5b                   pop      rbx
0000000142033304  c3                   ret      
