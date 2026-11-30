; 0x14204f000..0x14204f7ca linear .pdata disassembly
000000014204f000  488bc4               mov      rax, rsp
000000014204f003  55                   push     rbp
000000014204f004  53                   push     rbx
000000014204f005  56                   push     rsi
000000014204f006  57                   push     rdi
000000014204f007  4154                 push     r12
000000014204f009  4156                 push     r14
000000014204f00b  4157                 push     r15
000000014204f00d  488d6c24b0           lea      rbp, [rsp - 0x50]
000000014204f012  4881ec50010000       sub      rsp, 0x150
000000014204f019  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204f01d  4d8bf1               mov      r14, r9
000000014204f020  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
000000014204f024  4c8d8d90000000       lea      r9, [rbp + 0x90]
000000014204f02b  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
000000014204f02f  4d8bf8               mov      r15, r8
000000014204f032  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
000000014204f037  4c8d8598000000       lea      r8, [rbp + 0x98]
000000014204f03e  440f294888           movaps   xmmword ptr [rax - 0x78], xmm9
000000014204f043  4c8be2               mov      r12, rdx
000000014204f046  440f299078ffffff     movaps   xmmword ptr [rax - 0x88], xmm10
000000014204f04e  488d542420           lea      rdx, [rsp + 0x20]
000000014204f053  440f299868ffffff     movaps   xmmword ptr [rax - 0x98], xmm11
000000014204f05b  488bf1               mov      rsi, rcx
000000014204f05e  440f29a058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm12
000000014204f066  488d8da8000000       lea      rcx, [rbp + 0xa8]
000000014204f06d  440f29a848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm13
000000014204f075  440f29b038ffffff     movaps   xmmword ptr [rax - 0xc8], xmm14
000000014204f07d  440f29b828ffffff     movaps   xmmword ptr [rax - 0xd8], xmm15
000000014204f085  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204f08f  4803d8               add      rbx, rax
000000014204f092  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204f09c  48c1cb22             ror      rbx, 0x22
000000014204f0a0  4833d8               xor      rbx, rax
000000014204f0a3  48c1cb2b             ror      rbx, 0x2b
000000014204f0a7  e8d42efbff           call     0x142001f80
000000014204f0ac  448b8590000000       mov      r8d, dword ptr [rbp + 0x90]
000000014204f0b3  8b8d98000000         mov      ecx, dword ptr [rbp + 0x98]
000000014204f0b9  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204f0c1  488bfa               mov      rdi, rdx
000000014204f0c4  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204f0c9  4823bda8000000       and      rdi, qword ptr [rbp + 0xa8]
000000014204f0d0  488bc2               mov      rax, rdx
000000014204f0d3  48d1e8               shr      rax, 1
000000014204f0d6  48d3ef               shr      rdi, cl
000000014204f0d9  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204f0e3  4823c1               and      rax, rcx
000000014204f0e6  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204f0f0  482bd0               sub      rdx, rax
000000014204f0f3  488bc2               mov      rax, rdx
000000014204f0f6  4823d1               and      rdx, rcx
000000014204f0f9  48c1e802             shr      rax, 2
000000014204f0fd  4823c1               and      rax, rcx
000000014204f100  4803c2               add      rax, rdx
000000014204f103  488bc8               mov      rcx, rax
000000014204f106  48c1e904             shr      rcx, 4
000000014204f10a  4803c8               add      rcx, rax
000000014204f10d  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204f117  4823c8               and      rcx, rax
000000014204f11a  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204f124  480fafc8             imul     rcx, rax
000000014204f128  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204f131  48c1e938             shr      rcx, 0x38
000000014204f135  4803c8               add      rcx, rax
000000014204f138  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204f13f  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204f143  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204f14d  48c1ca38             ror      rdx, 0x38
000000014204f151  488d8da0000000       lea      rcx, [rbp + 0xa0]
000000014204f158  4803d0               add      rdx, rax
000000014204f15b  488b0536a4b201       mov      rax, qword ptr [rip + 0x1b2a436]
000000014204f162  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204f169  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204f173  4833d0               xor      rdx, rax
000000014204f176  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204f180  482bd0               sub      rdx, rax
000000014204f183  0fb605698f7f01       movzx    eax, byte ptr [rip + 0x17f8f69]
000000014204f18a  4833d0               xor      rdx, rax
000000014204f18d  488995a0000000       mov      qword ptr [rbp + 0xa0], rdx
000000014204f194  e8a7424ffe           call     0x140543440
000000014204f199  0f1f8000000000       nop      dword ptr [rax]
000000014204f1a0  7b39                 jnp      0x14204f1db
000000014204f1a2  8adb                 mov      bl, bl
000000014204f1a4  7a17                 jp       0x14204f1bd
000000014204f1a6  81e8ff4b0a8d         sub      eax, 0x8d0a4bff
000000014204f1ac  e8724f0100           call     0x142064123
000000014204f1b1  83c21b               add      edx, 0x1b
000000014204f1b4  80c019               add      al, 0x19
000000014204f1b7  51                   push     rcx
000000014204f1b8  80eaa6               sub      dl, 0xa6
000000014204f1bb  0f8deb110000         jge      0x1420503ac
000000014204f1c1  83c0c1               add      eax, -0x3f
000000014204f1c4  80c270               add      dl, 0x70
000000014204f1c7  78c7                 js       0x14204f190
000000014204f1c9  80eafe               sub      dl, 0xfe
000000014204f1cc  83c23f               add      edx, 0x3f
000000014204f1cf  e87a090100           call     0x14205fb4e
000000014204f1d4  c7c1eb4a83a2         mov      ecx, 0xa2834aeb
000000014204f1da  bc488b85a0           mov      esp, 0xa0858b48
000000014204f1df  0000                 add      byte ptr [rax], al
000000014204f1e1  00f7                 add      bh, dh
000000014204f1e3  df488b               fisttp   word ptr [rax - 0x75]
000000014204f1e6  d848c1               fmul     dword ptr [rax - 0x3f]
000000014204f1e9  e81548c1e3           call     0x125c63a03
000000014204f1ee  2b480b               sub      ecx, dword ptr [rax + 0xb]
000000014204f1f1  d84863               fmul     dword ptr [rax + 0x63]
000000014204f1f4  c7                   .byte    0xc7
000000014204f1f5  4823d8               and      rbx, rax
000000014204f1f8  4883bb9802000000     cmp      qword ptr [rbx + 0x298], 0
000000014204f200  0f842a020000         je       0x14204f430
000000014204f206  488d542440           lea      rdx, [rsp + 0x40]
000000014204f20b  488bcb               mov      rcx, rbx
000000014204f20e  e87db9faff           call     0x141ffab90
000000014204f213  0f10b3d0000000       movups   xmm6, xmmword ptr [rbx + 0xd0]
000000014204f21a  f3440f105c244c       movss    xmm11, dword ptr [rsp + 0x4c]
000000014204f221  0f28c6               movaps   xmm0, xmm6
000000014204f224  440f10abf0000000     movups   xmm13, xmmword ptr [rbx + 0xf0]
000000014204f22c  440f28c6             movaps   xmm8, xmm6
000000014204f230  f3440f10642440       movss    xmm12, dword ptr [rsp + 0x40]
000000014204f237  0f28ee               movaps   xmm5, xmm6
000000014204f23a  f3440f104c2444       movss    xmm9, dword ptr [rsp + 0x44]
000000014204f241  410f28dc             movaps   xmm3, xmm12
000000014204f245  f3440f10542448       movss    xmm10, dword ptr [rsp + 0x48]
000000014204f24c  410f28fc             movaps   xmm7, xmm12
000000014204f250  0fc6c6d2             shufps   xmm0, xmm6, 0xd2
000000014204f254  410f28e5             movaps   xmm4, xmm13
000000014204f258  440fc6c6ff           shufps   xmm8, xmm6, 0xff
000000014204f25d  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
000000014204f261  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
000000014204f266  f3410f10d9           movss    xmm3, xmm9
000000014204f26b  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
000000014204f26f  f3450f10e1           movss    xmm12, xmm9
000000014204f274  f3410f10f9           movss    xmm7, xmm9
000000014204f279  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
000000014204f27d  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
000000014204f282  f3410f10da           movss    xmm3, xmm10
000000014204f287  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
000000014204f28b  f3450f10e2           movss    xmm12, xmm10
000000014204f290  f3410f10fa           movss    xmm7, xmm10
000000014204f295  0fc6db27             shufps   xmm3, xmm3, 0x27
000000014204f299  450fc6e427           shufps   xmm12, xmm12, 0x27
000000014204f29e  f3410f10db           movss    xmm3, xmm11
000000014204f2a3  0fc6db39             shufps   xmm3, xmm3, 0x39
000000014204f2a7  f3450f10e3           movss    xmm12, xmm11
000000014204f2ac  0f59eb               mulps    xmm5, xmm3
000000014204f2af  0f28d3               movaps   xmm2, xmm3
000000014204f2b2  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
000000014204f2b6  0f28cb               movaps   xmm1, xmm3
000000014204f2b9  0f59d0               mulps    xmm2, xmm0
000000014204f2bc  0f28c6               movaps   xmm0, xmm6
000000014204f2bf  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
000000014204f2c3  0fc6cbd2             shufps   xmm1, xmm3, 0xd2
000000014204f2c7  0f59c8               mulps    xmm1, xmm0
000000014204f2ca  410f28c0             movaps   xmm0, xmm8
000000014204f2ce  0f59c3               mulps    xmm0, xmm3
000000014204f2d1  450fc6e439           shufps   xmm12, xmm12, 0x39
000000014204f2d6  0f5cd1               subps    xmm2, xmm1
000000014204f2d9  0fc6ff27             shufps   xmm7, xmm7, 0x27
000000014204f2dd  0f28cd               movaps   xmm1, xmm5
000000014204f2e0  410fc6e5d2           shufps   xmm4, xmm13, 0xd2
000000014204f2e5  0fc6cd55             shufps   xmm1, xmm5, 0x55
000000014204f2e9  f3410f10fb           movss    xmm7, xmm11
000000014204f2ee  0fc6ff00             shufps   xmm7, xmm7, 0
000000014204f2f2  0f59f7               mulps    xmm6, xmm7
000000014204f2f5  440f59c7             mulps    xmm8, xmm7
000000014204f2f9  0f58c6               addps    xmm0, xmm6
000000014204f2fc  0f2835edb69c01       movaps   xmm6, xmmword ptr [rip + 0x19cb6ed]
000000014204f303  0f58d0               addps    xmm2, xmm0
000000014204f306  0f28c5               movaps   xmm0, xmm5
000000014204f309  0fc6c500             shufps   xmm0, xmm5, 0
000000014204f30d  0f58c8               addps    xmm1, xmm0
000000014204f310  0fc6edaa             shufps   xmm5, xmm5, 0xaa
000000014204f314  410f28c5             movaps   xmm0, xmm13
000000014204f318  410fc6c5c9           shufps   xmm0, xmm13, 0xc9
000000014204f31d  0f55f2               andnps   xmm6, xmm2
000000014204f320  0f58cd               addps    xmm1, xmm5
000000014204f323  410f28ec             movaps   xmm5, xmm12
000000014204f327  410fc6ecd2           shufps   xmm5, xmm12, 0xd2
000000014204f32c  0f59c5               mulps    xmm0, xmm5
000000014204f32f  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
000000014204f334  410f59e4             mulps    xmm4, xmm12
000000014204f338  440f5cc1             subps    xmm8, xmm1
000000014204f33c  440f5405acb69c01     andps    xmm8, xmmword ptr [rip + 0x19cb6ac]
000000014204f344  0f5ce0               subps    xmm4, xmm0
000000014204f347  410f56f0             orps     xmm6, xmm8
000000014204f34b  410f28c3             movaps   xmm0, xmm11
000000014204f34f  0fc6c000             shufps   xmm0, xmm0, 0
000000014204f353  0f28d6               movaps   xmm2, xmm6
000000014204f356  410f59c5             mulps    xmm0, xmm13
000000014204f35a  0f58d6               addps    xmm2, xmm6
000000014204f35d  0f58e0               addps    xmm4, xmm0
000000014204f360  440f2835c8b69c01     movaps   xmm14, xmmword ptr [rip + 0x19cb6c8]
000000014204f368  0f28c6               movaps   xmm0, xmm6
000000014204f36b  0f283daeb69c01       movaps   xmm7, xmmword ptr [rip + 0x19cb6ae]
000000014204f372  0f28da               movaps   xmm3, xmm2
000000014204f375  440f283d93b69c01     movaps   xmm15, xmmword ptr [rip + 0x19cb693]
000000014204f37d  0f28ca               movaps   xmm1, xmm2
000000014204f380  0fc6c641             shufps   xmm0, xmm6, 0x41
000000014204f384  440f28d4             movaps   xmm10, xmm4
000000014204f388  440fc6d4d2           shufps   xmm10, xmm4, 0xd2
000000014204f38d  0fc6ca1a             shufps   xmm1, xmm2, 0x1a
000000014204f391  450f59d4             mulps    xmm10, xmm12
000000014204f395  0fc6daa5             shufps   xmm3, xmm2, 0xa5
000000014204f399  0f59d8               mulps    xmm3, xmm0
000000014204f39c  0f28c6               movaps   xmm0, xmm6
000000014204f39f  0fc6c6fe             shufps   xmm0, xmm6, 0xfe
000000014204f3a3  0f59c8               mulps    xmm1, xmm0
000000014204f3a6  0fc6f600             shufps   xmm6, xmm6, 0
000000014204f3aa  440f28db             movaps   xmm11, xmm3
000000014204f3ae  450f57df             xorps    xmm11, xmm15
000000014204f3b2  0fc6d200             shufps   xmm2, xmm2, 0
000000014204f3b6  0f59d6               mulps    xmm2, xmm6
000000014204f3b9  0f28f3               movaps   xmm6, xmm3
000000014204f3bc  0f28c1               movaps   xmm0, xmm1
000000014204f3bf  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
000000014204f3c3  0fc6c131             shufps   xmm0, xmm1, 0x31
000000014204f3c7  410f57c6             xorps    xmm0, xmm14
000000014204f3cb  0f59e5               mulps    xmm4, xmm5
000000014204f3ce  0fc6f20d             shufps   xmm6, xmm2, 0xd
000000014204f3d2  0fc6f618             shufps   xmm6, xmm6, 0x18
000000014204f3d6  0f57f7               xorps    xmm6, xmm7
000000014204f3d9  0f5cf0               subps    xmm6, xmm0
000000014204f3dc  0f28c1               movaps   xmm0, xmm1
000000014204f3df  0f57c7               xorps    xmm0, xmm7
000000014204f3e2  0fc6cb0e             shufps   xmm1, xmm3, 0xe
000000014204f3e6  440f5cd8             subps    xmm11, xmm0
000000014204f3ea  410f57cf             xorps    xmm1, xmm15
000000014204f3ee  440f5cd4             subps    xmm10, xmm4
000000014204f3f2  0f28c3               movaps   xmm0, xmm3
000000014204f3f5  0fc6c20e             shufps   xmm0, xmm2, 0xe
000000014204f3f9  0f5835d0d92301       addps    xmm6, xmmword ptr [rip + 0x123d9d0]
000000014204f400  410f57c6             xorps    xmm0, xmm14
000000014204f404  440f581db4d92301     addps    xmm11, xmmword ptr [rip + 0x123d9b4]
000000014204f40c  440f59156cd92301     mulps    xmm10, xmmword ptr [rip + 0x123d96c]
000000014204f414  0f5cc1               subps    xmm0, xmm1
000000014204f417  0f5805c2d92301       addps    xmm0, xmmword ptr [rip + 0x123d9c2]
000000014204f41e  450f58d5             addps    xmm10, xmm13
000000014204f422  440f59542450         mulps    xmm10, xmmword ptr [rsp + 0x50]
000000014204f428  440f58542460         addps    xmm10, xmmword ptr [rsp + 0x60]
000000014204f42e  eb2f                 jmp      0x14204f45f
000000014204f430  440f109390000000     movups   xmm10, xmmword ptr [rbx + 0x90]
000000014204f438  0f107370             movups   xmm6, xmmword ptr [rbx + 0x70]
000000014204f43c  440f105b60           movups   xmm11, xmmword ptr [rbx + 0x60]
000000014204f441  0f108380000000       movups   xmm0, xmmword ptr [rbx + 0x80]
000000014204f448  440f283dc0b59c01     movaps   xmm15, xmmword ptr [rip + 0x19cb5c0]
000000014204f450  0f283dc9b59c01       movaps   xmm7, xmmword ptr [rip + 0x19cb5c9]
000000014204f457  440f2835d1b59c01     movaps   xmm14, xmmword ptr [rip + 0x19cb5d1]
000000014204f45f  410f100f             movups   xmm1, xmmword ptr [r15]
000000014204f463  450f28c3             movaps   xmm8, xmm11
000000014204f467  440f5715e1d82301     xorps    xmm10, xmmword ptr [rip + 0x123d8e1]
000000014204f46f  0f28d9               movaps   xmm3, xmm1
000000014204f472  0f58d9               addps    xmm3, xmm1
000000014204f475  440fc6c600           shufps   xmm8, xmm6, 0
000000014204f47a  440fc6c008           shufps   xmm8, xmm0, 8
000000014204f47f  0f28d1               movaps   xmm2, xmm1
000000014204f482  0fc6d1fe             shufps   xmm2, xmm1, 0xfe
000000014204f486  450f28cb             movaps   xmm9, xmm11
000000014204f48a  440fc6ce55           shufps   xmm9, xmm6, 0x55
000000014204f48f  440fc6c858           shufps   xmm9, xmm0, 0x58
000000014204f494  440fc6deaa           shufps   xmm11, xmm6, 0xaa
000000014204f499  0f28e3               movaps   xmm4, xmm3
000000014204f49c  440fc6d8a8           shufps   xmm11, xmm0, 0xa8
000000014204f4a1  0f28c1               movaps   xmm0, xmm1
000000014204f4a4  0fc6c141             shufps   xmm0, xmm1, 0x41
000000014204f4a8  0fc6c900             shufps   xmm1, xmm1, 0
000000014204f4ac  0fc6e3a5             shufps   xmm4, xmm3, 0xa5
000000014204f4b0  0f59e0               mulps    xmm4, xmm0
000000014204f4b3  0f28c3               movaps   xmm0, xmm3
000000014204f4b6  0fc6c31a             shufps   xmm0, xmm3, 0x1a
000000014204f4ba  0f59d0               mulps    xmm2, xmm0
000000014204f4bd  0fc6db00             shufps   xmm3, xmm3, 0
000000014204f4c1  0f28ec               movaps   xmm5, xmm4
000000014204f4c4  0f59d9               mulps    xmm3, xmm1
000000014204f4c7  410f57ef             xorps    xmm5, xmm15
000000014204f4cb  0f28c2               movaps   xmm0, xmm2
000000014204f4ce  0f28f4               movaps   xmm6, xmm4
000000014204f4d1  0f57c7               xorps    xmm0, xmm7
000000014204f4d4  0f5ce8               subps    xmm5, xmm0
000000014204f4d7  0f28c2               movaps   xmm0, xmm2
000000014204f4da  0fc6c231             shufps   xmm0, xmm2, 0x31
000000014204f4de  410f57c6             xorps    xmm0, xmm14
000000014204f4e2  0fc6f30d             shufps   xmm6, xmm3, 0xd
000000014204f4e6  0fc6d40e             shufps   xmm2, xmm4, 0xe
000000014204f4ea  410f57d7             xorps    xmm2, xmm15
000000014204f4ee  0fc6f618             shufps   xmm6, xmm6, 0x18
000000014204f4f2  0f582dc7d82301       addps    xmm5, xmmword ptr [rip + 0x123d8c7]
000000014204f4f9  0f57f7               xorps    xmm6, xmm7
000000014204f4fc  0f28fc               movaps   xmm7, xmm4
000000014204f4ff  0f5cf0               subps    xmm6, xmm0
000000014204f502  0fc6fb0e             shufps   xmm7, xmm3, 0xe
000000014204f506  410f101c24           movups   xmm3, xmmword ptr [r12]
000000014204f50b  410f57fe             xorps    xmm7, xmm14
000000014204f50f  0f5cfa               subps    xmm7, xmm2
000000014204f512  0f28cd               movaps   xmm1, xmm5
000000014204f515  0f28c5               movaps   xmm0, xmm5
000000014204f518  0fc6cdaa             shufps   xmm1, xmm5, 0xaa
000000014204f51c  0f5835add82301       addps    xmm6, xmmword ptr [rip + 0x123d8ad]
000000014204f523  0fc6c555             shufps   xmm0, xmm5, 0x55
000000014204f527  0f583db2d82301       addps    xmm7, xmmword ptr [rip + 0x123d8b2]
000000014204f52e  410f59cb             mulps    xmm1, xmm11
000000014204f532  410f59c1             mulps    xmm0, xmm9
000000014204f536  0f28d6               movaps   xmm2, xmm6
000000014204f539  0fc6d6aa             shufps   xmm2, xmm6, 0xaa
000000014204f53d  410f59d3             mulps    xmm2, xmm11
000000014204f541  0f58c8               addps    xmm1, xmm0
000000014204f544  0fc6ed00             shufps   xmm5, xmm5, 0
000000014204f548  0f28c6               movaps   xmm0, xmm6
000000014204f54b  410f59e8             mulps    xmm5, xmm8
000000014204f54f  0fc6c655             shufps   xmm0, xmm6, 0x55
000000014204f553  410f59c1             mulps    xmm0, xmm9
000000014204f557  0f58cd               addps    xmm1, xmm5
000000014204f55a  0fc6f600             shufps   xmm6, xmm6, 0
000000014204f55e  410f59f0             mulps    xmm6, xmm8
000000014204f562  0f58d0               addps    xmm2, xmm0
000000014204f565  0f28c7               movaps   xmm0, xmm7
000000014204f568  0fc6c755             shufps   xmm0, xmm7, 0x55
000000014204f56c  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
000000014204f571  0f28cf               movaps   xmm1, xmm7
000000014204f574  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
000000014204f578  410f59cb             mulps    xmm1, xmm11
000000014204f57c  410f59c1             mulps    xmm0, xmm9
000000014204f580  0f58d6               addps    xmm2, xmm6
000000014204f583  0fc6ff00             shufps   xmm7, xmm7, 0
000000014204f587  410f59f8             mulps    xmm7, xmm8
000000014204f58b  0f58c8               addps    xmm1, xmm0
000000014204f58e  0f295580             movaps   xmmword ptr [rbp - 0x80], xmm2
000000014204f592  0f58cf               addps    xmm1, xmm7
000000014204f595  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
000000014204f599  488b4620             mov      rax, qword ptr [rsi + 0x20]
000000014204f59d  488d542470           lea      rdx, [rsp + 0x70]
000000014204f5a2  0f28cb               movaps   xmm1, xmm3
000000014204f5a5  488d4c2430           lea      rcx, [rsp + 0x30]
000000014204f5aa  0fc6cbaa             shufps   xmm1, xmm3, 0xaa
000000014204f5ae  410f28d2             movaps   xmm2, xmm10
000000014204f5b2  410fc6d255           shufps   xmm2, xmm10, 0x55
000000014204f5b7  410f28c2             movaps   xmm0, xmm10
000000014204f5bb  410fc6c200           shufps   xmm0, xmm10, 0
000000014204f5c0  410f59c0             mulps    xmm0, xmm8
000000014204f5c4  410f59d1             mulps    xmm2, xmm9
000000014204f5c8  450fc6d2aa           shufps   xmm10, xmm10, 0xaa
000000014204f5cd  410f58ca             addps    xmm1, xmm10
000000014204f5d1  0f58d0               addps    xmm2, xmm0
000000014204f5d4  0f28c3               movaps   xmm0, xmm3
000000014204f5d7  0fc6c300             shufps   xmm0, xmm3, 0
000000014204f5db  410f59c0             mulps    xmm0, xmm8
000000014204f5df  410f59cb             mulps    xmm1, xmm11
000000014204f5e3  0fc6db55             shufps   xmm3, xmm3, 0x55
000000014204f5e7  410f59d9             mulps    xmm3, xmm9
000000014204f5eb  0f58d1               addps    xmm2, xmm1
000000014204f5ee  0f58d0               addps    xmm2, xmm0
000000014204f5f1  0f58d3               addps    xmm2, xmm3
000000014204f5f4  0f2955a0             movaps   xmmword ptr [rbp - 0x60], xmm2
000000014204f5f8  440f104020           movups   xmm8, xmmword ptr [rax + 0x20]
000000014204f5fd  0f107040             movups   xmm6, xmmword ptr [rax + 0x40]
000000014204f601  0f107830             movups   xmm7, xmmword ptr [rax + 0x30]
000000014204f605  e85669c1ff           call     0x141c65f60
000000014204f60a  440f287da0           movaps   xmm15, xmmword ptr [rbp - 0x60]
000000014204f60f  410f28c0             movaps   xmm0, xmm8
000000014204f613  450f100e             movups   xmm9, xmmword ptr [r14]
000000014204f617  f3410f5cc7           subss    xmm0, xmm15
000000014204f61c  660f6f0dccb4f200     movdqa   xmm1, xmmword ptr [rip + 0xf2b4cc]
000000014204f624  450f28e7             movaps   xmm12, xmm15
000000014204f628  f30f10155021f300     movss    xmm2, dword ptr [rip + 0xf32150]
000000014204f630  450f28ef             movaps   xmm13, xmm15
000000014204f634  f3440f10b5b0000000   movss    xmm14, dword ptr [rbp + 0xb0]
000000014204f63d  450f28d1             movaps   xmm10, xmm9
000000014204f641  450f28d9             movaps   xmm11, xmm9
000000014204f645  450fc6e7aa           shufps   xmm12, xmm15, 0xaa
000000014204f64a  0f54c1               andps    xmm0, xmm1
000000014204f64d  450fc6ef55           shufps   xmm13, xmm15, 0x55
000000014204f652  0f2fc2               comiss   xmm0, xmm2
000000014204f655  450fc6d1aa           shufps   xmm10, xmm9, 0xaa
000000014204f65a  450fc6d955           shufps   xmm11, xmm9, 0x55
000000014204f65f  0f87d1000000         ja       0x14204f736
000000014204f665  410f28c0             movaps   xmm0, xmm8
000000014204f669  410fc6c055           shufps   xmm0, xmm8, 0x55
000000014204f66e  f3410f5cc5           subss    xmm0, xmm13
000000014204f673  0f54c1               andps    xmm0, xmm1
000000014204f676  0f2fc2               comiss   xmm0, xmm2
000000014204f679  0f87b7000000         ja       0x14204f736
000000014204f67f  450fc6c0aa           shufps   xmm8, xmm8, 0xaa
000000014204f684  f3450f5cc4           subss    xmm8, xmm12
000000014204f689  440f54c1             andps    xmm8, xmm1
000000014204f68d  440f2fc2             comiss   xmm8, xmm2
000000014204f691  0f879f000000         ja       0x14204f736
000000014204f697  0f28c6               movaps   xmm0, xmm6
000000014204f69a  f30f5c442430         subss    xmm0, dword ptr [rsp + 0x30]
000000014204f6a0  0f54c1               andps    xmm0, xmm1
000000014204f6a3  0f2fc2               comiss   xmm0, xmm2
000000014204f6a6  0f878a000000         ja       0x14204f736
000000014204f6ac  0f28c6               movaps   xmm0, xmm6
000000014204f6af  0fc6c655             shufps   xmm0, xmm6, 0x55
000000014204f6b3  f30f5c442434         subss    xmm0, dword ptr [rsp + 0x34]
000000014204f6b9  0f54c1               andps    xmm0, xmm1
000000014204f6bc  0f2fc2               comiss   xmm0, xmm2
000000014204f6bf  7775                 ja       0x14204f736
000000014204f6c1  0f28c6               movaps   xmm0, xmm6
000000014204f6c4  0fc6c6aa             shufps   xmm0, xmm6, 0xaa
000000014204f6c8  f30f5c442438         subss    xmm0, dword ptr [rsp + 0x38]
000000014204f6ce  0f54c1               andps    xmm0, xmm1
000000014204f6d1  0f2fc2               comiss   xmm0, xmm2
000000014204f6d4  7760                 ja       0x14204f736
000000014204f6d6  0fc6f6ff             shufps   xmm6, xmm6, 0xff
000000014204f6da  f30f5c74243c         subss    xmm6, dword ptr [rsp + 0x3c]
000000014204f6e0  0f54f1               andps    xmm6, xmm1
000000014204f6e3  0f2ff2               comiss   xmm6, xmm2
000000014204f6e6  774e                 ja       0x14204f736
000000014204f6e8  0f28c7               movaps   xmm0, xmm7
000000014204f6eb  f3410f5cc1           subss    xmm0, xmm9
000000014204f6f0  0f54c1               andps    xmm0, xmm1
000000014204f6f3  0f2fc2               comiss   xmm0, xmm2
000000014204f6f6  773e                 ja       0x14204f736
000000014204f6f8  0f28c7               movaps   xmm0, xmm7
000000014204f6fb  0fc6c755             shufps   xmm0, xmm7, 0x55
000000014204f6ff  f3410f5cc3           subss    xmm0, xmm11
000000014204f704  0f54c1               andps    xmm0, xmm1
000000014204f707  0f2fc2               comiss   xmm0, xmm2
000000014204f70a  772a                 ja       0x14204f736
000000014204f70c  0fc6ffaa             shufps   xmm7, xmm7, 0xaa
000000014204f710  f3410f5cfa           subss    xmm7, xmm10
000000014204f715  0f54f9               andps    xmm7, xmm1
000000014204f718  0f2ffa               comiss   xmm7, xmm2
000000014204f71b  7719                 ja       0x14204f736
000000014204f71d  488b4620             mov      rax, qword ptr [rsi + 0x20]
000000014204f721  410f28c6             movaps   xmm0, xmm14
000000014204f725  f30f5c403c           subss    xmm0, dword ptr [rax + 0x3c]
000000014204f72a  0f54c1               andps    xmm0, xmm1
000000014204f72d  0f2f05a4b3f200       comiss   xmm0, dword ptr [rip + 0xf2b3a4]
000000014204f734  7246                 jb       0x14204f77c
000000014204f736  488bce               mov      rcx, rsi
000000014204f739  e8b23c0000           call     0x1420533f0
000000014204f73e  488b4620             mov      rax, qword ptr [rsi + 0x20]
000000014204f742  f3440f117820         movss    dword ptr [rax + 0x20], xmm15
000000014204f748  f3440f116824         movss    dword ptr [rax + 0x24], xmm13
000000014204f74e  f3440f116028         movss    dword ptr [rax + 0x28], xmm12
000000014204f754  c7402c00000000       mov      dword ptr [rax + 0x2c], 0
000000014204f75b  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
000000014204f760  0f114040             movups   xmmword ptr [rax + 0x40], xmm0
000000014204f764  f3440f114830         movss    dword ptr [rax + 0x30], xmm9
000000014204f76a  f3440f115834         movss    dword ptr [rax + 0x34], xmm11
000000014204f770  f3440f115038         movss    dword ptr [rax + 0x38], xmm10
000000014204f776  f3440f11703c         movss    dword ptr [rax + 0x3c], xmm14
000000014204f77c  4c8d9c2450010000     lea      r11, [rsp + 0x150]
000000014204f784  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
000000014204f789  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
000000014204f78e  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
000000014204f793  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
000000014204f798  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
000000014204f79d  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
000000014204f7a2  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
000000014204f7a7  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
000000014204f7ac  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
000000014204f7b4  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
000000014204f7bc  498be3               mov      rsp, r11
000000014204f7bf  415f                 pop      r15
000000014204f7c1  415e                 pop      r14
000000014204f7c3  415c                 pop      r12
000000014204f7c5  5f                   pop      rdi
000000014204f7c6  5e                   pop      rsi
000000014204f7c7  5b                   pop      rbx
000000014204f7c8  5d                   pop      rbp
000000014204f7c9  c3                   ret      
