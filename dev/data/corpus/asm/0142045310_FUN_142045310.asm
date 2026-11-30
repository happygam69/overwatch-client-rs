; 0x142045310..0x1420456f0 linear .pdata disassembly
0000000142045310  4053                 push     rbx
0000000142045312  56                   push     rsi
0000000142045313  4154                 push     r12
0000000142045315  4156                 push     r14
0000000142045317  4157                 push     r15
0000000142045319  4883ec40             sub      rsp, 0x40
000000014204531d  4d8be0               mov      r12, r8
0000000142045320  448bf2               mov      r14d, edx
0000000142045323  488bf1               mov      rsi, rcx
0000000142045326  bb01000000           mov      ebx, 1
000000014204532b  0f1f440000           nop      dword ptr [rax + rax]
0000000142045330  8b4650               mov      eax, dword ptr [rsi + 0x50]
0000000142045333  90                   nop      
0000000142045334  a9000c0000           test     eax, 0xc00
0000000142045339  0f8570010000         jne      0x1420454af
000000014204533f  8d8800100000         lea      ecx, [rax + 0x1000]
0000000142045345  f00fb14e50           lock cmpxchg dword ptr [rsi + 0x50], ecx
000000014204534a  75e4                 jne      0x142045330
000000014204534c  486386b8000000       movsxd   rax, dword ptr [rsi + 0xb8]
0000000142045353  4533ff               xor      r15d, r15d
0000000142045356  418bd7               mov      edx, r15d
0000000142045359  85c0                 test     eax, eax
000000014204535b  7e2a                 jle      0x142045387
000000014204535d  4c8bc0               mov      r8, rax
0000000142045360  418bcf               mov      ecx, r15d
0000000142045363  488b86b0000000       mov      rax, qword ptr [rsi + 0xb0]
000000014204536a  660f1f440000         nop      word ptr [rax + rax]
0000000142045370  443930               cmp      dword ptr [rax], r14d
0000000142045373  0f8453010000         je       0x1420454cc
0000000142045379  ffc2                 inc      edx
000000014204537b  48ffc1               inc      rcx
000000014204537e  4883c004             add      rax, 4
0000000142045382  493bc8               cmp      rcx, r8
0000000142045385  7ce9                 jl       0x142045370
0000000142045387  48897c2438           mov      qword ptr [rsp + 0x38], rdi
000000014204538c  f081465000f0ffff     lock add dword ptr [rsi + 0x50], 0xfffff000
0000000142045394  488d9e30010000       lea      rbx, [rsi + 0x130]
000000014204539b  bf01000000           mov      edi, 1
00000001420453a0  8b03                 mov      eax, dword ptr [rbx]
00000001420453a2  90                   nop      
00000001420453a3  a9000c0000           test     eax, 0xc00
00000001420453a8  0f8555010000         jne      0x142045503
00000001420453ae  8d8800100000         lea      ecx, [rax + 0x1000]
00000001420453b4  f00fb10b             lock cmpxchg dword ptr [rbx], ecx
00000001420453b8  75e6                 jne      0x1420453a0
00000001420453ba  48638698010000       movsxd   rax, dword ptr [rsi + 0x198]
00000001420453c1  418bd7               mov      edx, r15d
00000001420453c4  85c0                 test     eax, eax
00000001420453c6  7e24                 jle      0x1420453ec
00000001420453c8  4c8bc0               mov      r8, rax
00000001420453cb  498bcf               mov      rcx, r15
00000001420453ce  488b8690010000       mov      rax, qword ptr [rsi + 0x190]
00000001420453d5  443930               cmp      dword ptr [rax], r14d
00000001420453d8  0f8442010000         je       0x142045520
00000001420453de  ffc2                 inc      edx
00000001420453e0  48ffc1               inc      rcx
00000001420453e3  4883c004             add      rax, 4
00000001420453e7  493bc8               cmp      rcx, r8
00000001420453ea  7ce9                 jl       0x1420453d5
00000001420453ec  f0810300f0ffff       lock add dword ptr [rbx], 0xfffff000
00000001420453f3  488b7e08             mov      rdi, qword ptr [rsi + 8]
00000001420453f7  4c8d4c2470           lea      r9, [rsp + 0x70]
00000001420453fc  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142045406  4889ac2480000000     mov      qword ptr [rsp + 0x80], rbp
000000014204540e  4803f8               add      rdi, rax
0000000142045411  4d8bc4               mov      r8, r12
0000000142045414  48c1cf22             ror      rdi, 0x22
0000000142045418  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142045422  4833f8               xor      rdi, rax
0000000142045425  418bd6               mov      edx, r14d
0000000142045428  48c1cf2b             ror      rdi, 0x2b
000000014204542c  488bce               mov      rcx, rsi
000000014204542f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142045434  e8b7edffff           call     0x1420441f0
0000000142045439  8be8                 mov      ebp, eax
000000014204543b  83f806               cmp      eax, 6
000000014204543e  0f8456010000         je       0x14204559a
0000000142045444  4c896c2430           mov      qword ptr [rsp + 0x30], r13
0000000142045449  bf01000000           mov      edi, 1
000000014204544e  41bd00040000         mov      r13d, 0x400
0000000142045454  0f1f4000             nop      dword ptr [rax]
0000000142045458  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142045460  8b03                 mov      eax, dword ptr [rbx]
0000000142045462  90                   nop      
0000000142045463  a900f4ffff           test     eax, 0xfffff400
0000000142045468  0f8502010000         jne      0x142045570
000000014204546e  f0440fb12b           lock cmpxchg dword ptr [rbx], r13d
0000000142045473  0f8504010000         jne      0x14204557d
0000000142045479  488b442470           mov      rax, qword ptr [rsp + 0x70]
000000014204547e  448bcd               mov      r9d, ebp
0000000142045481  c644242801           mov      byte ptr [rsp + 0x28], 1
0000000142045486  4d8bc4               mov      r8, r12
0000000142045489  418bd6               mov      edx, r14d
000000014204548c  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142045491  488bcb               mov      rcx, rbx
0000000142045494  e877c2ffff           call     0x142041710
0000000142045499  4c8b6c2430           mov      r13, qword ptr [rsp + 0x30]
000000014204549e  44873b               xchg     dword ptr [rbx], r15d
00000001420454a1  83fd04               cmp      ebp, 4
00000001420454a4  0f84d5010000         je       0x14204567f
00000001420454aa  e9b8010000           jmp      0x142045667
00000001420454af  83fb10               cmp      ebx, 0x10
00000001420454b2  7707                 ja       0x1420454bb
00000001420454b4  03db                 add      ebx, ebx
00000001420454b6  e975feffff           jmp      0x142045330
00000001420454bb  33c9                 xor      ecx, ecx
00000001420454bd  bb01000000           mov      ebx, 1
00000001420454c2  e87934c0ff           call     0x141c48940
00000001420454c7  e964feffff           jmp      0x142045330
00000001420454cc  83faff               cmp      edx, -1
00000001420454cf  0f84b2feffff         je       0x142045387
00000001420454d5  488b4660             mov      rax, qword ptr [rsi + 0x60]
00000001420454d9  4863ca               movsxd   rcx, edx
00000001420454dc  4803c9               add      rcx, rcx
00000001420454df  0f2804c8             movaps   xmm0, xmmword ptr [rax + rcx*8]
00000001420454e3  66410f7f0424         movdqa   xmmword ptr [r12], xmm0
00000001420454e9  f081465000f0ffff     lock add dword ptr [rsi + 0x50], 0xfffff000
00000001420454f1  b802000000           mov      eax, 2
00000001420454f6  4883c440             add      rsp, 0x40
00000001420454fa  415f                 pop      r15
00000001420454fc  415e                 pop      r14
00000001420454fe  415c                 pop      r12
0000000142045500  5e                   pop      rsi
0000000142045501  5b                   pop      rbx
0000000142045502  c3                   ret      
0000000142045503  83ff10               cmp      edi, 0x10
0000000142045506  7707                 ja       0x14204550f
0000000142045508  03ff                 add      edi, edi
000000014204550a  e991feffff           jmp      0x1420453a0
000000014204550f  33c9                 xor      ecx, ecx
0000000142045511  bf01000000           mov      edi, 1
0000000142045516  e82534c0ff           call     0x141c48940
000000014204551b  e980feffff           jmp      0x1420453a0
0000000142045520  83faff               cmp      edx, -1
0000000142045523  0f84c3feffff         je       0x1420453ec
0000000142045529  488b8640010000       mov      rax, qword ptr [rsi + 0x140]
0000000142045530  4863d2               movsxd   rdx, edx
0000000142045533  488bca               mov      rcx, rdx
0000000142045536  4803c9               add      rcx, rcx
0000000142045539  0f2804c8             movaps   xmm0, xmmword ptr [rax + rcx*8]
000000014204553d  66410f7f0424         movdqa   xmmword ptr [r12], xmm0
0000000142045543  488b86b0010000       mov      rax, qword ptr [rsi + 0x1b0]
000000014204554a  0fb60410             movzx    eax, byte ptr [rax + rdx]
000000014204554e  f0810300f0ffff       lock add dword ptr [rbx], 0xfffff000
0000000142045555  83f805               cmp      eax, 5
0000000142045558  0f8f95feffff         jg       0x1420453f3
000000014204555e  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142045563  4883c440             add      rsp, 0x40
0000000142045567  415f                 pop      r15
0000000142045569  415e                 pop      r14
000000014204556b  415c                 pop      r12
000000014204556d  5e                   pop      rsi
000000014204556e  5b                   pop      rbx
000000014204556f  c3                   ret      
0000000142045570  0fbae00b             bt       eax, 0xb
0000000142045574  7207                 jb       0x14204557d
0000000142045576  f0810b00080000       lock or  dword ptr [rbx], 0x800
000000014204557d  83ff10               cmp      edi, 0x10
0000000142045580  7707                 ja       0x142045589
0000000142045582  03ff                 add      edi, edi
0000000142045584  e9d7feffff           jmp      0x142045460
0000000142045589  33c9                 xor      ecx, ecx
000000014204558b  bf01000000           mov      edi, 1
0000000142045590  e8ab33c0ff           call     0x141c48940
0000000142045595  e9c6feffff           jmp      0x142045460
000000014204559a  4c8d4c2470           lea      r9, [rsp + 0x70]
000000014204559f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
00000001420455a4  4d8bc4               mov      r8, r12
00000001420455a7  418bd6               mov      edx, r14d
00000001420455aa  488bce               mov      rcx, rsi
00000001420455ad  e8feeeffff           call     0x1420444b0
00000001420455b2  8be8                 mov      ebp, eax
00000001420455b4  83f804               cmp      eax, 4
00000001420455b7  7c74                 jl       0x14204562d
00000001420455b9  bf01000000           mov      edi, 1
00000001420455be  6690                 nop      
00000001420455c0  8b8610020000         mov      eax, dword ptr [rsi + 0x210]
00000001420455c6  90                   nop      
00000001420455c7  a9000c0000           test     eax, 0xc00
00000001420455cc  0f85c9000000         jne      0x14204569b
00000001420455d2  8d8800100000         lea      ecx, [rax + 0x1000]
00000001420455d8  f00fb18e10020000     lock cmpxchg dword ptr [rsi + 0x210], ecx
00000001420455e0  75de                 jne      0x1420455c0
00000001420455e2  48638678020000       movsxd   rax, dword ptr [rsi + 0x278]
00000001420455e9  418bd7               mov      edx, r15d
00000001420455ec  85c0                 test     eax, eax
00000001420455ee  7e27                 jle      0x142045617
00000001420455f0  4c8bc0               mov      r8, rax
00000001420455f3  498bcf               mov      rcx, r15
00000001420455f6  488b8670020000       mov      rax, qword ptr [rsi + 0x270]
00000001420455fd  0f1f00               nop      dword ptr [rax]
0000000142045600  443930               cmp      dword ptr [rax], r14d
0000000142045603  0f84af000000         je       0x1420456b8
0000000142045609  ffc2                 inc      edx
000000014204560b  48ffc1               inc      rcx
000000014204560e  4883c004             add      rax, 4
0000000142045612  493bc8               cmp      rcx, r8
0000000142045615  7ce9                 jl       0x142045600
0000000142045617  f081861002000000f0ffff lock add dword ptr [rsi + 0x210], 0xfffff000
0000000142045622  418bd6               mov      edx, r14d
0000000142045625  498bcc               mov      rcx, r12
0000000142045628  e803e6c9ff           call     0x141ce3c30
000000014204562d  83fd04               cmp      ebp, 4
0000000142045630  744d                 je       0x14204567f
0000000142045632  488b7c2470           mov      rdi, qword ptr [rsp + 0x70]
0000000142045637  488bd3               mov      rdx, rbx
000000014204563a  488d4c2470           lea      rcx, [rsp + 0x70]
000000014204563f  e8fcbbffff           call     0x142041240
0000000142045644  448bcd               mov      r9d, ebp
0000000142045647  44887c2428           mov      byte ptr [rsp + 0x28], r15b
000000014204564c  4d8bc4               mov      r8, r12
000000014204564f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142045654  418bd6               mov      edx, r14d
0000000142045657  488bcb               mov      rcx, rbx
000000014204565a  e8b1c0ffff           call     0x142041710
000000014204565f  488b442470           mov      rax, qword ptr [rsp + 0x70]
0000000142045664  448738               xchg     dword ptr [rax], r15d
0000000142045667  488b5618             mov      rdx, qword ptr [rsi + 0x18]
000000014204566b  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
0000000142045672  4885c9               test     rcx, rcx
0000000142045675  7408                 je       0x14204567f
0000000142045677  4c8bc6               mov      r8, rsi
000000014204567a  e891dcfeff           call     0x142033310
000000014204567f  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142045684  8bc5                 mov      eax, ebp
0000000142045686  488bac2480000000     mov      rbp, qword ptr [rsp + 0x80]
000000014204568e  4883c440             add      rsp, 0x40
0000000142045692  415f                 pop      r15
0000000142045694  415e                 pop      r14
0000000142045696  415c                 pop      r12
0000000142045698  5e                   pop      rsi
0000000142045699  5b                   pop      rbx
000000014204569a  c3                   ret      
000000014204569b  83ff10               cmp      edi, 0x10
000000014204569e  7707                 ja       0x1420456a7
00000001420456a0  03ff                 add      edi, edi
00000001420456a2  e919ffffff           jmp      0x1420455c0
00000001420456a7  33c9                 xor      ecx, ecx
00000001420456a9  bf01000000           mov      edi, 1
00000001420456ae  e88d32c0ff           call     0x141c48940
00000001420456b3  e908ffffff           jmp      0x1420455c0
00000001420456b8  83faff               cmp      edx, -1
00000001420456bb  0f8456ffffff         je       0x142045617
00000001420456c1  488b8620020000       mov      rax, qword ptr [rsi + 0x220]
00000001420456c8  4863ca               movsxd   rcx, edx
00000001420456cb  4803c9               add      rcx, rcx
00000001420456ce  0f2804c8             movaps   xmm0, xmmword ptr [rax + rcx*8]
00000001420456d2  66410f7f0424         movdqa   xmmword ptr [r12], xmm0
00000001420456d8  f081861002000000f0ffff lock add dword ptr [rsi + 0x210], 0xfffff000
00000001420456e3  bd03000000           mov      ebp, 3
00000001420456e8  498bff               mov      rdi, r15
00000001420456eb  e947ffffff           jmp      0x142045637
