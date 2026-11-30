; 0x140ca61a0..0x140ca6604 linear .pdata disassembly
0000000140ca61a0  488bc4               mov      rax, rsp
0000000140ca61a3  55                   push     rbp
0000000140ca61a4  57                   push     rdi
0000000140ca61a5  488da848ffffff       lea      rbp, [rax - 0xb8]
0000000140ca61ac  4881eca8010000       sub      rsp, 0x1a8
0000000140ca61b3  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000140ca61b8  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000140ca61bd  488b057cfde102       mov      rax, qword ptr [rip + 0x2e1fd7c]
0000000140ca61c4  4833c4               xor      rax, rsp
0000000140ca61c7  48894550             mov      qword ptr [rbp + 0x50], rax
0000000140ca61cb  80b9741a000000       cmp      byte ptr [rcx + 0x1a74], 0
0000000140ca61d2  440f28c2             movaps   xmm8, xmm2
0000000140ca61d6  440f28c9             movaps   xmm9, xmm1
0000000140ca61da  488bf9               mov      rdi, rcx
0000000140ca61dd  0f85fd030000         jne      0x140ca65e0
0000000140ca61e3  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140ca61eb  0f84ef030000         je       0x140ca65e0
0000000140ca61f1  e82a0c0000           call     0x140ca6e20
0000000140ca61f6  440f2f0d52432e02     comiss   xmm9, dword ptr [rip + 0x22e4352]
0000000140ca61fe  0f82dc030000         jb       0x140ca65e0
0000000140ca6204  0f57c0               xorps    xmm0, xmm0
0000000140ca6207  440f2fc0             comiss   xmm8, xmm0
0000000140ca620b  0f82cf030000         jb       0x140ca65e0
0000000140ca6211  48899c24d0010000     mov      qword ptr [rsp + 0x1d0], rbx
0000000140ca6219  4c8d4c2424           lea      r9, [rsp + 0x24]
0000000140ca621e  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140ca6222  4c8d442428           lea      r8, [rsp + 0x28]
0000000140ca6227  4889b424d8010000     mov      qword ptr [rsp + 0x1d8], rsi
0000000140ca622f  488d542440           lea      rdx, [rsp + 0x40]
0000000140ca6234  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140ca623e  4c89b424a0010000     mov      qword ptr [rsp + 0x1a0], r14
0000000140ca6246  4803d8               add      rbx, rax
0000000140ca6249  0f29b42490010000     movaps   xmmword ptr [rsp + 0x190], xmm6
0000000140ca6251  48c1cb22             ror      rbx, 0x22
0000000140ca6255  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140ca625a  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca6264  0f29bc2480010000     movaps   xmmword ptr [rsp + 0x180], xmm7
0000000140ca626c  4833d8               xor      rbx, rax
0000000140ca626f  48c1cb2b             ror      rbx, 0x2b
0000000140ca6273  e808bd3501           call     0x142001f80
0000000140ca6278  448b442424           mov      r8d, dword ptr [rsp + 0x24]
0000000140ca627d  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
0000000140ca6281  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140ca6289  488bf2               mov      rsi, rdx
0000000140ca628c  4823542440           and      rdx, qword ptr [rsp + 0x40]
0000000140ca6291  4823742430           and      rsi, qword ptr [rsp + 0x30]
0000000140ca6296  488bc2               mov      rax, rdx
0000000140ca6299  48d1e8               shr      rax, 1
0000000140ca629c  48d3ee               shr      rsi, cl
0000000140ca629f  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140ca62a9  4823c1               and      rax, rcx
0000000140ca62ac  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140ca62b6  482bd0               sub      rdx, rax
0000000140ca62b9  488bc2               mov      rax, rdx
0000000140ca62bc  4823d1               and      rdx, rcx
0000000140ca62bf  48c1e802             shr      rax, 2
0000000140ca62c3  4823c1               and      rax, rcx
0000000140ca62c6  4803c2               add      rax, rdx
0000000140ca62c9  488bc8               mov      rcx, rax
0000000140ca62cc  48c1e904             shr      rcx, 4
0000000140ca62d0  4803c8               add      rcx, rax
0000000140ca62d3  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140ca62dd  4823c8               and      rcx, rax
0000000140ca62e0  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140ca62ea  480fafc8             imul     rcx, rax
0000000140ca62ee  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140ca62f7  48c1e938             shr      rcx, 0x38
0000000140ca62fb  4803c8               add      rcx, rax
0000000140ca62fe  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140ca6305  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140ca6309  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140ca6313  48c1ca38             ror      rdx, 0x38
0000000140ca6317  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140ca631c  4803d0               add      rdx, rax
0000000140ca631f  488b057232ed02       mov      rax, qword ptr [rip + 0x2ed3272]
0000000140ca6326  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140ca632d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140ca6337  4833d0               xor      rdx, rax
0000000140ca633a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140ca6344  482bd0               sub      rdx, rax
0000000140ca6347  0fb605a51dba02       movzx    eax, byte ptr [rip + 0x2ba1da5]
0000000140ca634e  4833d0               xor      rdx, rax
0000000140ca6351  4889542450           mov      qword ptr [rsp + 0x50], rdx
0000000140ca6356  e8e5d089ff           call     0x140543440
0000000140ca635b  0f1f440000           nop      dword ptr [rax + rax]
0000000140ca6360  7730                 ja       0x140ca6392
0000000140ca6362  c0fe00               sar      dh, 0
0000000140ca6365  7601                 jbe      0x140ca6368
0000000140ca6367  e876310000           call     0x140ca94e2
0000000140ca636c  6a80                 push     -0x80
0000000140ca636e  6a91                 push     -0x6f
0000000140ca6370  c7c741772642         mov      edi, 0x42267741
0000000140ca6376  e8f4170000           call     0x140ca7b6f
0000000140ca637b  80e9ba               sub      cl, 0xba
0000000140ca637e  f6dd                 neg      ch
0000000140ca6380  c7c1325e0467         mov      ecx, 0x67045e32
0000000140ca6386  58                   pop      rax
0000000140ca6387  c6c2b4               mov      dl, 0xb4
0000000140ca638a  80eb4a               sub      bl, 0x4a
0000000140ca638d  83c71a               add      edi, 0x1a
0000000140ca6390  0f8577df0000         jne      0x140cb430d
0000000140ca6396  83b074b8aa488b       xor      dword ptr [rax + 0x48aab874], 0xffffff8b
0000000140ca639d  8f                   .byte    0x8f
0000000140ca639e  d81a                 fcomp    dword ptr [rdx]
0000000140ca63a0  0000                 add      byte ptr [rax], al
0000000140ca63a2  e8196b0102           call     0x142cbcec0
0000000140ca63a7  f30f10b740040000     movss    xmm6, dword ptr [rdi + 0x440]
0000000140ca63af  488d542420           lea      rdx, [rsp + 0x20]
0000000140ca63b4  f30f59353cac2d02     mulss    xmm6, dword ptr [rip + 0x22dac3c]
0000000140ca63bc  0f28f8               movaps   xmm7, xmm0
0000000140ca63bf  488b8f40020000       mov      rcx, qword ptr [rdi + 0x240]
0000000140ca63c6  f30f5cb748040000     subss    xmm6, dword ptr [rdi + 0x448]
0000000140ca63ce  f30f11b7701a0000     movss    dword ptr [rdi + 0x1a70], xmm6
0000000140ca63d6  e825943801           call     0x14202f800
0000000140ca63db  0f280d6e692e02       movaps   xmm1, xmmword ptr [rip + 0x22e696e]
0000000140ca63e2  488d542460           lea      rdx, [rsp + 0x60]
0000000140ca63e7  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000140ca63ec  0f28c7               movaps   xmm0, xmm7
0000000140ca63ef  488bc8               mov      rcx, rax
0000000140ca63f2  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000140ca63f6  48c1e12b             shl      rcx, 0x2b
0000000140ca63fa  f30f58f0             addss    xmm6, xmm0
0000000140ca63fe  48c1e815             shr      rax, 0x15
0000000140ca6402  f7de                 neg      esi
0000000140ca6404  480bc8               or       rcx, rax
0000000140ca6407  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000140ca640c  0f28cf               movaps   xmm1, xmm7
0000000140ca640f  4863c6               movsxd   rax, esi
0000000140ca6412  4823c8               and      rcx, rax
0000000140ca6415  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
0000000140ca6419  f30f117c2460         movss    dword ptr [rsp + 0x60], xmm7
0000000140ca641f  bbffffffff           mov      ebx, 0xffffffff
0000000140ca6424  48894da8             mov      qword ptr [rbp - 0x58], rcx
0000000140ca6428  4533f6               xor      r14d, r14d
0000000140ca642b  0fb74c2420           movzx    ecx, word ptr [rsp + 0x20]
0000000140ca6430  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000140ca6434  f30f11742464         movss    dword ptr [rsp + 0x64], xmm6
0000000140ca643a  f30f114c2468         movss    dword ptr [rsp + 0x68], xmm1
0000000140ca6440  f30f117c246c         movss    dword ptr [rsp + 0x6c], xmm7
0000000140ca6446  48c7458400000000     mov      qword ptr [rbp - 0x7c], 0
0000000140ca644e  c7458c0000803f       mov      dword ptr [rbp - 0x74], 0x3f800000
0000000140ca6455  c745900000803f       mov      dword ptr [rbp - 0x70], 0x3f800000
0000000140ca645c  895d94               mov      dword ptr [rbp - 0x6c], ebx
0000000140ca645f  c7459a01000000       mov      dword ptr [rbp - 0x66], 1
0000000140ca6466  4c8975a0             mov      qword ptr [rbp - 0x60], r14
0000000140ca646a  c6459e01             mov      byte ptr [rbp - 0x62], 1
0000000140ca646e  c6458001             mov      byte ptr [rbp - 0x80], 1
0000000140ca6472  66c745980001         mov      word ptr [rbp - 0x68], 0x100
0000000140ca6478  e813d90102           call     0x142cc3d90
0000000140ca647d  440f2f05cf402e02     comiss   xmm8, dword ptr [rip + 0x22e40cf]
0000000140ca6485  488bb424d8010000     mov      rsi, qword ptr [rsp + 0x1d8]
0000000140ca648d  488987681a0000       mov      qword ptr [rdi + 0x1a68], rax
0000000140ca6494  0f28bc2480010000     movaps   xmm7, xmmword ptr [rsp + 0x180]
0000000140ca649c  767f                 jbe      0x140ca651d
0000000140ca649e  410f28f0             movaps   xmm6, xmm8
0000000140ca64a2  4489742440           mov      dword ptr [rsp + 0x40], r14d
0000000140ca64a7  f30f5935c1402e02     mulss    xmm6, dword ptr [rip + 0x22e40c1]
0000000140ca64af  488d4db0             lea      rcx, [rbp - 0x50]
0000000140ca64b3  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000140ca64b8  f3440f590537ab2d02   mulss    xmm8, dword ptr [rip + 0x22dab37]
0000000140ca64c1  4489742430           mov      dword ptr [rsp + 0x30], r14d
0000000140ca64c6  4c89742438           mov      qword ptr [rsp + 0x38], r14
0000000140ca64cb  e850dcffff           call     0x140ca4120
0000000140ca64d0  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140ca64d5  488d55b0             lea      rdx, [rbp - 0x50]
0000000140ca64d9  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000140ca64de  b98d000000           mov      ecx, 0x8d
0000000140ca64e3  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140ca64e7  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000140ca64eb  f3410f10c8           movss    xmm1, xmm8
0000000140ca64f0  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140ca64f4  f30f10c6             movss    xmm0, xmm6
0000000140ca64f8  66894d0e             mov      word ptr [rbp + 0xe], cx
0000000140ca64fc  488b8f681a0000       mov      rcx, qword ptr [rdi + 0x1a68]
0000000140ca6503  0f294d30             movaps   xmmword ptr [rbp + 0x30], xmm1
0000000140ca6507  f3440f114d40         movss    dword ptr [rbp + 0x40], xmm9
0000000140ca650d  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000140ca6511  c7450800200011       mov      dword ptr [rbp + 8], 0x11002000
0000000140ca6518  e988000000           jmp      0x140ca65a5
0000000140ca651d  660f6f05ab9d4602     movdqa   xmm0, xmmword ptr [rip + 0x2469dab]
0000000140ca6525  488d55b0             lea      rdx, [rbp - 0x50]
0000000140ca6529  660f6f0daf9d4602     movdqa   xmm1, xmmword ptr [rip + 0x2469daf]
0000000140ca6531  b900200000           mov      ecx, 0x2000
0000000140ca6536  66894d08             mov      word ptr [rbp + 8], cx
0000000140ca653a  b98d000000           mov      ecx, 0x8d
0000000140ca653f  66894d0e             mov      word ptr [rbp + 0xe], cx
0000000140ca6543  488bc8               mov      rcx, rax
0000000140ca6546  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000140ca654a  0f2805afe42d02       movaps   xmm0, xmmword ptr [rip + 0x22de4af]
0000000140ca6551  f3440f114d30         movss    dword ptr [rbp + 0x30], xmm9
0000000140ca6557  4c8975b0             mov      qword ptr [rbp - 0x50], r14
0000000140ca655b  48c745b80000c842     mov      qword ptr [rbp - 0x48], 0x42c80000
0000000140ca6563  66c745c00100         mov      word ptr [rbp - 0x40], 1
0000000140ca6569  48c745c4ffffffff     mov      qword ptr [rbp - 0x3c], 0xffffffffffffffff
0000000140ca6571  895dcc               mov      dword ptr [rbp - 0x34], ebx
0000000140ca6574  c7450a00110000       mov      dword ptr [rbp + 0xa], 0x1100
0000000140ca657b  c745dc0000803f       mov      dword ptr [rbp - 0x24], 0x3f800000
0000000140ca6582  0f294df0             movaps   xmmword ptr [rbp - 0x10], xmm1
0000000140ca6586  c7450000002041       mov      dword ptr [rbp], 0x41200000
0000000140ca658d  c745043333333f       mov      dword ptr [rbp + 4], 0x3f333333
0000000140ca6594  c745100000ffff       mov      dword ptr [rbp + 0x10], 0xffff0000
0000000140ca659b  66c745140001         mov      word ptr [rbp + 0x14], 0x100
0000000140ca65a1  44887517             mov      byte ptr [rbp + 0x17], r14b
0000000140ca65a5  833db07e4a0302       cmp      dword ptr [rip + 0x34a7eb0], 2
0000000140ca65ac  0f294520             movaps   xmmword ptr [rbp + 0x20], xmm0
0000000140ca65b0  0f954516             setne    byte ptr [rbp + 0x16]
0000000140ca65b4  c745d4000080bf       mov      dword ptr [rbp - 0x2c], 0xbf800000
0000000140ca65bb  448975d0             mov      dword ptr [rbp - 0x30], r14d
0000000140ca65bf  448975d8             mov      dword ptr [rbp - 0x28], r14d
0000000140ca65c3  e878d30002           call     0x142cb3940
0000000140ca65c8  4c8bb424a0010000     mov      r14, qword ptr [rsp + 0x1a0]
0000000140ca65d0  488b9c24d0010000     mov      rbx, qword ptr [rsp + 0x1d0]
0000000140ca65d8  0f28b42490010000     movaps   xmm6, xmmword ptr [rsp + 0x190]
0000000140ca65e0  488b4d50             mov      rcx, qword ptr [rbp + 0x50]
0000000140ca65e4  4833cc               xor      rcx, rsp
0000000140ca65e7  e854d7a101           call     0x1426c3d40
0000000140ca65ec  4c8d9c24a8010000     lea      r11, [rsp + 0x1a8]
0000000140ca65f4  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000140ca65f9  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000140ca65fe  498be3               mov      rsp, r11
0000000140ca6601  5f                   pop      rdi
0000000140ca6602  5d                   pop      rbp
0000000140ca6603  c3                   ret      
