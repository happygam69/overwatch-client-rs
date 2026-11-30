; 0x142048220..0x142048796 linear .pdata disassembly
0000000142048220  4c8bdc               mov      r11, rsp
0000000142048223  4881ecb8020000       sub      rsp, 0x2b8
000000014204822a  488b050fdda701       mov      rax, qword ptr [rip + 0x1a7dd0f]
0000000142048231  4833c4               xor      rax, rsp
0000000142048234  4889842460020000     mov      qword ptr [rsp + 0x260], rax
000000014204823c  833d1962100202       cmp      dword ptr [rip + 0x2106219], 2
0000000142048243  8b4150               mov      eax, dword ptr [rcx + 0x50]
0000000142048246  49895b20             mov      qword ptr [r11 + 0x20], rbx
000000014204824a  49896bf8             mov      qword ptr [r11 - 8], rbp
000000014204824e  498973f0             mov      qword ptr [r11 - 0x10], rsi
0000000142048252  488bf2               mov      rsi, rdx
0000000142048255  49897be8             mov      qword ptr [r11 - 0x18], rdi
0000000142048259  488bf9               mov      rdi, rcx
000000014204825c  4d8963e0             mov      qword ptr [r11 - 0x20], r12
0000000142048260  4d896bd8             mov      qword ptr [r11 - 0x28], r13
0000000142048264  4d897bc8             mov      qword ptr [r11 - 0x38], r15
0000000142048268  410f94c7             sete     r15b
000000014204826c  410f2973b8           movaps   xmmword ptr [r11 - 0x48], xmm6
0000000142048271  0f28f2               movaps   xmm6, xmm2
0000000142048274  4889542448           mov      qword ptr [rsp + 0x48], rdx
0000000142048279  a802                 test     al, 2
000000014204827b  0f848e000000         je       0x14204830f
0000000142048281  0fbae00c             bt       eax, 0xc
0000000142048285  726f                 jb       0x1420482f6
0000000142048287  4c8b4118             mov      r8, qword ptr [rcx + 0x18]
000000014204828b  410fb6405a           movzx    eax, byte ptr [r8 + 0x5a]
0000000142048290  8bc8                 mov      ecx, eax
0000000142048292  83e101               and      ecx, 1
0000000142048295  48c1e10d             shl      rcx, 0xd
0000000142048299  488bd9               mov      rbx, rcx
000000014204829c  480fbaeb0e           bts      rbx, 0xe
00000001420482a1  a834                 test     al, 0x34
00000001420482a3  480f44d9             cmove    rbx, rcx
00000001420482a7  4885db               test     rbx, rbx
00000001420482aa  744a                 je       0x1420482f6
00000001420482ac  41f7402000000100     test     dword ptr [r8 + 0x20], 0x10000
00000001420482b4  ba00100000           mov      edx, 0x1000
00000001420482b9  488bce               mov      rcx, rsi
00000001420482bc  741c                 je       0x1420482da
00000001420482be  e80d3f58fe           call     0x1405cc1d0
00000001420482c3  488bd3               mov      rdx, rbx
00000001420482c6  488bce               mov      rcx, rsi
00000001420482c9  e8023f58fe           call     0x1405cc1d0
00000001420482ce  836750fd             and      dword ptr [rdi + 0x50], 0xfffffffd
00000001420482d2  488d5f50             lea      rbx, [rdi + 0x50]
00000001420482d6  8b03                 mov      eax, dword ptr [rbx]
00000001420482d8  eb39                 jmp      0x142048313
00000001420482da  e8f1d957fe           call     0x1405c5cd0
00000001420482df  488bd3               mov      rdx, rbx
00000001420482e2  488bce               mov      rcx, rsi
00000001420482e5  e8e63e58fe           call     0x1405cc1d0
00000001420482ea  836750fd             and      dword ptr [rdi + 0x50], 0xfffffffd
00000001420482ee  488d5f50             lea      rbx, [rdi + 0x50]
00000001420482f2  8b03                 mov      eax, dword ptr [rbx]
00000001420482f4  eb1d                 jmp      0x142048313
00000001420482f6  ba00100000           mov      edx, 0x1000
00000001420482fb  488bce               mov      rcx, rsi
00000001420482fe  e8cdd957fe           call     0x1405c5cd0
0000000142048303  836750fd             and      dword ptr [rdi + 0x50], 0xfffffffd
0000000142048307  488d5f50             lea      rbx, [rdi + 0x50]
000000014204830b  8b03                 mov      eax, dword ptr [rbx]
000000014204830d  eb04                 jmp      0x142048313
000000014204830f  488d5950             lea      rbx, [rcx + 0x50]
0000000142048313  488d4fe0             lea      rcx, [rdi - 0x20]
0000000142048317  a801                 test     al, 1
0000000142048319  741d                 je       0x142048338
000000014204831b  488bd6               mov      rdx, rsi
000000014204831e  e81d480000           call     0x14204cb40
0000000142048323  8b03                 mov      eax, dword ptr [rbx]
0000000142048325  a801                 test     al, 1
0000000142048327  7416                 je       0x14204833f
0000000142048329  ba01000000           mov      edx, 1
000000014204832e  488bce               mov      rcx, rsi
0000000142048331  e89a3e58fe           call     0x1405cc1d0
0000000142048336  eb05                 jmp      0x14204833d
0000000142048338  e883380000           call     0x14204bbc0
000000014204833d  8b03                 mov      eax, dword ptr [rbx]
000000014204833f  4533ed               xor      r13d, r13d
0000000142048342  c744245cff000080     mov      dword ptr [rsp + 0x5c], 0x800000ff
000000014204834a  458be5               mov      r12d, r13d
000000014204834d  44896c2458           mov      dword ptr [rsp + 0x58], r13d
0000000142048352  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142048357  44896c2420           mov      dword ptr [rsp + 0x20], r13d
000000014204835c  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000142048361  4c396720             cmp      qword ptr [rdi + 0x20], r12
0000000142048365  0f8487000000         je       0x1420483f2
000000014204836b  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
000000014204836f  4885c9               test     rcx, rcx
0000000142048372  7408                 je       0x14204837c
0000000142048374  e857ceadff           call     0x141b251d0
0000000142048379  418bcd               mov      ecx, r13d
000000014204837c  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142048380  488d542450           lea      rdx, [rsp + 0x50]
0000000142048385  48894f20             mov      qword ptr [rdi + 0x20], rcx
0000000142048389  41b101               mov      r9b, 1
000000014204838c  48894718             mov      qword ptr [rdi + 0x18], rax
0000000142048390  488d4fe0             lea      rcx, [rdi - 0x20]
0000000142048394  834f5044             or       dword ptr [rdi + 0x50], 0x44
0000000142048398  450fb6c1             movzx    r8d, r9b
000000014204839c  e80f310000           call     0x14204b4b0
00000001420483a1  488bd6               mov      rdx, rsi
00000001420483a4  488d4fe0             lea      rcx, [rdi - 0x20]
00000001420483a8  e823100000           call     0x1420493d0
00000001420483ad  4c8b8650020000       mov      r8, qword ptr [rsi + 0x250]
00000001420483b4  488d4fe0             lea      rcx, [rdi - 0x20]
00000001420483b8  488bd6               mov      rdx, rsi
00000001420483bb  e860250000           call     0x14204a920
00000001420483c0  ff8718010000         inc      dword ptr [rdi + 0x118]
00000001420483c6  488bd6               mov      rdx, rsi
00000001420483c9  488b8e58020000       mov      rcx, qword ptr [rsi + 0x258]
00000001420483d0  ff86e4010000         inc      dword ptr [rsi + 0x1e4]
00000001420483d6  e8e520e3ff           call     0x141e7a4c0
00000001420483db  488d4fe0             lea      rcx, [rdi - 0x20]
00000001420483df  e87c450000           call     0x14204c960
00000001420483e4  8b4750               mov      eax, dword ptr [rdi + 0x50]
00000001420483e7  41bc01000000         mov      r12d, 1
00000001420483ed  4489642420           mov      dword ptr [rsp + 0x20], r12d
00000001420483f2  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
00000001420483f6  4c89b42488020000     mov      qword ptr [rsp + 0x288], r14
00000001420483fe  4885c9               test     rcx, rcx
0000000142048401  0f8431020000         je       0x142048638
0000000142048407  0fbae00f             bt       eax, 0xf
000000014204840b  0f8327020000         jae      0x142048638
0000000142048411  40b501               mov      bpl, 1
0000000142048414  e8378c0800           call     0x1420d1050
0000000142048419  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
000000014204841d  0f28ce               movaps   xmm1, xmm6
0000000142048420  0fb6d8               movzx    ebx, al
0000000142048423  e8a85fa6fe           call     0x140aae3d0
0000000142048428  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
000000014204842c  e81f8c0800           call     0x1420d1050
0000000142048431  84db                 test     bl, bl
0000000142048433  0f8502020000         jne      0x14204863b
0000000142048439  84c0                 test     al, al
000000014204843b  0f84fa010000         je       0x14204863b
0000000142048441  4584ff               test     r15b, r15b
0000000142048444  0f85f1010000         jne      0x14204863b
000000014204844a  458bf5               mov      r14d, r13d
000000014204844d  4439afa0000000       cmp      dword ptr [rdi + 0xa0], r13d
0000000142048454  0f8ee1010000         jle      0x14204863b
000000014204845a  498bdd               mov      rbx, r13
000000014204845d  48be5555555555555555 movabs   rsi, 0x5555555555555555
0000000142048467  49bd3333333333333333 movabs   r13, 0x3333333333333333
0000000142048471  49bc0f0f0f0f0f0f0f0f movabs   r12, 0xf0f0f0f0f0f0f0f
000000014204847b  0f1f440000           nop      dword ptr [rax + rax]
0000000142048480  488b8f98000000       mov      rcx, qword ptr [rdi + 0x98]
0000000142048487  8b4c1944             mov      ecx, dword ptr [rcx + rbx + 0x44]
000000014204848b  e830a0c0ff           call     0x141c524c0
0000000142048490  4c8bf8               mov      r15, rax
0000000142048493  4885c0               test     rax, rax
0000000142048496  7514                 jne      0x1420484ac
0000000142048498  488b8798000000       mov      rax, qword ptr [rdi + 0x98]
000000014204849f  c7441844ffffffff     mov      dword ptr [rax + rbx + 0x44], 0xffffffff
00000001420484a7  e95a010000           jmp      0x142048606
00000001420484ac  4c8d4c2424           lea      r9, [rsp + 0x24]
00000001420484b1  4c8d442428           lea      r8, [rsp + 0x28]
00000001420484b6  488d542440           lea      rdx, [rsp + 0x40]
00000001420484bb  488d4c2438           lea      rcx, [rsp + 0x38]
00000001420484c0  e8cb04fdff           call     0x142018990
00000001420484c5  448b442424           mov      r8d, dword ptr [rsp + 0x24]
00000001420484ca  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
00000001420484ce  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
00000001420484d6  488bea               mov      rbp, rdx
00000001420484d9  4823542440           and      rdx, qword ptr [rsp + 0x40]
00000001420484de  48236c2438           and      rbp, qword ptr [rsp + 0x38]
00000001420484e3  488bc2               mov      rax, rdx
00000001420484e6  48d1e8               shr      rax, 1
00000001420484e9  4823c6               and      rax, rsi
00000001420484ec  48d3ed               shr      rbp, cl
00000001420484ef  482bd0               sub      rdx, rax
00000001420484f2  488bc2               mov      rax, rdx
00000001420484f5  4923d5               and      rdx, r13
00000001420484f8  48c1e802             shr      rax, 2
00000001420484fc  4923c5               and      rax, r13
00000001420484ff  4803c2               add      rax, rdx
0000000142048502  488bc8               mov      rcx, rax
0000000142048505  48c1e904             shr      rcx, 4
0000000142048509  4803c8               add      rcx, rax
000000014204850c  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142048516  4923cc               and      rcx, r12
0000000142048519  480fafc8             imul     rcx, rax
000000014204851d  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
0000000142048526  48c1e938             shr      rcx, 0x38
000000014204852a  4803c8               add      rcx, rax
000000014204852d  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
0000000142048534  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142048538  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142048542  48c1ca38             ror      rdx, 0x38
0000000142048546  488d4c2430           lea      rcx, [rsp + 0x30]
000000014204854b  4803d0               add      rdx, rax
000000014204854e  488b054310b301       mov      rax, qword ptr [rip + 0x1b31043]
0000000142048555  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204855c  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142048566  4833d0               xor      rdx, rax
0000000142048569  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142048573  482bd0               sub      rdx, rax
0000000142048576  0fb60576fb7f01       movzx    eax, byte ptr [rip + 0x17ffb76]
000000014204857d  4833d0               xor      rdx, rax
0000000142048580  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142048585  e8b6ae4ffe           call     0x140543440
000000014204858a  660f1f440000         nop      word ptr [rax + rax]
0000000142048590  7c23                 jl       0x1420485b5
0000000142048592  86f6                 xchg     dh, dh
0000000142048594  7d18                 jge      0x1420485ae
0000000142048596  90                   nop      
0000000142048597  90                   nop      
0000000142048598  e85a350100           call     0x14205baf7
000000014204859d  0f31                 rdtsc    
000000014204859f  81c72e3c0716         add      edi, 0x16073c2e
00000001420485a5  80c13c               add      cl, 0x3c
00000001420485a8  77b1                 ja       0x14204855b
00000001420485aa  81c7dc3b7d12         add      edi, 0x127d3bdc
00000001420485b0  80eaee               sub      dl, 0xee
00000001420485b3  5a                   pop      rdx
00000001420485b4  e87c0f0000           call     0x142049535
00000001420485b9  7c35                 jl       0x1420485f0
00000001420485bb  83c6bc               add      esi, -0x44
00000001420485be  81c0c9657d07         add      eax, 0x77d65c9
00000001420485c4  80a4907c02716348     and      byte ptr [rax + rdx*4 + 0x6371027c], 0x48
00000001420485cc  8b442430             mov      eax, dword ptr [rsp + 0x30]
00000001420485d0  f7dd                 neg      ebp
00000001420485d2  488bc8               mov      rcx, rax
00000001420485d5  48c1e815             shr      rax, 0x15
00000001420485d9  48c1e12b             shl      rcx, 0x2b
00000001420485dd  480bc8               or       rcx, rax
00000001420485e0  4863c5               movsxd   rax, ebp
00000001420485e3  4823c8               and      rcx, rax
00000001420485e6  741e                 je       0x142048606
00000001420485e8  488b8938020000       mov      rcx, qword ptr [rcx + 0x238]
00000001420485ef  4885c9               test     rcx, rcx
00000001420485f2  7412                 je       0x142048606
00000001420485f4  0fb65752             movzx    edx, byte ptr [rdi + 0x52]
00000001420485f8  4533c9               xor      r9d, r9d
00000001420485fb  80e201               and      dl, 1
00000001420485fe  4533c0               xor      r8d, r8d
0000000142048601  e82a860800           call     0x1420d0c30
0000000142048606  41ffc6               inc      r14d
0000000142048609  4883c350             add      rbx, 0x50
000000014204860d  443bb7a0000000       cmp      r14d, dword ptr [rdi + 0xa0]
0000000142048614  0f8c66feffff         jl       0x142048480
000000014204861a  8b4750               mov      eax, dword ptr [rdi + 0x50]
000000014204861d  488d5fe0             lea      rbx, [rdi - 0x20]
0000000142048621  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142048626  25ff7ffeff           and      eax, 0xfffe7fff
000000014204862b  448b642420           mov      r12d, dword ptr [rsp + 0x20]
0000000142048630  4533ed               xor      r13d, r13d
0000000142048633  894750               mov      dword ptr [rdi + 0x50], eax
0000000142048636  eb1c                 jmp      0x142048654
0000000142048638  4032ed               xor      bpl, bpl
000000014204863b  8b4750               mov      eax, dword ptr [rdi + 0x50]
000000014204863e  488d5fe0             lea      rbx, [rdi - 0x20]
0000000142048642  25ff7ffeff           and      eax, 0xfffe7fff
0000000142048647  894750               mov      dword ptr [rdi + 0x50], eax
000000014204864a  4584ff               test     r15b, r15b
000000014204864d  751f                 jne      0x14204866e
000000014204864f  4084ed               test     bpl, bpl
0000000142048652  741a                 je       0x14204866e
0000000142048654  807f0900             cmp      byte ptr [rdi + 9], 0
0000000142048658  7507                 jne      0x142048661
000000014204865a  0fbae811             bts      eax, 0x11
000000014204865e  894750               mov      dword ptr [rdi + 0x50], eax
0000000142048661  ba04000000           mov      edx, 4
0000000142048666  488bce               mov      rcx, rsi
0000000142048669  e84277fbff           call     0x141fffdb0
000000014204866e  f6475040             test     byte ptr [rdi + 0x50], 0x40
0000000142048672  0f28b42470020000     movaps   xmm6, xmmword ptr [rsp + 0x270]
000000014204867a  4c8bbc2480020000     mov      r15, qword ptr [rsp + 0x280]
0000000142048682  4c8bb42488020000     mov      r14, qword ptr [rsp + 0x288]
000000014204868a  488bac24b0020000     mov      rbp, qword ptr [rsp + 0x2b0]
0000000142048692  7414                 je       0x1420486a8
0000000142048694  4585e4               test     r12d, r12d
0000000142048697  488d542450           lea      rdx, [rsp + 0x50]
000000014204869c  488bcb               mov      rcx, rbx
000000014204869f  490f44d5             cmove    rdx, r13
00000001420486a3  e8b81f0000           call     0x14204a660
00000001420486a8  f6475004             test     byte ptr [rdi + 0x50], 4
00000001420486ac  4c8bac2490020000     mov      r13, qword ptr [rsp + 0x290]
00000001420486b4  4c8ba42498020000     mov      r12, qword ptr [rsp + 0x298]
00000001420486bc  740b                 je       0x1420486c9
00000001420486be  488bd6               mov      rdx, rsi
00000001420486c1  488bcb               mov      rcx, rbx
00000001420486c4  e827390000           call     0x14204bff0
00000001420486c9  f6475042             test     byte ptr [rdi + 0x50], 0x42
00000001420486cd  488b9c24d8020000     mov      rbx, qword ptr [rsp + 0x2d8]
00000001420486d5  7408                 je       0x1420486df
00000001420486d7  488bce               mov      rcx, rsi
00000001420486da  e84177fbff           call     0x141fffe20
00000001420486df  488b4718             mov      rax, qword ptr [rdi + 0x18]
00000001420486e3  4885c0               test     rax, rax
00000001420486e6  750b                 jne      0x1420486f3
00000001420486e8  483987c8000000       cmp      qword ptr [rdi + 0xc8], rax
00000001420486ef  7508                 jne      0x1420486f9
00000001420486f1  eb20                 jmp      0x142048713
00000001420486f3  f6401c60             test     byte ptr [rax + 0x1c], 0x60
00000001420486f7  751a                 jne      0x142048713
00000001420486f9  48ba0000000000800000 movabs   rdx, 0x800000000000
0000000142048703  488bce               mov      rcx, rsi
0000000142048706  e8c53a58fe           call     0x1405cc1d0
000000014204870b  488bce               mov      rcx, rsi
000000014204870e  e80d77fbff           call     0x141fffe20
0000000142048713  48b80000000040000000 movabs   rax, 0x4000000000
000000014204871d  48858630020000       test     qword ptr [rsi + 0x230], rax
0000000142048724  751b                 jne      0x142048741
0000000142048726  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
000000014204872a  4885c9               test     rcx, rcx
000000014204872d  741f                 je       0x14204874e
000000014204872f  e80c890800           call     0x1420d1040
0000000142048734  84c0                 test     al, al
0000000142048736  7509                 jne      0x142048741
0000000142048738  f7475000000200       test     dword ptr [rdi + 0x50], 0x20000
000000014204873f  740d                 je       0x14204874e
0000000142048741  ba04000000           mov      edx, 4
0000000142048746  488bce               mov      rcx, rsi
0000000142048749  e86276fbff           call     0x141fffdb0
000000014204874e  488b542450           mov      rdx, qword ptr [rsp + 0x50]
0000000142048753  488bbc24a0020000     mov      rdi, qword ptr [rsp + 0x2a0]
000000014204875b  488bb424a8020000     mov      rsi, qword ptr [rsp + 0x2a8]
0000000142048763  4885d2               test     rdx, rdx
0000000142048766  7416                 je       0x14204877e
0000000142048768  f744245c00000080     test     dword ptr [rsp + 0x5c], 0x80000000
0000000142048770  750c                 jne      0x14204877e
0000000142048772  488d0d9f959b01       lea      rcx, [rip + 0x19b959f]
0000000142048779  e812fa52fe           call     0x140578190
000000014204877e  488b8c2460020000     mov      rcx, qword ptr [rsp + 0x260]
0000000142048786  4833cc               xor      rcx, rsp
0000000142048789  e8b2b56700           call     0x1426c3d40
000000014204878e  4881c4b8020000       add      rsp, 0x2b8
0000000142048795  c3                   ret      
