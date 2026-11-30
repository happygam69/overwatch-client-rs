; 0x142cfe430..0x142cfea39 linear .pdata disassembly
0000000142cfe430  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cfe435  56                   push     rsi
0000000142cfe436  57                   push     rdi
0000000142cfe437  4154                 push     r12
0000000142cfe439  4883ec50             sub      rsp, 0x50
0000000142cfe43d  4533e4               xor      r12d, r12d
0000000142cfe440  48896c2470           mov      qword ptr [rsp + 0x70], rbp
0000000142cfe445  4c89a1700c0000       mov      qword ptr [rcx + 0xc70], r12
0000000142cfe44c  488bf2               mov      rsi, rdx
0000000142cfe44f  488bf9               mov      rdi, rcx
0000000142cfe452  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cfe457  488b4a18             mov      rcx, qword ptr [rdx + 0x18]
0000000142cfe45b  488b5210             mov      rdx, qword ptr [rdx + 0x10]
0000000142cfe45f  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142cfe464  483b7110             cmp      rsi, qword ptr [rcx + 0x10]
0000000142cfe468  7506                 jne      0x142cfe470
0000000142cfe46a  48895110             mov      qword ptr [rcx + 0x10], rdx
0000000142cfe46e  eb19                 jmp      0x142cfe489
0000000142cfe470  488b4608             mov      rax, qword ptr [rsi + 8]
0000000142cfe474  48895010             mov      qword ptr [rax + 0x10], rdx
0000000142cfe478  488b5610             mov      rdx, qword ptr [rsi + 0x10]
0000000142cfe47c  4885d2               test     rdx, rdx
0000000142cfe47f  7408                 je       0x142cfe489
0000000142cfe481  488b4608             mov      rax, qword ptr [rsi + 8]
0000000142cfe485  48894208             mov      qword ptr [rdx + 8], rax
0000000142cfe489  4c896618             mov      qword ptr [rsi + 0x18], r12
0000000142cfe48d  4489a7580c0000       mov      dword ptr [rdi + 0xc58], r12d
0000000142cfe494  4489a750040000       mov      dword ptr [rdi + 0x450], r12d
0000000142cfe49b  0f107630             movups   xmm6, xmmword ptr [rsi + 0x30]
0000000142cfe49f  c7416402000000       mov      dword ptr [rcx + 0x64], 2
0000000142cfe4a6  486387580c0000       movsxd   rax, dword ptr [rdi + 0xc58]
0000000142cfe4ad  48898cc758080000     mov      qword ptr [rdi + rax*8 + 0x858], rcx
0000000142cfe4b5  ff87580c0000         inc      dword ptr [rdi + 0xc58]
0000000142cfe4bb  488b6908             mov      rbp, qword ptr [rcx + 8]
0000000142cfe4bf  488bdd               mov      rbx, rbp
0000000142cfe4c2  4c8b4328             mov      r8, qword ptr [rbx + 0x28]
0000000142cfe4c6  4d8b4810             mov      r9, qword ptr [r8 + 0x10]
0000000142cfe4ca  45396164             cmp      dword ptr [r9 + 0x64], r12d
0000000142cfe4ce  7552                 jne      0x142cfe522
0000000142cfe4d0  0f28d6               movaps   xmm2, xmm6
0000000142cfe4d3  410f5c5140           subps    xmm2, xmmword ptr [r9 + 0x40]
0000000142cfe4d8  410f595130           mulps    xmm2, xmmword ptr [r9 + 0x30]
0000000142cfe4dd  0f28ca               movaps   xmm1, xmm2
0000000142cfe4e0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfe4e4  f30f58d1             addss    xmm2, xmm1
0000000142cfe4e8  0f28c1               movaps   xmm0, xmm1
0000000142cfe4eb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfe4ef  f30f58d0             addss    xmm2, xmm0
0000000142cfe4f3  0f2f97ac0c0000       comiss   xmm2, dword ptr [rdi + 0xcac]
0000000142cfe4fa  7614                 jbe      0x142cfe510
0000000142cfe4fc  488d542420           lea      rdx, [rsp + 0x20]
0000000142cfe501  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142cfe506  488bcf               mov      rcx, rdi
0000000142cfe509  e882340000           call     0x142d01990
0000000142cfe50e  eb12                 jmp      0x142cfe522
0000000142cfe510  48638750040000       movsxd   rax, dword ptr [rdi + 0x450]
0000000142cfe517  48895cc750           mov      qword ptr [rdi + rax*8 + 0x50], rbx
0000000142cfe51c  ff8750040000         inc      dword ptr [rdi + 0x450]
0000000142cfe522  488b5b20             mov      rbx, qword ptr [rbx + 0x20]
0000000142cfe526  483bdd               cmp      rbx, rbp
0000000142cfe529  7597                 jne      0x142cfe4c2
0000000142cfe52b  488bd6               mov      rdx, rsi
0000000142cfe52e  488bcf               mov      rcx, rdi
0000000142cfe531  e88a1d0000           call     0x142d002c0
0000000142cfe536  418bec               mov      ebp, r12d
0000000142cfe539  4439a7580c0000       cmp      dword ptr [rdi + 0xc58], r12d
0000000142cfe540  0f8eb9000000         jle      0x142cfe5ff
0000000142cfe546  488db758080000       lea      rsi, [rdi + 0x858]
0000000142cfe54d  0f1f00               nop      dword ptr [rax]
0000000142cfe550  488b1e               mov      rbx, qword ptr [rsi]
0000000142cfe553  4c8b4310             mov      r8, qword ptr [rbx + 0x10]
0000000142cfe557  4d85c0               test     r8, r8
0000000142cfe55a  7439                 je       0x142cfe595
0000000142cfe55c  498b4810             mov      rcx, qword ptr [r8 + 0x10]
0000000142cfe560  498bd0               mov      rdx, r8
0000000142cfe563  4885c9               test     rcx, rcx
0000000142cfe566  7417                 je       0x142cfe57f
0000000142cfe568  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cfe570  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000142cfe574  488bd1               mov      rdx, rcx
0000000142cfe577  488bc8               mov      rcx, rax
0000000142cfe57a  4885c0               test     rax, rax
0000000142cfe57d  75f1                 jne      0x142cfe570
0000000142cfe57f  488b87700c0000       mov      rax, qword ptr [rdi + 0xc70]
0000000142cfe586  48894210             mov      qword ptr [rdx + 0x10], rax
0000000142cfe58a  4c8987700c0000       mov      qword ptr [rdi + 0xc70], r8
0000000142cfe591  4c896310             mov      qword ptr [rbx + 0x10], r12
0000000142cfe595  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000142cfe599  4885c9               test     rcx, rcx
0000000142cfe59c  7408                 je       0x142cfe5a6
0000000142cfe59e  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000142cfe5a2  48894120             mov      qword ptr [rcx + 0x20], rax
0000000142cfe5a6  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
0000000142cfe5aa  4885c9               test     rcx, rcx
0000000142cfe5ad  7408                 je       0x142cfe5b7
0000000142cfe5af  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142cfe5b3  48894118             mov      qword ptr [rcx + 0x18], rax
0000000142cfe5b7  483b5f48             cmp      rbx, qword ptr [rdi + 0x48]
0000000142cfe5bb  7508                 jne      0x142cfe5c5
0000000142cfe5bd  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000142cfe5c1  48894748             mov      qword ptr [rdi + 0x48], rax
0000000142cfe5c5  488bcb               mov      rcx, rbx
0000000142cfe5c8  e8132f0000           call     0x142d014e0
0000000142cfe5cd  c703ffffffff         mov      dword ptr [rbx], 0xffffffff
0000000142cfe5d3  ffc5                 inc      ebp
0000000142cfe5d5  4c896308             mov      qword ptr [rbx + 8], r12
0000000142cfe5d9  4c896310             mov      qword ptr [rbx + 0x10], r12
0000000142cfe5dd  4c896318             mov      qword ptr [rbx + 0x18], r12
0000000142cfe5e1  4c896320             mov      qword ptr [rbx + 0x20], r12
0000000142cfe5e5  c7436404000000       mov      dword ptr [rbx + 0x64], 4
0000000142cfe5ec  4c8926               mov      qword ptr [rsi], r12
0000000142cfe5ef  4883c608             add      rsi, 8
0000000142cfe5f3  3baf580c0000         cmp      ebp, dword ptr [rdi + 0xc58]
0000000142cfe5f9  0f8c51ffffff         jl       0x142cfe550
0000000142cfe5ff  8b8750040000         mov      eax, dword ptr [rdi + 0x450]
0000000142cfe605  418bec               mov      ebp, r12d
0000000142cfe608  f30f103d90312800     movss    xmm7, dword ptr [rip + 0x283190]
0000000142cfe610  4c89742478           mov      qword ptr [rsp + 0x78], r14
0000000142cfe615  85c0                 test     eax, eax
0000000142cfe617  0f8e06010000         jle      0x142cfe723
0000000142cfe61d  488db758040000       lea      rsi, [rdi + 0x458]
0000000142cfe624  41be01000000         mov      r14d, 1
0000000142cfe62a  660f1f440000         nop      word ptr [rax + rax]
0000000142cfe630  488b1e               mov      rbx, qword ptr [rsi]
0000000142cfe633  44396364             cmp      dword ptr [rbx + 0x64], r12d
0000000142cfe637  0f85d2000000         jne      0x142cfe70f
0000000142cfe63d  0f1f00               nop      dword ptr [rax]
0000000142cfe640  4c8b5308             mov      r10, qword ptr [rbx + 8]
0000000142cfe644  4532c0               xor      r8b, r8b
0000000142cfe647  0f106b50             movups   xmm5, xmmword ptr [rbx + 0x50]
0000000142cfe64b  4d8bca               mov      r9, r10
0000000142cfe64e  f30f10b7ac0c0000     movss    xmm6, dword ptr [rdi + 0xcac]
0000000142cfe656  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cfe660  498b4928             mov      rcx, qword ptr [r9 + 0x28]
0000000142cfe664  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000142cfe668  488b5110             mov      rdx, qword ptr [rcx + 0x10]
0000000142cfe66c  0f106240             movups   xmm4, xmmword ptr [rdx + 0x40]
0000000142cfe670  0f5c6040             subps    xmm4, xmmword ptr [rax + 0x40]
0000000142cfe674  0f596030             mulps    xmm4, xmmword ptr [rax + 0x30]
0000000142cfe678  488b4128             mov      rax, qword ptr [rcx + 0x28]
0000000142cfe67c  488b4810             mov      rcx, qword ptr [rax + 0x10]
0000000142cfe680  0f28cc               movaps   xmm1, xmm4
0000000142cfe683  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cfe687  0f28c1               movaps   xmm0, xmm1
0000000142cfe68a  f30f58e1             addss    xmm4, xmm1
0000000142cfe68e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfe692  0f105940             movups   xmm3, xmmword ptr [rcx + 0x40]
0000000142cfe696  0f5c5a40             subps    xmm3, xmmword ptr [rdx + 0x40]
0000000142cfe69a  f30f58e0             addss    xmm4, xmm0
0000000142cfe69e  0f595a30             mulps    xmm3, xmmword ptr [rdx + 0x30]
0000000142cfe6a2  0f28cb               movaps   xmm1, xmm3
0000000142cfe6a5  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cfe6a9  f30f58d9             addss    xmm3, xmm1
0000000142cfe6ad  0f28c1               movaps   xmm0, xmm1
0000000142cfe6b0  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfe6b4  0f28ce               movaps   xmm1, xmm6
0000000142cfe6b7  0f57cf               xorps    xmm1, xmm7
0000000142cfe6ba  f30f58d8             addss    xmm3, xmm0
0000000142cfe6be  0f104250             movups   xmm0, xmmword ptr [rdx + 0x50]
0000000142cfe6c2  0fc2c501             cmpltps  xmm0, xmm5
0000000142cfe6c6  0f50c0               movmskps eax, xmm0
0000000142cfe6c9  83f80f               cmp      eax, 0xf
0000000142cfe6cc  7514                 jne      0x142cfe6e2
0000000142cfe6ce  0f2fe1               comiss   xmm4, xmm1
0000000142cfe6d1  0f8713020000         ja       0x142cfe8ea
0000000142cfe6d7  0f2fd9               comiss   xmm3, xmm1
0000000142cfe6da  761a                 jbe      0x142cfe6f6
0000000142cfe6dc  450fb6c6             movzx    r8d, r14b
0000000142cfe6e0  eb14                 jmp      0x142cfe6f6
0000000142cfe6e2  0f2fd9               comiss   xmm3, xmm1
0000000142cfe6e5  0f87ff010000         ja       0x142cfe8ea
0000000142cfe6eb  0f2fe1               comiss   xmm4, xmm1
0000000142cfe6ee  450fb6c0             movzx    r8d, r8b
0000000142cfe6f2  450f47c6             cmova    r8d, r14d
0000000142cfe6f6  4d8b4920             mov      r9, qword ptr [r9 + 0x20]
0000000142cfe6fa  4d3bca               cmp      r9, r10
0000000142cfe6fd  0f855dffffff         jne      0x142cfe660
0000000142cfe703  4584c0               test     r8b, r8b
0000000142cfe706  7407                 je       0x142cfe70f
0000000142cfe708  c7436403000000       mov      dword ptr [rbx + 0x64], 3
0000000142cfe70f  8b8750040000         mov      eax, dword ptr [rdi + 0x450]
0000000142cfe715  ffc5                 inc      ebp
0000000142cfe717  4883c608             add      rsi, 8
0000000142cfe71b  3be8                 cmp      ebp, eax
0000000142cfe71d  0f8c0dffffff         jl       0x142cfe630
0000000142cfe723  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000142cfe728  418bf4               mov      esi, r12d
0000000142cfe72b  85c0                 test     eax, eax
0000000142cfe72d  0f8ec2000000         jle      0x142cfe7f5
0000000142cfe733  4c8db758040000       lea      r14, [rdi + 0x458]
0000000142cfe73a  660f1f440000         nop      word ptr [rax + rax]
0000000142cfe740  498b1e               mov      rbx, qword ptr [r14]
0000000142cfe743  837b6403             cmp      dword ptr [rbx + 0x64], 3
0000000142cfe747  0f8596000000         jne      0x142cfe7e3
0000000142cfe74d  44896364             mov      dword ptr [rbx + 0x64], r12d
0000000142cfe751  4c8b4308             mov      r8, qword ptr [rbx + 8]
0000000142cfe755  f30f10afac0c0000     movss    xmm5, dword ptr [rdi + 0xcac]
0000000142cfe75d  4d8bc8               mov      r9, r8
0000000142cfe760  0f57ef               xorps    xmm5, xmm7
0000000142cfe763  0f1f4000             nop      dword ptr [rax]
0000000142cfe767  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cfe770  498b4828             mov      rcx, qword ptr [r8 + 0x28]
0000000142cfe774  498b4010             mov      rax, qword ptr [r8 + 0x10]
0000000142cfe778  488b5110             mov      rdx, qword ptr [rcx + 0x10]
0000000142cfe77c  0f105a40             movups   xmm3, xmmword ptr [rdx + 0x40]
0000000142cfe780  0f5c5840             subps    xmm3, xmmword ptr [rax + 0x40]
0000000142cfe784  0f595830             mulps    xmm3, xmmword ptr [rax + 0x30]
0000000142cfe788  488b4128             mov      rax, qword ptr [rcx + 0x28]
0000000142cfe78c  488b4810             mov      rcx, qword ptr [rax + 0x10]
0000000142cfe790  0f28cb               movaps   xmm1, xmm3
0000000142cfe793  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cfe797  0f28c1               movaps   xmm0, xmm1
0000000142cfe79a  f30f58d9             addss    xmm3, xmm1
0000000142cfe79e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfe7a2  0f106140             movups   xmm4, xmmword ptr [rcx + 0x40]
0000000142cfe7a6  0f5c6240             subps    xmm4, xmmword ptr [rdx + 0x40]
0000000142cfe7aa  f30f58d8             addss    xmm3, xmm0
0000000142cfe7ae  0f596230             mulps    xmm4, xmmword ptr [rdx + 0x30]
0000000142cfe7b2  0f2fdd               comiss   xmm3, xmm5
0000000142cfe7b5  0f28cc               movaps   xmm1, xmm4
0000000142cfe7b8  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cfe7bc  f30f58e1             addss    xmm4, xmm1
0000000142cfe7c0  0f28c1               movaps   xmm0, xmm1
0000000142cfe7c3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfe7c7  f30f58e0             addss    xmm4, xmm0
0000000142cfe7cb  0f8729010000         ja       0x142cfe8fa
0000000142cfe7d1  0f2fe5               comiss   xmm4, xmm5
0000000142cfe7d4  0f8720010000         ja       0x142cfe8fa
0000000142cfe7da  4d8b4020             mov      r8, qword ptr [r8 + 0x20]
0000000142cfe7de  4d3bc1               cmp      r8, r9
0000000142cfe7e1  758d                 jne      0x142cfe770
0000000142cfe7e3  ffc6                 inc      esi
0000000142cfe7e5  4983c608             add      r14, 8
0000000142cfe7e9  3bb750040000         cmp      esi, dword ptr [rdi + 0x450]
0000000142cfe7ef  0f8c4bffffff         jl       0x142cfe740
0000000142cfe7f5  488bb7700c0000       mov      rsi, qword ptr [rdi + 0xc70]
0000000142cfe7fc  4885f6               test     rsi, rsi
0000000142cfe7ff  0f84be010000         je       0x142cfe9c3
0000000142cfe805  4c89bc2480000000     mov      qword ptr [rsp + 0x80], r15
0000000142cfe80d  0f1f00               nop      dword ptr [rax]
0000000142cfe810  8b8750040000         mov      eax, dword ptr [rdi + 0x450]
0000000142cfe816  498bec               mov      rbp, r12
0000000142cfe819  4c8b7e10             mov      r15, qword ptr [rsi + 0x10]
0000000142cfe81d  f30f109fb00c0000     movss    xmm3, dword ptr [rdi + 0xcb0]
0000000142cfe825  85c0                 test     eax, eax
0000000142cfe827  7e49                 jle      0x142cfe872
0000000142cfe829  488d8f58040000       lea      rcx, [rdi + 0x458]
0000000142cfe830  8bd0                 mov      edx, eax
0000000142cfe832  488b01               mov      rax, qword ptr [rcx]
0000000142cfe835  83786401             cmp      dword ptr [rax + 0x64], 1
0000000142cfe839  742d                 je       0x142cfe868
0000000142cfe83b  0f105630             movups   xmm2, xmmword ptr [rsi + 0x30]
0000000142cfe83f  0f5c5040             subps    xmm2, xmmword ptr [rax + 0x40]
0000000142cfe843  0f595030             mulps    xmm2, xmmword ptr [rax + 0x30]
0000000142cfe847  0f28ca               movaps   xmm1, xmm2
0000000142cfe84a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfe84e  f30f58d1             addss    xmm2, xmm1
0000000142cfe852  0f28c1               movaps   xmm0, xmm1
0000000142cfe855  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfe859  f30f58d0             addss    xmm2, xmm0
0000000142cfe85d  0f2fd3               comiss   xmm2, xmm3
0000000142cfe860  7606                 jbe      0x142cfe868
0000000142cfe862  0f28da               movaps   xmm3, xmm2
0000000142cfe865  488be8               mov      rbp, rax
0000000142cfe868  4883c108             add      rcx, 8
0000000142cfe86c  4883ea01             sub      rdx, 1
0000000142cfe870  75c0                 jne      0x142cfe832
0000000142cfe872  488b9f780c0000       mov      rbx, qword ptr [rdi + 0xc78]
0000000142cfe879  4c6306               movsxd   r8, dword ptr [rsi]
0000000142cfe87c  4885ed               test     rbp, rbp
0000000142cfe87f  0f84ba000000         je       0x142cfe93f
0000000142cfe885  488b03               mov      rax, qword ptr [rbx]
0000000142cfe888  0f57df               xorps    xmm3, xmm7
0000000142cfe88b  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000142cfe88f  0f2f5904             comiss   xmm3, dword ptr [rcx + 4]
0000000142cfe893  7375                 jae      0x142cfe90a
0000000142cfe895  f30f115904           movss    dword ptr [rcx + 4], xmm3
0000000142cfe89a  4585c0               test     r8d, r8d
0000000142cfe89d  7e7d                 jle      0x142cfe91c
0000000142cfe89f  90                   nop      
0000000142cfe8a0  4c8b13               mov      r10, qword ptr [rbx]
0000000142cfe8a3  418d40ff             lea      eax, [r8 - 1]
0000000142cfe8a7  99                   cdq      
0000000142cfe8a8  2bc2                 sub      eax, edx
0000000142cfe8aa  d1f8                 sar      eax, 1
0000000142cfe8ac  4c63c8               movsxd   r9, eax
0000000142cfe8af  4f8b1cca             mov      r11, qword ptr [r10 + r9*8]
0000000142cfe8b3  410f2f5b04           comiss   xmm3, dword ptr [r11 + 4]
0000000142cfe8b8  7362                 jae      0x142cfe91c
0000000142cfe8ba  418bd0               mov      edx, r8d
0000000142cfe8bd  498b04d2             mov      rax, qword ptr [r10 + rdx*8]
0000000142cfe8c1  4b8904ca             mov      qword ptr [r10 + r9*8], rax
0000000142cfe8c5  488b03               mov      rax, qword ptr [rbx]
0000000142cfe8c8  4c891cd0             mov      qword ptr [rax + rdx*8], r11
0000000142cfe8cc  488b03               mov      rax, qword ptr [rbx]
0000000142cfe8cf  4a8b0cc8             mov      rcx, qword ptr [rax + r9*8]
0000000142cfe8d3  448909               mov      dword ptr [rcx], r9d
0000000142cfe8d6  488b03               mov      rax, qword ptr [rbx]
0000000142cfe8d9  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000142cfe8dd  448901               mov      dword ptr [rcx], r8d
0000000142cfe8e0  458bc1               mov      r8d, r9d
0000000142cfe8e3  4585c9               test     r9d, r9d
0000000142cfe8e6  7fb8                 jg       0x142cfe8a0
0000000142cfe8e8  eb32                 jmp      0x142cfe91c
0000000142cfe8ea  498bd1               mov      rdx, r9
0000000142cfe8ed  488bcf               mov      rcx, rdi
0000000142cfe8f0  e8eb2e0000           call     0x142d017e0
0000000142cfe8f5  e946fdffff           jmp      0x142cfe640
0000000142cfe8fa  498bd0               mov      rdx, r8
0000000142cfe8fd  488bcf               mov      rcx, rdi
0000000142cfe900  e8db2e0000           call     0x142d017e0
0000000142cfe905  e947feffff           jmp      0x142cfe751
0000000142cfe90a  7610                 jbe      0x142cfe91c
0000000142cfe90c  f30f115904           movss    dword ptr [rcx + 4], xmm3
0000000142cfe911  418bd0               mov      edx, r8d
0000000142cfe914  488bcb               mov      rcx, rbx
0000000142cfe917  e8e42d0000           call     0x142d01700
0000000142cfe91c  48896e18             mov      qword ptr [rsi + 0x18], rbp
0000000142cfe920  4c896608             mov      qword ptr [rsi + 8], r12
0000000142cfe924  488b4510             mov      rax, qword ptr [rbp + 0x10]
0000000142cfe928  48894610             mov      qword ptr [rsi + 0x10], rax
0000000142cfe92c  488b4510             mov      rax, qword ptr [rbp + 0x10]
0000000142cfe930  4885c0               test     rax, rax
0000000142cfe933  7404                 je       0x142cfe939
0000000142cfe935  48897008             mov      qword ptr [rax + 8], rsi
0000000142cfe939  48897510             mov      qword ptr [rbp + 0x10], rsi
0000000142cfe93d  eb70                 jmp      0x142cfe9af
0000000142cfe93f  4863430c             movsxd   rax, dword ptr [rbx + 0xc]
0000000142cfe943  4c8b0b               mov      r9, qword ptr [rbx]
0000000142cfe946  8d48ff               lea      ecx, [rax - 1]
0000000142cfe949  4f8b34c1             mov      r14, qword ptr [r9 + r8*8]
0000000142cfe94d  894b0c               mov      dword ptr [rbx + 0xc], ecx
0000000142cfe950  85c9                 test     ecx, ecx
0000000142cfe952  744a                 je       0x142cfe99e
0000000142cfe954  443bc1               cmp      r8d, ecx
0000000142cfe957  7445                 je       0x142cfe99e
0000000142cfe959  498b4cc1f8           mov      rcx, qword ptr [r9 + rax*8 - 8]
0000000142cfe95e  418bd0               mov      edx, r8d
0000000142cfe961  4b890cc1             mov      qword ptr [r9 + r8*8], rcx
0000000142cfe965  488b03               mov      rax, qword ptr [rbx]
0000000142cfe968  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000142cfe96c  448901               mov      dword ptr [rcx], r8d
0000000142cfe96f  488b03               mov      rax, qword ptr [rbx]
0000000142cfe972  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000142cfe976  418b4604             mov      eax, dword ptr [r14 + 4]
0000000142cfe97a  f30f105104           movss    xmm2, dword ptr [rcx + 4]
0000000142cfe97f  894104               mov      dword ptr [rcx + 4], eax
0000000142cfe982  488bcb               mov      rcx, rbx
0000000142cfe985  e8e6300000           call     0x142d01a70
0000000142cfe98a  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cfe98e  488b03               mov      rax, qword ptr [rbx]
0000000142cfe991  4c8924c8             mov      qword ptr [rax + rcx*8], r12
0000000142cfe995  41c706ffffffff       mov      dword ptr [r14], 0xffffffff
0000000142cfe99c  eb05                 jmp      0x142cfe9a3
0000000142cfe99e  4d8964c1f8           mov      qword ptr [r9 + rax*8 - 8], r12
0000000142cfe9a3  4c896618             mov      qword ptr [rsi + 0x18], r12
0000000142cfe9a7  4c896608             mov      qword ptr [rsi + 8], r12
0000000142cfe9ab  4c896610             mov      qword ptr [rsi + 0x10], r12
0000000142cfe9af  498bf7               mov      rsi, r15
0000000142cfe9b2  4d85ff               test     r15, r15
0000000142cfe9b5  0f8555feffff         jne      0x142cfe810
0000000142cfe9bb  4c8bbc2480000000     mov      r15, qword ptr [rsp + 0x80]
0000000142cfe9c3  488bb7600c0000       mov      rsi, qword ptr [rdi + 0xc60]
0000000142cfe9ca  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
0000000142cfe9cf  4c8b742478           mov      r14, qword ptr [rsp + 0x78]
0000000142cfe9d4  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000142cfe9d9  4c89a7700c0000       mov      qword ptr [rdi + 0xc70], r12
0000000142cfe9e0  4489a750040000       mov      dword ptr [rdi + 0x450], r12d
0000000142cfe9e7  4885f6               test     rsi, rsi
0000000142cfe9ea  7435                 je       0x142cfea21
0000000142cfe9ec  0f1f4000             nop      dword ptr [rax]
0000000142cfe9f0  488b5e20             mov      rbx, qword ptr [rsi + 0x20]
0000000142cfe9f4  488bce               mov      rcx, rsi
0000000142cfe9f7  e8e42a0000           call     0x142d014e0
0000000142cfe9fc  c706ffffffff         mov      dword ptr [rsi], 0xffffffff
0000000142cfea02  4c896608             mov      qword ptr [rsi + 8], r12
0000000142cfea06  4c896610             mov      qword ptr [rsi + 0x10], r12
0000000142cfea0a  4c896618             mov      qword ptr [rsi + 0x18], r12
0000000142cfea0e  4c896620             mov      qword ptr [rsi + 0x20], r12
0000000142cfea12  c7466404000000       mov      dword ptr [rsi + 0x64], 4
0000000142cfea19  488bf3               mov      rsi, rbx
0000000142cfea1c  4885db               test     rbx, rbx
0000000142cfea1f  75cf                 jne      0x142cfe9f0
0000000142cfea21  488b9c2488000000     mov      rbx, qword ptr [rsp + 0x88]
0000000142cfea29  4c89a7600c0000       mov      qword ptr [rdi + 0xc60], r12
0000000142cfea30  4883c450             add      rsp, 0x50
0000000142cfea34  415c                 pop      r12
0000000142cfea36  5f                   pop      rdi
0000000142cfea37  5e                   pop      rsi
0000000142cfea38  c3                   ret      
