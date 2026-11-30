; 0x140655de0..0x140656746 linear .pdata disassembly
0000000140655de0  4c8bdc               mov      r11, rsp
0000000140655de3  55                   push     rbp
0000000140655de4  498dab98fbffff       lea      rbp, [r11 - 0x468]
0000000140655deb  4881ec60050000       sub      rsp, 0x560
0000000140655df2  488b0547014703       mov      rax, qword ptr [rip + 0x3470147]
0000000140655df9  4833c4               xor      rax, rsp
0000000140655dfc  48898520040000       mov      qword ptr [rbp + 0x420], rax
0000000140655e03  488b8590040000       mov      rax, qword ptr [rbp + 0x490]
0000000140655e0a  488d4db0             lea      rcx, [rbp - 0x50]
0000000140655e0e  49895b08             mov      qword ptr [r11 + 8], rbx
0000000140655e12  498973f0             mov      qword ptr [r11 - 0x10], rsi
0000000140655e16  488bb598040000       mov      rsi, qword ptr [rbp + 0x498]
0000000140655e1d  49897be8             mov      qword ptr [r11 - 0x18], rdi
0000000140655e21  498bf9               mov      rdi, r9
0000000140655e24  4d896bd8             mov      qword ptr [r11 - 0x28], r13
0000000140655e28  4c8bea               mov      r13, rdx
0000000140655e2b  4d8973d0             mov      qword ptr [r11 - 0x30], r14
0000000140655e2f  4d897bc8             mov      qword ptr [r11 - 0x38], r15
0000000140655e33  4c8db8d0000000       lea      r15, [rax + 0xd0]
0000000140655e3a  4c894c2460           mov      qword ptr [rsp + 0x60], r9
0000000140655e3f  4c894580             mov      qword ptr [rbp - 0x80], r8
0000000140655e43  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000140655e48  e8f3aefcff           call     0x140620d40
0000000140655e4d  448b4618             mov      r8d, dword ptr [rsi + 0x18]
0000000140655e51  8b461c               mov      eax, dword ptr [rsi + 0x1c]
0000000140655e54  413bc0               cmp      eax, r8d
0000000140655e57  720b                 jb       0x140655e64
0000000140655e59  4532f6               xor      r14b, r14b
0000000140655e5c  33db                 xor      ebx, ebx
0000000140655e5e  895c2434             mov      dword ptr [rsp + 0x34], ebx
0000000140655e62  eb51                 jmp      0x140655eb5
0000000140655e64  4c8b7608             mov      r14, qword ptr [rsi + 8]
0000000140655e68  8d5001               lea      edx, [rax + 1]
0000000140655e6b  8bc8                 mov      ecx, eax
0000000140655e6d  89561c               mov      dword ptr [rsi + 0x1c], edx
0000000140655e70  c1ea06               shr      edx, 6
0000000140655e73  49d3ee               shr      r14, cl
0000000140655e76  c1e806               shr      eax, 6
0000000140655e79  3bc2                 cmp      eax, edx
0000000140655e7b  7416                 je       0x140655e93
0000000140655e7d  418d403f             lea      eax, [r8 + 0x3f]
0000000140655e81  c1e806               shr      eax, 6
0000000140655e84  3bd0                 cmp      edx, eax
0000000140655e86  730b                 jae      0x140655e93
0000000140655e88  488b06               mov      rax, qword ptr [rsi]
0000000140655e8b  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140655e8f  48894e08             mov      qword ptr [rsi + 8], rcx
0000000140655e93  bb00000000           mov      ebx, 0
0000000140655e98  895c2434             mov      dword ptr [rsp + 0x34], ebx
0000000140655e9c  4180e601             and      r14b, 1
0000000140655ea0  7413                 je       0x140655eb5
0000000140655ea2  4533c9               xor      r9d, r9d
0000000140655ea5  488d542434           lea      rdx, [rsp + 0x34]
0000000140655eaa  4d8bc7               mov      r8, r15
0000000140655ead  488bce               mov      rcx, rsi
0000000140655eb0  e8fb716500           call     0x140cad0b0
0000000140655eb5  410fb65508           movzx    edx, byte ptr [r13 + 8]
0000000140655eba  4d8d450c             lea      r8, [r13 + 0xc]
0000000140655ebe  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140655ec3  e8c816f1ff           call     0x140567590
0000000140655ec8  498b4d18             mov      rcx, qword ptr [r13 + 0x18]
0000000140655ecc  48b872c09b0b3501cc73 movabs   rax, 0x73cc01350b9bc072
0000000140655ed6  448b07               mov      r8d, dword ptr [rdi]
0000000140655ed9  4833c8               xor      rcx, rax
0000000140655edc  48b8d35b4c36bd4d4e70 movabs   rax, 0x704e4dbd364c5bd3
0000000140655ee6  48ba0c6c111d537a3118 movabs   rdx, 0x18317a531d116c0c
0000000140655ef0  4803c8               add      rcx, rax
0000000140655ef3  418bc0               mov      eax, r8d
0000000140655ef6  25ff0f0000           and      eax, 0xfff
0000000140655efb  48c1c926             ror      rcx, 0x26
0000000140655eff  48c1e004             shl      rax, 4
0000000140655f03  4803d0               add      rdx, rax
0000000140655f06  8b440a08             mov      eax, dword ptr [rdx + rcx + 8]
0000000140655f0a  85c0                 test     eax, eax
0000000140655f0c  7425                 je       0x140655f33
0000000140655f0e  488b0c0a             mov      rcx, qword ptr [rdx + rcx]
0000000140655f12  8d50ff               lea      edx, [rax - 1]
0000000140655f15  48c1e204             shl      rdx, 4
0000000140655f19  4803d1               add      rdx, rcx
0000000140655f1c  483bca               cmp      rcx, rdx
0000000140655f1f  7712                 ja       0x140655f33
0000000140655f21  443901               cmp      dword ptr [rcx], r8d
0000000140655f24  0f8404030000         je       0x14065622e
0000000140655f2a  4883c110             add      rcx, 0x10
0000000140655f2e  483bca               cmp      rcx, rdx
0000000140655f31  76ee                 jbe      0x140655f21
0000000140655f33  4c8bfb               mov      r15, rbx
0000000140655f36  807c245000           cmp      byte ptr [rsp + 0x50], 0
0000000140655f3b  7419                 je       0x140655f56
0000000140655f3d  488b542458           mov      rdx, qword ptr [rsp + 0x58]
0000000140655f42  8bcb                 mov      ecx, ebx
0000000140655f44  8b02                 mov      eax, dword ptr [rdx]
0000000140655f46  90                   nop      
0000000140655f47  0500f0ffff           add      eax, 0xfffff000
0000000140655f4c  a900f0ffff           test     eax, 0xfffff000
0000000140655f51  0f45c8               cmovne   ecx, eax
0000000140655f54  870a                 xchg     dword ptr [rdx], ecx
0000000140655f56  48bf3333333333333333 movabs   rdi, 0x3333333333333333
0000000140655f60  4d85ff               test     r15, r15
0000000140655f63  0f84ce020000         je       0x140656237
0000000140655f69  4c8d4c2470           lea      r9, [rsp + 0x70]
0000000140655f6e  4c89a42448050000     mov      qword ptr [rsp + 0x548], r12
0000000140655f76  4c8d442474           lea      r8, [rsp + 0x74]
0000000140655f7b  488d5590             lea      rdx, [rbp - 0x70]
0000000140655f7f  488d4d88             lea      rcx, [rbp - 0x78]
0000000140655f83  e8f8536200           call     0x140c7b380
0000000140655f88  448b442470           mov      r8d, dword ptr [rsp + 0x70]
0000000140655f8d  8b4c2474             mov      ecx, dword ptr [rsp + 0x74]
0000000140655f91  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
0000000140655f99  4c8be2               mov      r12, rdx
0000000140655f9c  48235590             and      rdx, qword ptr [rbp - 0x70]
0000000140655fa0  4c236588             and      r12, qword ptr [rbp - 0x78]
0000000140655fa4  488bc2               mov      rax, rdx
0000000140655fa7  48d1e8               shr      rax, 1
0000000140655faa  49d3ec               shr      r12, cl
0000000140655fad  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140655fb7  4823c1               and      rax, rcx
0000000140655fba  482bd0               sub      rdx, rax
0000000140655fbd  488bc2               mov      rax, rdx
0000000140655fc0  4823d7               and      rdx, rdi
0000000140655fc3  48c1e802             shr      rax, 2
0000000140655fc7  4823c7               and      rax, rdi
0000000140655fca  4803c2               add      rax, rdx
0000000140655fcd  488bc8               mov      rcx, rax
0000000140655fd0  48c1e904             shr      rcx, 4
0000000140655fd4  4803c8               add      rcx, rax
0000000140655fd7  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140655fe1  4823c8               and      rcx, rax
0000000140655fe4  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140655fee  480fafc8             imul     rcx, rax
0000000140655ff2  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
0000000140655ffb  48c1e938             shr      rcx, 0x38
0000000140655fff  4803c8               add      rcx, rax
0000000140656002  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
0000000140656009  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014065600d  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140656017  48c1ca38             ror      rdx, 0x38
000000014065601b  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140656020  4803d0               add      rdx, rax
0000000140656023  488b056e355203       mov      rax, qword ptr [rip + 0x352356e]
000000014065602a  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140656031  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014065603b  4833d0               xor      rdx, rax
000000014065603e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140656048  482bd0               sub      rdx, rax
000000014065604b  0fb605a1201f03       movzx    eax, byte ptr [rip + 0x31f20a1]
0000000140656052  4833d0               xor      rdx, rax
0000000140656055  4889542438           mov      qword ptr [rsp + 0x38], rdx
000000014065605a  e8e1d3eeff           call     0x140543440
000000014065605f  90                   nop      
0000000140656060  f8                   clc      
0000000140656061  8ac9                 mov      cl, cl
0000000140656063  7311                 jae      0x140656076
0000000140656065  90                   nop      
0000000140656066  90                   nop      
0000000140656067  80c6c4               add      dh, 0xc4
000000014065606a  0f8f78d50000         jg       0x1406635e8
0000000140656070  5c                   pop      rsp
0000000140656071  80c27a               add      dl, 0x7a
0000000140656074  81e990731932         sub      ecx, 0x32197390
000000014065607a  80c13b               add      cl, 0x3b
000000014065607d  81e9ce62c9b2         sub      ecx, 0xb2c962ce
0000000140656083  68e55339ff           push     -0xc6ac1b
0000000140656088  81ebea672f4d         sub      ebx, 0x4d2f67ea
000000014065608e  80ea89               sub      dl, 0x89
0000000140656091  e873070000           call     0x140656809
0000000140656096  4c6ba0b482488b44     imul     r12, qword ptr [rax - 0x74b77d4c], 0x44
000000014065609e  2438                 and      al, 0x38
00000001406560a0  4c8d4c2430           lea      r9, [rsp + 0x30]
00000001406560a5  488bf8               mov      rdi, rax
00000001406560a8  4c8d442438           lea      r8, [rsp + 0x38]
00000001406560ad  48c1e815             shr      rax, 0x15
00000001406560b1  488d542450           lea      rdx, [rsp + 0x50]
00000001406560b6  48c1e72b             shl      rdi, 0x2b
00000001406560ba  488d4da0             lea      rcx, [rbp - 0x60]
00000001406560be  480bf8               or       rdi, rax
00000001406560c1  41f7dc               neg      r12d
00000001406560c4  4963c4               movsxd   rax, r12d
00000001406560c7  4823f8               and      rdi, rax
00000001406560ca  e8414c5d00           call     0x140c2ad10
00000001406560cf  448b442430           mov      r8d, dword ptr [rsp + 0x30]
00000001406560d4  8b4c2438             mov      ecx, dword ptr [rsp + 0x38]
00000001406560d8  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
00000001406560e0  4c8be2               mov      r12, rdx
00000001406560e3  4823542450           and      rdx, qword ptr [rsp + 0x50]
00000001406560e8  4c2365a0             and      r12, qword ptr [rbp - 0x60]
00000001406560ec  488bc2               mov      rax, rdx
00000001406560ef  48d1e8               shr      rax, 1
00000001406560f2  49d3ec               shr      r12, cl
00000001406560f5  48b95555555555555555 movabs   rcx, 0x5555555555555555
00000001406560ff  4823c1               and      rax, rcx
0000000140656102  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014065610c  482bd0               sub      rdx, rax
000000014065610f  488bc2               mov      rax, rdx
0000000140656112  4823d1               and      rdx, rcx
0000000140656115  48c1e802             shr      rax, 2
0000000140656119  4823c1               and      rax, rcx
000000014065611c  4803c2               add      rax, rdx
000000014065611f  488bc8               mov      rcx, rax
0000000140656122  48c1e904             shr      rcx, 4
0000000140656126  4803c8               add      rcx, rax
0000000140656129  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140656133  4823c8               and      rcx, rax
0000000140656136  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140656140  480fafc8             imul     rcx, rax
0000000140656144  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
000000014065614d  48c1e938             shr      rcx, 0x38
0000000140656151  4803c8               add      rcx, rax
0000000140656154  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
000000014065615b  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014065615f  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140656169  48c1ca38             ror      rdx, 0x38
000000014065616d  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140656172  4803d0               add      rdx, rax
0000000140656175  488b051c345203       mov      rax, qword ptr [rip + 0x352341c]
000000014065617c  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140656183  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014065618d  4833d0               xor      rdx, rax
0000000140656190  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014065619a  482bd0               sub      rdx, rax
000000014065619d  0fb6054f1f1f03       movzx    eax, byte ptr [rip + 0x31f1f4f]
00000001406561a4  4833d0               xor      rdx, rax
00000001406561a7  4889542478           mov      qword ptr [rsp + 0x78], rdx
00000001406561ac  e88fd2eeff           call     0x140543440
00000001406561b1  7c34                 jl       0x1406561e7
00000001406561b3  8aed                 mov      ch, ch
00000001406561b5  7d35                 jge      0x1406561ec
00000001406561b7  90                   nop      
00000001406561b8  90                   nop      
00000001406561b9  80eff7               sub      bh, 0xf7
00000001406561bc  7c09                 jl       0x1406561c7
00000001406561be  80c2c5               add      dl, 0xc5
00000001406561c1  0f31                 rdtsc    
00000001406561c3  c6c264               mov      dl, 0x64
00000001406561c6  c6c399               mov      bl, 0x99
00000001406561c9  7ae6                 jp       0x1406561b1
00000001406561cb  7ffc                 jg       0x1406561c9
00000001406561cd  80efa6               sub      bh, 0xa6
00000001406561d0  83c7da               add      edi, -0x26
00000001406561d3  80eb07               sub      bl, 7
00000001406561d6  80e828               sub      al, 0x28
00000001406561d9  80c623               add      dh, 0x23
00000001406561dc  c6c6fb               mov      dh, 0xfb
00000001406561df  0f31                 rdtsc    
00000001406561e1  6a9b                 push     -0x65
00000001406561e3  81c799d07c03         add      edi, 0x37cd099
00000001406561e9  13a4cd488b4424       adc      esp, dword ptr [rbp + rcx*8 + 0x24448b48]
00000001406561f0  7841                 js       0x140656233
00000001406561f2  f7dc                 neg      esp
00000001406561f4  488bc8               mov      rcx, rax
00000001406561f7  48c1e815             shr      rax, 0x15
00000001406561fb  48c1e12b             shl      rcx, 0x2b
00000001406561ff  480bc8               or       rcx, rax
0000000140656202  4963c4               movsxd   rax, r12d
0000000140656205  4c8ba42448050000     mov      r12, qword ptr [rsp + 0x548]
000000014065620d  4823c8               and      rcx, rax
0000000140656210  7428                 je       0x14065623a
0000000140656212  e8e9415d00           call     0x140c2a400
0000000140656217  488b4d80             mov      rcx, qword ptr [rbp - 0x80]
000000014065621b  488bd8               mov      rbx, rax
000000014065621e  488b542460           mov      rdx, qword ptr [rsp + 0x60]
0000000140656223  4883c118             add      rcx, 0x18
0000000140656227  e864021800           call     0x1407d6490
000000014065622c  eb27                 jmp      0x140656255
000000014065622e  4c8b7908             mov      r15, qword ptr [rcx + 8]
0000000140656232  e9fffcffff           jmp      0x140655f36
0000000140656237  488bfb               mov      rdi, rbx
000000014065623a  488b4d80             mov      rcx, qword ptr [rbp - 0x80]
000000014065623e  488b542460           mov      rdx, qword ptr [rsp + 0x60]
0000000140656243  4883c118             add      rcx, 0x18
0000000140656247  e844021800           call     0x1407d6490
000000014065624c  4d85ff               test     r15, r15
000000014065624f  0f847c040000         je       0x1406566d1
0000000140656255  84c0                 test     al, al
0000000140656257  0f8574040000         jne      0x1406566d1
000000014065625d  41f6873c01000004     test     byte ptr [r15 + 0x13c], 4
0000000140656265  0f8566040000         jne      0x1406566d1
000000014065626b  4885ff               test     rdi, rdi
000000014065626e  0f845d040000         je       0x1406566d1
0000000140656274  4584f6               test     r14b, r14b
0000000140656277  742b                 je       0x1406562a4
0000000140656279  488b07               mov      rax, qword ptr [rdi]
000000014065627c  4533c0               xor      r8d, r8d
000000014065627f  8b542434             mov      edx, dword ptr [rsp + 0x34]
0000000140656283  488bcf               mov      rcx, rdi
0000000140656286  ff5058               call     qword ptr [rax + 0x58]
0000000140656289  488bd0               mov      rdx, rax
000000014065628c  4885c0               test     rax, rax
000000014065628f  0f843c040000         je       0x1406566d1
0000000140656295  8b442434             mov      eax, dword ptr [rsp + 0x34]
0000000140656299  394208               cmp      dword ptr [rdx + 8], eax
000000014065629c  0f852f040000         jne      0x1406566d1
00000001406562a2  eb07                 jmp      0x1406562ab
00000001406562a4  488d1565c55a03       lea      rdx, [rip + 0x35ac565]
00000001406562ab  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
00000001406562b0  488d4db0             lea      rcx, [rbp - 0x50]
00000001406562b4  c644242800           mov      byte ptr [rsp + 0x28], 0
00000001406562b9  4d8bcd               mov      r9, r13
00000001406562bc  4c8bc6               mov      r8, rsi
00000001406562bf  498d86d0000000       lea      rax, [r14 + 0xd0]
00000001406562c6  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001406562cb  e8f0c56400           call     0x140ca28c0
00000001406562d0  f20f1005c0189302     movsd    xmm0, qword ptr [rip + 0x29318c0]
00000001406562d8  8b75b8               mov      esi, dword ptr [rbp - 0x48]
00000001406562db  f20f11442448         movsd    qword ptr [rsp + 0x48], xmm0
00000001406562e1  488b4718             mov      rax, qword ptr [rdi + 0x18]
00000001406562e5  83b81404000000       cmp      dword ptr [rax + 0x414], 0
00000001406562ec  7e11                 jle      0x1406562ff
00000001406562ee  488bcf               mov      rcx, rdi
00000001406562f1  e8fad2ffff           call     0x1406535f0
00000001406562f6  397008               cmp      dword ptr [rax + 8], esi
00000001406562f9  0f83bf000000         jae      0x1406563be
00000001406562ff  85f6                 test     esi, esi
0000000140656301  7509                 jne      0x14065630c
0000000140656303  418b8e08010000       mov      ecx, dword ptr [r14 + 0x108]
000000014065630a  eb02                 jmp      0x14065630e
000000014065630c  8bce                 mov      ecx, esi
000000014065630e  e84db56100           call     0x140c71860
0000000140656313  f645b401             test     byte ptr [rbp - 0x4c], 1
0000000140656317  f20f11442448         movsd    qword ptr [rsp + 0x48], xmm0
000000014065631d  0f8489000000         je       0x1406563ac
0000000140656323  488d542440           lea      rdx, [rsp + 0x40]
0000000140656328  488bcf               mov      rcx, rdi
000000014065632b  e8304c6200           call     0x140c7af60
0000000140656330  84c0                 test     al, al
0000000140656332  7478                 je       0x1406563ac
0000000140656334  488bcf               mov      rcx, rdi
0000000140656337  e8b4d2ffff           call     0x1406535f0
000000014065633c  0f2805fd69c302       movaps   xmm0, xmmword ptr [rip + 0x2c369fd]
0000000140656343  488bf0               mov      rsi, rax
0000000140656346  8b45bc               mov      eax, dword ptr [rbp - 0x44]
0000000140656349  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
000000014065634e  39460c               cmp      dword ptr [rsi + 0xc], eax
0000000140656351  754b                 jne      0x14065639e
0000000140656353  488d55a0             lea      rdx, [rbp - 0x60]
0000000140656357  488d4db0             lea      rcx, [rbp - 0x50]
000000014065635b  e810836400           call     0x140c9e670
0000000140656360  488d542460           lea      rdx, [rsp + 0x60]
0000000140656365  488bce               mov      rcx, rsi
0000000140656368  4c8bf0               mov      r14, rax
000000014065636b  e800836400           call     0x140c9e670
0000000140656370  f20f10442448         movsd    xmm0, qword ptr [rsp + 0x48]
0000000140656376  0f57c9               xorps    xmm1, xmm1
0000000140656379  f20f5c442440         subsd    xmm0, qword ptr [rsp + 0x40]
000000014065637f  660f5ad0             cvtpd2ps xmm2, xmm0
0000000140656383  0f2fd1               comiss   xmm2, xmm1
0000000140656386  7616                 jbe      0x14065639e
0000000140656388  410f100e             movups   xmm1, xmmword ptr [r14]
000000014065638c  0f28c2               movaps   xmm0, xmm2
000000014065638f  0f5c08               subps    xmm1, xmmword ptr [rax]
0000000140656392  0fc6c000             shufps   xmm0, xmm0, 0
0000000140656396  0f5ec8               divps    xmm1, xmm0
0000000140656399  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
000000014065639e  488d542450           lea      rdx, [rsp + 0x50]
00000001406563a3  488d4db0             lea      rcx, [rbp - 0x50]
00000001406563a7  e894c36400           call     0x140ca2740
00000001406563ac  f20f10542448         movsd    xmm2, qword ptr [rsp + 0x48]
00000001406563b2  488d55b0             lea      rdx, [rbp - 0x50]
00000001406563b6  488bcf               mov      rcx, rdi
00000001406563b9  e872851a00           call     0x1407fe930
00000001406563be  4885db               test     rbx, rbx
00000001406563c1  0f8476010000         je       0x14065653d
00000001406563c7  4c8d4c2438           lea      r9, [rsp + 0x38]
00000001406563cc  4c8d442430           lea      r8, [rsp + 0x30]
00000001406563d1  488d542450           lea      rdx, [rsp + 0x50]
00000001406563d6  488d4c2440           lea      rcx, [rsp + 0x40]
00000001406563db  e8603a1300           call     0x140789e40
00000001406563e0  448b442438           mov      r8d, dword ptr [rsp + 0x38]
00000001406563e5  49be3333333333333333 movabs   r14, 0x3333333333333333
00000001406563ef  8b4c2430             mov      ecx, dword ptr [rsp + 0x30]
00000001406563f3  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
00000001406563fb  488bf2               mov      rsi, rdx
00000001406563fe  4823542450           and      rdx, qword ptr [rsp + 0x50]
0000000140656403  4823742440           and      rsi, qword ptr [rsp + 0x40]
0000000140656408  488bc2               mov      rax, rdx
000000014065640b  48d1e8               shr      rax, 1
000000014065640e  48d3ee               shr      rsi, cl
0000000140656411  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014065641b  4823c1               and      rax, rcx
000000014065641e  482bd0               sub      rdx, rax
0000000140656421  488bc2               mov      rax, rdx
0000000140656424  4923d6               and      rdx, r14
0000000140656427  48c1e802             shr      rax, 2
000000014065642b  4923c6               and      rax, r14
000000014065642e  4803c2               add      rax, rdx
0000000140656431  488bc8               mov      rcx, rax
0000000140656434  48c1e904             shr      rcx, 4
0000000140656438  4803c8               add      rcx, rax
000000014065643b  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140656445  4823c8               and      rcx, rax
0000000140656448  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140656452  480fafc8             imul     rcx, rax
0000000140656456  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014065645f  48c1e938             shr      rcx, 0x38
0000000140656463  4803c8               add      rcx, rax
0000000140656466  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014065646d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140656471  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014065647b  48c1ca38             ror      rdx, 0x38
000000014065647f  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140656484  4803d0               add      rdx, rax
0000000140656487  488b050a315203       mov      rax, qword ptr [rip + 0x352310a]
000000014065648e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140656495  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014065649f  4833d0               xor      rdx, rax
00000001406564a2  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
00000001406564ac  482bd0               sub      rdx, rax
00000001406564af  0fb6053d1c1f03       movzx    eax, byte ptr [rip + 0x31f1c3d]
00000001406564b6  4833d0               xor      rdx, rax
00000001406564b9  4889542460           mov      qword ptr [rsp + 0x60], rdx
00000001406564be  e87dcfeeff           call     0x140543440
00000001406564c3  80c800               or       al, 0
00000001406564c6  712a                 jno      0x1406564f2
00000001406564c8  90                   nop      
00000001406564c9  90                   nop      
00000001406564ca  80c05f               add      al, 0x5f
00000001406564cd  c6c185               mov      cl, 0x85
00000001406564d0  f6de                 neg      dh
00000001406564d2  c6c6ff               mov      dh, 0xff
00000001406564d5  e8a4550000           call     0x14065ba7e
00000001406564da  725c                 jb       0x140656538
00000001406564dc  83c642               add      esi, 0x42
00000001406564df  e8d8260100           call     0x140668bbc
00000001406564e4  0f8e7ae00100         jle      0x140674564
00000001406564ea  e8ecc40100           call     0x1406729db
00000001406564ef  54                   push     rsp
00000001406564f0  81ea8ac0eb08         sub      edx, 0x8ebc08a
00000001406564f6  80c6ad               add      dh, 0xad
00000001406564f9  4ef6bf47b9488b       idiv     byte ptr [rdi - 0x74b746b9]
0000000140656500  442460               and      al, 0x60
0000000140656503  f7de                 neg      esi
0000000140656505  488bc8               mov      rcx, rax
0000000140656508  48c1e815             shr      rax, 0x15
000000014065650c  48c1e12b             shl      rcx, 0x2b
0000000140656510  480bc8               or       rcx, rax
0000000140656513  4863c6               movsxd   rax, esi
0000000140656516  4823c8               and      rcx, rax
0000000140656519  742c                 je       0x140656547
000000014065651b  8b45b8               mov      eax, dword ptr [rbp - 0x48]
000000014065651e  3981e0040000         cmp      dword ptr [rcx + 0x4e0], eax
0000000140656524  7721                 ja       0x140656547
0000000140656526  ffc0                 inc      eax
0000000140656528  488d55b0             lea      rdx, [rbp - 0x50]
000000014065652c  8981e0040000         mov      dword ptr [rcx + 0x4e0], eax
0000000140656532  4883c170             add      rcx, 0x70
0000000140656536  e835c9ffff           call     0x140652e70
000000014065653b  eb0a                 jmp      0x140656547
000000014065653d  49be3333333333333333 movabs   r14, 0x3333333333333333
0000000140656547  4c8d4c2438           lea      r9, [rsp + 0x38]
000000014065654c  4c8d442430           lea      r8, [rsp + 0x30]
0000000140656551  488d542450           lea      rdx, [rsp + 0x50]
0000000140656556  488d4c2440           lea      rcx, [rsp + 0x40]
000000014065655b  e8e0036200           call     0x140c76940
0000000140656560  448b442438           mov      r8d, dword ptr [rsp + 0x38]
0000000140656565  8b4c2430             mov      ecx, dword ptr [rsp + 0x30]
0000000140656569  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
0000000140656571  488bf2               mov      rsi, rdx
0000000140656574  4823542450           and      rdx, qword ptr [rsp + 0x50]
0000000140656579  4823742440           and      rsi, qword ptr [rsp + 0x40]
000000014065657e  488bc2               mov      rax, rdx
0000000140656581  48d1e8               shr      rax, 1
0000000140656584  48d3ee               shr      rsi, cl
0000000140656587  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140656591  4823c1               and      rax, rcx
0000000140656594  482bd0               sub      rdx, rax
0000000140656597  488bc2               mov      rax, rdx
000000014065659a  4923d6               and      rdx, r14
000000014065659d  48c1e802             shr      rax, 2
00000001406565a1  4923c6               and      rax, r14
00000001406565a4  4803c2               add      rax, rdx
00000001406565a7  488bc8               mov      rcx, rax
00000001406565aa  48c1e904             shr      rcx, 4
00000001406565ae  4803c8               add      rcx, rax
00000001406565b1  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
00000001406565bb  4823c8               and      rcx, rax
00000001406565be  48b80101010101010101 movabs   rax, 0x101010101010101
00000001406565c8  480fafc8             imul     rcx, rax
00000001406565cc  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
00000001406565d5  48c1e938             shr      rcx, 0x38
00000001406565d9  4803c8               add      rcx, rax
00000001406565dc  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
00000001406565e3  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001406565e7  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
00000001406565f1  48c1ca38             ror      rdx, 0x38
00000001406565f5  488d4c2460           lea      rcx, [rsp + 0x60]
00000001406565fa  4803d0               add      rdx, rax
00000001406565fd  488b05942f5203       mov      rax, qword ptr [rip + 0x3522f94]
0000000140656604  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014065660b  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140656615  4833d0               xor      rdx, rax
0000000140656618  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140656622  482bd0               sub      rdx, rax
0000000140656625  0fb605c71a1f03       movzx    eax, byte ptr [rip + 0x31f1ac7]
000000014065662c  4833d0               xor      rdx, rax
000000014065662f  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000140656634  e807ceeeff           call     0x140543440
0000000140656639  0f1f8000000000       nop      dword ptr [rax]
0000000140656640  f9                   stc      
0000000140656641  c0ec00               shr      ah, 0
0000000140656644  7218                 jb       0x14065665e
0000000140656646  6690                 nop      
0000000140656648  6690                 nop      
000000014065664a  0f31                 rdtsc    
000000014065664c  e86ae50100           call     0x140674bbb
0000000140656651  68c2e3bdc8           push     -0x37421c3e
0000000140656656  80e8df               sub      al, 0xdf
0000000140656659  56                   push     rsi
000000014065665a  81c0ced5eb1b         add      eax, 0x1bebd5ce
0000000140656660  e814f70100           call     0x140675d79
0000000140656665  81c6ef88bb5b         add      esi, 0x5bbb88ef
000000014065666b  83c7c3               add      edi, -0x3d
000000014065666e  81eaf0a99a9b         sub      edx, 0x9b9aa9f0
0000000140656674  69b813ca47a0ae488b44 imul     edi, dword ptr [rax - 0x5fb835ed], 0x448b48ae
000000014065667e  2460                 and      al, 0x60
0000000140656680  f7de                 neg      esi
0000000140656682  488bd8               mov      rbx, rax
0000000140656685  48c1e815             shr      rax, 0x15
0000000140656689  48c1e32b             shl      rbx, 0x2b
000000014065668d  480bd8               or       rbx, rax
0000000140656690  4863c6               movsxd   rax, esi
0000000140656693  4823d8               and      rbx, rax
0000000140656696  7439                 je       0x1406566d1
0000000140656698  f20f10542448         movsd    xmm2, qword ptr [rsp + 0x48]
000000014065669e  0f57c0               xorps    xmm0, xmm0
00000001406566a1  660f2fd0             comisd   xmm2, xmm0
00000001406566a5  731e                 jae      0x1406566c5
00000001406566a7  488d542448           lea      rdx, [rsp + 0x48]
00000001406566ac  488bcf               mov      rcx, rdi
00000001406566af  e8ac486200           call     0x140c7af60
00000001406566b4  0fb6c0               movzx    eax, al
00000001406566b7  660f6ed0             movd     xmm2, eax
00000001406566bb  f30fe6d2             cvtdq2pd xmm2, xmm2
00000001406566bf  f20f11542448         movsd    qword ptr [rsp + 0x48], xmm2
00000001406566c5  488d55b0             lea      rdx, [rbp - 0x50]
00000001406566c9  488bcb               mov      rcx, rbx
00000001406566cc  e84ff86100           call     0x140c75f20
00000001406566d1  488d8d60010000       lea      rcx, [rbp + 0x160]
00000001406566d8  e803a8fcff           call     0x140620ee0
00000001406566dd  488b9518010000       mov      rdx, qword ptr [rbp + 0x118]
00000001406566e4  4c8bbc2430050000     mov      r15, qword ptr [rsp + 0x530]
00000001406566ec  4c8bb42438050000     mov      r14, qword ptr [rsp + 0x538]
00000001406566f4  4c8bac2440050000     mov      r13, qword ptr [rsp + 0x540]
00000001406566fc  488bbc2450050000     mov      rdi, qword ptr [rsp + 0x550]
0000000140656704  488bb42458050000     mov      rsi, qword ptr [rsp + 0x558]
000000014065670c  488b9c2470050000     mov      rbx, qword ptr [rsp + 0x570]
0000000140656714  4885d2               test     rdx, rdx
0000000140656717  7415                 je       0x14065672e
0000000140656719  83bd2401000000       cmp      dword ptr [rbp + 0x124], 0
0000000140656720  7c0c                 jl       0x14065672e
0000000140656722  488d0defb53a03       lea      rcx, [rip + 0x33ab5ef]
0000000140656729  e8621af2ff           call     0x140578190
000000014065672e  488b8d20040000       mov      rcx, qword ptr [rbp + 0x420]
0000000140656735  4833cc               xor      rcx, rsp
0000000140656738  e803d60602           call     0x1426c3d40
000000014065673d  4881c460050000       add      rsp, 0x560
0000000140656744  5d                   pop      rbp
0000000140656745  c3                   ret      
