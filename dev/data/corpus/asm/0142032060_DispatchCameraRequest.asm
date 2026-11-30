; 0x142032060..0x142032688 linear .pdata disassembly
0000000142032060  4055                 push     rbp
0000000142032062  53                   push     rbx
0000000142032063  56                   push     rsi
0000000142032064  4154                 push     r12
0000000142032066  4155                 push     r13
0000000142032068  488d6c24f0           lea      rbp, [rsp - 0x10]
000000014203206d  4881ec10010000       sub      rsp, 0x110
0000000142032074  488b05c53ea901       mov      rax, qword ptr [rip + 0x1a93ec5]
000000014203207b  4833c4               xor      rax, rsp
000000014203207e  488945f0             mov      qword ptr [rbp - 0x10], rax
0000000142032082  488bf1               mov      rsi, rcx
0000000142032085  4889bc2458010000     mov      qword ptr [rsp + 0x158], rdi
000000014203208d  488b4d38             mov      rcx, qword ptr [rbp + 0x38]
0000000142032091  498bd8               mov      rbx, r8
0000000142032094  4c8be2               mov      r12, rdx
0000000142032097  660f1f840000000000   nop      word ptr [rax + rax]
00000001420320a0  f6c6fd               test     dh, 0xfd
00000001420320a3  8aed                 mov      ch, ch
00000001420320a5  7337                 jae      0x1420320de
00000001420320a7  0f8af0670100         jp       0x14204889d
00000001420320ad  5e                   pop      rsi
00000001420320ae  6a1c                 push     0x1c
00000001420320b0  81c3a4f0abd0         add      ebx, 0xd0abf0a4
00000001420320b6  c6c1de               mov      cl, 0xde
00000001420320b9  0f31                 rdtsc    
00000001420320bb  0f8d01c70000         jge      0x14203e7c2
00000001420320c1  e8004a0000           call     0x142036ac6
00000001420320c6  80ef4c               sub      bh, 0x4c
00000001420320c9  c7c32336f66a         mov      ebx, 0x6af63623
00000001420320cf  83c1d1               add      ecx, -0x2f
00000001420320d2  80c259               add      dl, 0x59
00000001420320d5  c6c0f1               mov      al, 0xf1
00000001420320d8  53                   push     rbx
00000001420320d9  7cee                 jl       0x1420320c9
00000001420320db  5b                   pop      rbx
00000001420320dc  0f8b731a0100         jnp      0x142043b55
00000001420320e2  c7c5066ab08c         mov      ebp, 0x8cb06a06
00000001420320e8  80c052               add      al, 0x52
00000001420320eb  81c07f2e4c68         add      eax, 0x684c2e7f
00000001420320f1  6822a5d181           push     -0x7e2e5ade
00000001420320f6  c7c3e6fe7303         mov      ebx, 0x373fee6
00000001420320fc  a09220488b3daa74b4   movabs   al, byte ptr [0xb474aa3d8b482092]
0000000142032105  014533               add      dword ptr [rbp + 0x33], eax
0000000142032108  ed                   in       eax, dx
0000000142032109  4885ff               test     rdi, rdi
000000014203210c  755e                 jne      0x14203216c
000000014203210e  6690                 nop      
0000000142032110  7a16                 jp       0x142032128
0000000142032112  8aed                 mov      ch, ch
0000000142032114  7b2e                 jnp      0x142032144
0000000142032116  6a34                 push     0x34
0000000142032118  5c                   pop      rsp
0000000142032119  c6c60c               mov      dh, 0xc
000000014203211c  52                   push     rdx
000000014203211d  c6c331               mov      bl, 0x31
0000000142032120  53                   push     rbx
0000000142032121  f6df                 neg      bh
0000000142032123  80e907               sub      cl, 7
0000000142032126  81c386c97a2c         add      ebx, 0x2c7ac986
000000014203212c  80eb07               sub      bl, 7
000000014203212f  f6de                 neg      dh
0000000142032131  81ee13fcab16         sub      esi, 0x16abfc13
0000000142032137  57                   push     rdi
0000000142032138  80c063               add      al, 0x63
000000014203213b  0f8c12500000         jl       0x142037153
0000000142032141  68ef25eb12           push     0x12eb25ef
0000000142032146  83c0b7               add      eax, -0x49
0000000142032149  e8baeb0100           call     0x142050d08
000000014203214e  83c0a2               add      eax, -0x5e
0000000142032151  e8794a0000           call     0x142036bcf
0000000142032156  838f488d4c2420       or       dword ptr [rdi + 0x244c8d48], 0x20
000000014203215d  c644242026           mov      byte ptr [rsp + 0x20], 0x26
0000000142032162  e829bd50fe           call     0x14053de90
0000000142032167  e9b7020000           jmp      0x142032423
000000014203216c  488b052d74b401       mov      rax, qword ptr [rip + 0x1b4742d]
0000000142032173  4885c0               test     rax, rax
0000000142032176  7578                 jne      0x1420321f0
0000000142032178  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142032180  81fc003b0000         cmp      esp, 0x3b00
0000000142032186  7703                 ja       0x14203218b
0000000142032188  83ec77               sub      esp, 0x77
000000014203218b  7408                 je       0x142032195
000000014203218d  7506                 jne      0x142032195
000000014203218f  e800000000           call     0x142032194
0000000142032194  c3                   ret      
0000000142032195  50                   push     rax
0000000142032196  ebff                 jmp      0x142032197
0000000142032198  c058763b             rcr      byte ptr [rax + 0x76], 0x3b
000000014203219c  8ae4                 mov      ah, ah
000000014203219e  772d                 ja       0x1420321cd
00000001420321a0  90                   nop      
00000001420321a1  90                   nop      
00000001420321a2  6690                 nop      
00000001420321a4  80c6e6               add      dh, 0xe6
00000001420321a7  83c561               add      ebp, 0x61
00000001420321aa  0f80762e0100         jo       0x142045026
00000001420321b0  f6db                 neg      bl
00000001420321b2  e879020100           call     0x142042430
00000001420321b7  c6c2cb               mov      dl, 0xcb
00000001420321ba  0f8076ee0100         jo       0x142051036
00000001420321c0  80e85d               sub      al, 0x5d
00000001420321c3  799b                 jns      0x142032160
00000001420321c5  83c7c8               add      edi, -0x38
00000001420321c8  83c5cb               add      ebp, -0x35
00000001420321cb  81c086f6eb0b         add      eax, 0xbebf686
00000001420321d1  80c7bc               add      bh, 0xbc
00000001420321d4  83b1738ac09076       xor      dword ptr [rcx - 0x6f3f758d], 0x76
00000001420321db  e048                 loopne   0x142032225
00000001420321dd  8d4c2420             lea      ecx, [rsp + 0x20]
00000001420321e1  c644242026           mov      byte ptr [rsp + 0x20], 0x26
00000001420321e6  e8a5bc50fe           call     0x14053de90
00000001420321eb  e933020000           jmp      0x142032423
00000001420321f0  2b4808               sub      ecx, dword ptr [rax + 8]
00000001420321f3  894c2428             mov      dword ptr [rsp + 0x28], ecx
00000001420321f7  488d4c2428           lea      rcx, [rsp + 0x28]
00000001420321fc  4c89b42408010000     mov      qword ptr [rsp + 0x108], r14
0000000142032204  4c89bc2400010000     mov      qword ptr [rsp + 0x100], r15
000000014203220c  e8cf1551fe           call     0x1405437e0
0000000142032211  448b3f               mov      r15d, dword ptr [rdi]
0000000142032214  488d4c2428           lea      rcx, [rsp + 0x28]
0000000142032219  4c8b7708             mov      r14, qword ptr [rdi + 8]
000000014203221d  8b7c2428             mov      edi, dword ptr [rsp + 0x28]
0000000142032221  488b057073b401       mov      rax, qword ptr [rip + 0x1b47370]
0000000142032228  81f7eb000000         xor      edi, 0xeb
000000014203222e  81c705771d2d         add      edi, 0x2d1d7705
0000000142032234  c1cf0b               ror      edi, 0xb
0000000142032237  33b8b5000000         xor      edi, dword ptr [rax + 0xb5]
000000014203223d  0fb605c65c8101       movzx    eax, byte ptr [rip + 0x1815cc6]
0000000142032244  81f739ae8f99         xor      edi, 0x998fae39
000000014203224a  c1cf15               ror      edi, 0x15
000000014203224d  81ef05771d2d         sub      edi, 0x2d1d7705
0000000142032253  33f8                 xor      edi, eax
0000000142032255  897c2428             mov      dword ptr [rsp + 0x28], edi
0000000142032259  e8d21051fe           call     0x140543330
000000014203225e  4585ff               test     r15d, r15d
0000000142032261  0f8e3d010000         jle      0x1420323a4
0000000142032267  448b542428           mov      r10d, dword ptr [rsp + 0x28]
000000014203226c  458d47ff             lea      r8d, [r15 - 1]
0000000142032270  458bcd               mov      r9d, r13d
0000000142032273  4183f801             cmp      r8d, 1
0000000142032277  7e33                 jle      0x1420322ac
0000000142032279  0f1f8000000000       nop      dword ptr [rax]
0000000142032280  438d1408             lea      edx, [r8 + r9]
0000000142032284  85d2                 test     edx, edx
0000000142032286  7902                 jns      0x14203228a
0000000142032288  ffc2                 inc      edx
000000014203228a  d1fa                 sar      edx, 1
000000014203228c  4863c2               movsxd   rax, edx
000000014203228f  45391486             cmp      dword ptr [r14 + rax*4], r10d
0000000142032293  8d4201               lea      eax, [rdx + 1]
0000000142032296  410f43c1             cmovae   eax, r9d
000000014203229a  440f43c2             cmovae   r8d, edx
000000014203229e  448bc8               mov      r9d, eax
00000001420322a1  418bc0               mov      eax, r8d
00000001420322a4  412bc1               sub      eax, r9d
00000001420322a7  83f801               cmp      eax, 1
00000001420322aa  7fd4                 jg       0x142032280
00000001420322ac  4963c1               movsxd   rax, r9d
00000001420322af  45391486             cmp      dword ptr [r14 + rax*4], r10d
00000001420322b3  7410                 je       0x1420322c5
00000001420322b5  4963c0               movsxd   rax, r8d
00000001420322b8  45391486             cmp      dword ptr [r14 + rax*4], r10d
00000001420322bc  0f85e2000000         jne      0x1420323a4
00000001420322c2  458bc8               mov      r9d, r8d
00000001420322c5  4183f9ff             cmp      r9d, -1
00000001420322c9  0f84d5000000         je       0x1420323a4
00000001420322cf  488d4c2428           lea      rcx, [rsp + 0x28]
00000001420322d4  897c2428             mov      dword ptr [rsp + 0x28], edi
00000001420322d8  e8531051fe           call     0x140543330
00000001420322dd  488b15c472b401       mov      rdx, qword ptr [rip + 0x1b472c4]
00000001420322e4  81fc00410000         cmp      esp, 0x4100
00000001420322ea  7703                 ja       0x1420322ef
00000001420322ec  83ec66               sub      esp, 0x66
00000001420322ef  7508                 jne      0x1420322f9
00000001420322f1  7406                 je       0x1420322f9
00000001420322f3  e800000000           call     0x1420322f8
00000001420322f8  c3                   ret      
00000001420322f9  50                   push     rax
00000001420322fa  ebff                 jmp      0x1420322fb
00000001420322fc  c058742e             rcr      byte ptr [rax + 0x74], 0x2e
0000000142032300  8aff                 mov      bh, bh
0000000142032302  751e                 jne      0x142032322
0000000142032304  90                   nop      
0000000142032305  90                   nop      
0000000142032306  6690                 nop      
0000000142032308  c7c003907530         mov      eax, 0x30759003
000000014203230e  f6db                 neg      bl
0000000142032310  55                   push     rbp
0000000142032311  80c52c               add      ch, 0x2c
0000000142032314  0f31                 rdtsc    
0000000142032316  f6dd                 neg      ch
0000000142032318  81c547907420         add      ebp, 0x20749047
000000014203231e  6ad1                 push     -0x2f
0000000142032320  81ea86e475e6         sub      edx, 0xe675e486
0000000142032326  f6de                 neg      dh
0000000142032328  83c1d2               add      ecx, -0x2e
000000014203232b  5a                   pop      rdx
000000014203232c  0f8374eb0100         jae      0x142050ea6
0000000142032332  f6de                 neg      dh
0000000142032334  57                   push     rdi
0000000142032335  81eab3dfdf6b         sub      edx, 0x6bdfdfb3
000000014203233b  00bbaa4885d2         add      byte ptr [rbx - 0x2d7ab756], bh
0000000142032341  7543                 jne      0x142032386
0000000142032343  7a17                 jp       0x14203235c
0000000142032345  8ae4                 mov      ah, ah
0000000142032347  7b26                 jnp      0x14203236f
0000000142032349  6690                 nop      
000000014203234b  6690                 nop      
000000014203234d  6a36                 push     0x36
000000014203234f  5f                   pop      rdi
0000000142032350  6af1                 push     -0xf
0000000142032352  f6db                 neg      bl
0000000142032354  c6c091               mov      al, 0x91
0000000142032357  83c191               add      ecx, -0x6f
000000014203235a  c7c07a0741f9         mov      eax, 0xf941077a
0000000142032360  83c33b               add      ebx, 0x3b
0000000142032363  0f8c7a150000         jl       0x1420338e3
0000000142032369  f6da                 neg      dl
000000014203236b  f6dd                 neg      ch
000000014203236d  81c286ff7b09         add      edx, 0x97bff86
0000000142032373  c7c2bbe95aa1         mov      edx, 0xa15ae9bb
0000000142032379  08a946c64424         or       byte ptr [rcx + 0x2444c646], ch
000000014203237f  2023                 and      byte ptr [rbx], ah
0000000142032381  e983000000           jmp      0x142032409
0000000142032386  b901000000           mov      ecx, 1
000000014203238b  f00fc10a             lock xadd dword ptr [rdx], ecx
000000014203238f  8b442428             mov      eax, dword ptr [rsp + 0x28]
0000000142032393  81e1ff0f0000         and      ecx, 0xfff
0000000142032399  c644242023           mov      byte ptr [rsp + 0x20], 0x23
000000014203239e  89448a04             mov      dword ptr [rdx + rcx*4 + 4], eax
00000001420323a2  eb65                 jmp      0x142032409
00000001420323a4  81fc000f0000         cmp      esp, 0xf00
00000001420323aa  7703                 ja       0x1420323af
00000001420323ac  83ec75               sub      esp, 0x75
00000001420323af  7508                 jne      0x1420323b9
00000001420323b1  7406                 je       0x1420323b9
00000001420323b3  e800000000           call     0x1420323b8
00000001420323b8  c3                   ret      
00000001420323b9  50                   push     rax
00000001420323ba  ebff                 jmp      0x1420323bb
00000001420323bc  c058761b             rcr      byte ptr [rax + 0x76], 0x1b
00000001420323c0  86ff                 xchg     bh, bh
00000001420323c2  7727                 ja       0x1420323eb
00000001420323c4  57                   push     rdi
00000001420323c5  0f31                 rdtsc    
00000001420323c7  81c3e07027b9         add      ebx, 0xb92770e0
00000001420323cd  81c1e0f4a3ac         add      ecx, 0xaca3f4e0
00000001420323d3  5e                   pop      rsi
00000001420323d4  80c0e3               add      al, 0xe3
00000001420323d7  81eb6b637609         sub      ebx, 0x976636b
00000001420323dd  81c19076224b         add      ecx, 0x4b227690
00000001420323e3  81e94aebf725         sub      ecx, 0x25f7eb4a
00000001420323e9  0f8177170000         jno      0x142033b66
00000001420323ef  0f31                 rdtsc    
00000001420323f1  c7c60cdbc724         mov      esi, 0x24c7db0c
00000001420323f7  0f31                 rdtsc    
00000001420323f9  e8ed0b0000           call     0x142032feb
00000001420323fe  80b45d400102c644     xor      byte ptr [rbp + rbx*2 - 0x39fdfec0], 0x44
0000000142032406  2420                 and      al, 0x20
0000000142032408  26488d4c2420         lea      rcx, es:[rsp + 0x20]
000000014203240e  e87dba50fe           call     0x14053de90
0000000142032413  4c8bb42408010000     mov      r14, qword ptr [rsp + 0x108]
000000014203241b  4c8bbc2400010000     mov      r15, qword ptr [rsp + 0x100]
0000000142032423  0fb6442420           movzx    eax, byte ptr [rsp + 0x20]
0000000142032428  488d4c2420           lea      rcx, [rsp + 0x20]
000000014203242d  2c48                 sub      al, 0x48
000000014203242f  0448                 add      al, 0x48
0000000142032431  88442420             mov      byte ptr [rsp + 0x20], al
0000000142032435  e8d69950fe           call     0x14053be10
000000014203243a  0fb64c2420           movzx    ecx, byte ptr [rsp + 0x20]
000000014203243f  4c8d0512adf400       lea      r8, [rip + 0xf4ad12]
0000000142032446  488bbc2458010000     mov      rdi, qword ptr [rsp + 0x158]
000000014203244e  8bc1                 mov      eax, ecx
0000000142032450  48c1e804             shr      rax, 4
0000000142032454  83e10f               and      ecx, 0xf
0000000142032457  420fb61400           movzx    edx, byte ptr [rax + r8]
000000014203245c  488b053571b401       mov      rax, qword ptr [rip + 0x1b47135]
0000000142032463  c0e204               shl      dl, 4
0000000142032466  420a1401             or       dl, byte ptr [rcx + r8]
000000014203246a  c0ca04               ror      dl, 4
000000014203246d  3215c9588101         xor      dl, byte ptr [rip + 0x18158c9]
0000000142032473  c0ca05               ror      dl, 5
0000000142032476  3290d00d0000         xor      dl, byte ptr [rax + 0xdd0]
000000014203247c  80fa40               cmp      dl, 0x40
000000014203247f  7505                 jne      0x142032486
0000000142032481  410fb64500           movzx    eax, byte ptr [r13]
0000000142032486  488b4608             mov      rax, qword ptr [rsi + 8]
000000014203248a  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000142032494  4803c1               add      rax, rcx
0000000142032497  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
00000001420324a1  48c1c822             ror      rax, 0x22
00000001420324a5  4833c1               xor      rax, rcx
00000001420324a8  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
00000001420324b2  48c1c82b             ror      rax, 0x2b
00000001420324b6  488b4028             mov      rax, qword ptr [rax + 0x28]
00000001420324ba  482bc1               sub      rax, rcx
00000001420324bd  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
00000001420324c7  4833c1               xor      rax, rcx
00000001420324ca  48b971449125fcebe8b9 movabs   rcx, 0xb9e8ebfc25914471
00000001420324d4  488b0408             mov      rax, qword ptr [rax + rcx]
00000001420324d8  48398628070000       cmp      qword ptr [rsi + 0x728], rax
00000001420324df  7515                 jne      0x1420324f6
00000001420324e1  b101                 mov      cl, 1
00000001420324e3  e888a951fe           call     0x14054ce70
00000001420324e8  48397020             cmp      qword ptr [rax + 0x20], rsi
00000001420324ec  7408                 je       0x1420324f6
00000001420324ee  488bce               mov      rcx, rsi
00000001420324f1  e8dae60000           call     0x142040bd0
00000001420324f6  488b8e20060000       mov      rcx, qword ptr [rsi + 0x620]
00000001420324fd  4885c9               test     rcx, rcx
0000000142032500  0f8467010000         je       0x14203266d
0000000142032506  b8ffff0000           mov      eax, 0xffff
000000014203250b  663981f8310000       cmp      word ptr [rcx + 0x31f8], ax
0000000142032512  0f8455010000         je       0x14203266d
0000000142032518  f30f10939c040000     movss    xmm2, dword ptr [rbx + 0x49c]
0000000142032520  6644396b02           cmp      word ptr [rbx + 2], r13w
0000000142032525  0f84c8000000         je       0x1420325f3
000000014203252b  488b03               mov      rax, qword ptr [rbx]
000000014203252e  4c8d442470           lea      r8, [rsp + 0x70]
0000000142032533  0f280516a8f500       movaps   xmm0, xmmword ptr [rip + 0xf5a816]
000000014203253a  488d153fa0ffff       lea      rdx, [rip - 0x5fc1]
0000000142032541  0f108b50040000       movups   xmm1, xmmword ptr [rbx + 0x450]
0000000142032548  0fb789f8310000       movzx    ecx, word ptr [rcx + 0x31f8]
000000014203254f  488945c8             mov      qword ptr [rbp - 0x38], rax
0000000142032553  488d442430           lea      rax, [rsp + 0x30]
0000000142032558  488945d0             mov      qword ptr [rbp - 0x30], rax
000000014203255c  0fb683a4040000       movzx    eax, byte ptr [rbx + 0x4a4]
0000000142032563  8845e0               mov      byte ptr [rbp - 0x20], al
0000000142032566  488b8390040000       mov      rax, qword ptr [rbx + 0x490]
000000014203256d  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142032571  0f108360040000       movups   xmm0, xmmword ptr [rbx + 0x460]
0000000142032578  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
000000014203257d  f30f108b80040000     movss    xmm1, dword ptr [rbx + 0x480]
0000000142032585  48894598             mov      qword ptr [rbp - 0x68], rax
0000000142032589  8b8398040000         mov      eax, dword ptr [rbx + 0x498]
000000014203258f  8945a0               mov      dword ptr [rbp - 0x60], eax
0000000142032592  f30f11542460         movss    dword ptr [rsp + 0x60], xmm2
0000000142032598  f30f114dc0           movss    dword ptr [rbp - 0x40], xmm1
000000014203259d  f30f115590           movss    dword ptr [rbp - 0x70], xmm2
00000001420325a2  4c896c2440           mov      qword ptr [rsp + 0x40], r13
00000001420325a7  4c896c2448           mov      qword ptr [rsp + 0x48], r13
00000001420325ac  4c896c2450           mov      qword ptr [rsp + 0x50], r13
00000001420325b1  4c896c2458           mov      qword ptr [rsp + 0x58], r13
00000001420325b6  6644896c2468         mov      word ptr [rsp + 0x68], r13w
00000001420325bc  4c89642430           mov      qword ptr [rsp + 0x30], r12
00000001420325c1  48895c2438           mov      qword ptr [rsp + 0x38], rbx
00000001420325c6  c744246402000000     mov      dword ptr [rsp + 0x64], 2
00000001420325ce  c745c40ad7a33b       mov      dword ptr [rbp - 0x3c], 0x3ba3d70a
00000001420325d5  44886de1             mov      byte ptr [rbp - 0x1f], r13b
00000001420325d9  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
00000001420325dd  e8be1fc900           call     0x142cc45a0
00000001420325e2  44386c2468           cmp      byte ptr [rsp + 0x68], r13b
00000001420325e7  0f8580000000         jne      0x14203266d
00000001420325ed  f30f10542460         movss    xmm2, dword ptr [rsp + 0x60]
00000001420325f3  488b86a8060000       mov      rax, qword ptr [rsi + 0x6a8]
00000001420325fa  48b93c5c868c8656be4b movabs   rcx, 0x4bbe56868c865c3c
0000000142032604  482bc1               sub      rax, rcx
0000000142032607  48b98e000c5cd2fc064d movabs   rcx, 0x4d06fcd25c0c008e
0000000142032611  4833c1               xor      rax, rcx
0000000142032614  48b96a3e573863a13a6c movabs   rcx, 0x6c3aa16338573e6a
000000014203261e  4803c8               add      rcx, rax
0000000142032621  744a                 je       0x14203266d
0000000142032623  44386b18             cmp      byte ptr [rbx + 0x18], r13b
0000000142032627  7444                 je       0x14203266d
0000000142032629  44386b1c             cmp      byte ptr [rbx + 0x1c], r13b
000000014203262d  743e                 je       0x14203266d
000000014203262f  f30f11542464         movss    dword ptr [rsp + 0x64], xmm2
0000000142032635  488d542430           lea      rdx, [rsp + 0x30]
000000014203263a  4c896c2430           mov      qword ptr [rsp + 0x30], r13
000000014203263f  44886c2468           mov      byte ptr [rsp + 0x68], r13b
0000000142032644  4c896c2448           mov      qword ptr [rsp + 0x48], r13
0000000142032649  4c896c2450           mov      qword ptr [rsp + 0x50], r13
000000014203264e  4c896c2458           mov      qword ptr [rsp + 0x58], r13
0000000142032653  c744246002000000     mov      dword ptr [rsp + 0x60], 2
000000014203265b  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142032660  4c89642438           mov      qword ptr [rsp + 0x38], r12
0000000142032665  488b09               mov      rcx, qword ptr [rcx]
0000000142032668  e813b50f00           call     0x14212db80
000000014203266d  488b4df0             mov      rcx, qword ptr [rbp - 0x10]
0000000142032671  4833cc               xor      rcx, rsp
0000000142032674  e8c7166900           call     0x1426c3d40
0000000142032679  4881c410010000       add      rsp, 0x110
0000000142032680  415d                 pop      r13
0000000142032682  415c                 pop      r12
0000000142032684  5e                   pop      rsi
0000000142032685  5b                   pop      rbx
0000000142032686  5d                   pop      rbp
0000000142032687  c3                   ret      
