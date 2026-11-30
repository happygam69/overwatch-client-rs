; 0x1420487a0..0x1420493cc linear .pdata disassembly
00000001420487a0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001420487a5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001420487aa  56                   push     rsi
00000001420487ab  57                   push     rdi
00000001420487ac  4156                 push     r14
00000001420487ae  4881ecb0010000       sub      rsp, 0x1b0
00000001420487b5  33ff                 xor      edi, edi
00000001420487b7  498bd8               mov      rbx, r8
00000001420487ba  488bea               mov      rbp, rdx
00000001420487bd  488bf1               mov      rsi, rcx
00000001420487c0  41beffff0000         mov      r14d, 0xffff
00000001420487c6  4584c9               test     r9b, r9b
00000001420487c9  0f8462010000         je       0x142048931
00000001420487cf  440fb78994000000     movzx    r9d, word ptr [rcx + 0x94]
00000001420487d7  b8af010000           mov      eax, 0x1af
00000001420487dc  0f28055d452401       movaps   xmm0, xmmword ptr [rip + 0x124455d]
00000001420487e3  b900e80000           mov      ecx, 0xe800
00000001420487e8  410f1180f0000000     movups   xmmword ptr [r8 + 0xf0], xmm0
00000001420487f0  f30f100dc01a1402     movss    xmm1, dword ptr [rip + 0x2141ac0]
00000001420487f8  f3410f118800010000   movss    dword ptr [r8 + 0x100], xmm1
0000000142048801  f30f1005b31a1402     movss    xmm0, dword ptr [rip + 0x2141ab3]
0000000142048809  f3410f118004010000   movss    dword ptr [r8 + 0x104], xmm0
0000000142048812  f30f100da61a1402     movss    xmm1, dword ptr [rip + 0x2141aa6]
000000014204881a  f3410f118808010000   movss    dword ptr [r8 + 0x108], xmm1
0000000142048823  f30f1005991a1402     movss    xmm0, dword ptr [rip + 0x2141a99]
000000014204882b  f3410f11800c010000   movss    dword ptr [r8 + 0x10c], xmm0
0000000142048834  6641c1e103           shl      r9w, 3
0000000142048839  664403c8             add      r9w, ax
000000014204883d  4189b84c010000       mov      dword ptr [r8 + 0x14c], edi
0000000142048844  b8f0ff0000           mov      eax, 0xfff0
0000000142048849  49c78010010000ffffffff mov      qword ptr [r8 + 0x110], 0xffffffffffffffff
0000000142048854  664423c8             and      r9w, ax
0000000142048858  41c78018010000ffffffff mov      dword ptr [r8 + 0x118], 0xffffffff
0000000142048863  410fb78050010000     movzx    eax, word ptr [r8 + 0x150]
000000014204886b  6623c1               and      ax, cx
000000014204886e  4989b81c010000       mov      qword ptr [r8 + 0x11c], rdi
0000000142048875  660d0008             or       ax, 0x800
0000000142048879  4989b844010000       mov      qword ptr [r8 + 0x144], rdi
0000000142048880  6641898050010000     mov      word ptr [r8 + 0x150], ax
0000000142048888  b8f2ff0000           mov      eax, 0xfff2
000000014204888d  66412180c4000000     and      word ptr [r8 + 0xc4], ax
0000000142048895  66418388c400000002   or       word ptr [r8 + 0xc4], 2
000000014204889e  4180a09c010000fe     and      byte ptr [r8 + 0x19c], 0xfe
00000001420488a6  4989b82c010000       mov      qword ptr [r8 + 0x12c], rdi
00000001420488ad  41c78052010000ffffa001 mov      dword ptr [r8 + 0x152], 0x1a0ffff
00000001420488b8  41c68058010000ff     mov      byte ptr [r8 + 0x158], 0xff
00000001420488c0  49c7802401000001000000 mov      qword ptr [r8 + 0x124], 1
00000001420488cb  4189b85c010000       mov      dword ptr [r8 + 0x15c], edi
00000001420488d2  664589b060010000     mov      word ptr [r8 + 0x160], r14w
00000001420488da  49c78064010000ffffffff mov      qword ptr [r8 + 0x164], 0xffffffffffffffff
00000001420488e5  4989b86c010000       mov      qword ptr [r8 + 0x16c], rdi
00000001420488ec  41c78074010000ffffffff mov      dword ptr [r8 + 0x174], 0xffffffff
00000001420488f7  4989b878010000       mov      qword ptr [r8 + 0x178], rdi
00000001420488fe  4989b880010000       mov      qword ptr [r8 + 0x180], rdi
0000000142048905  664189b888010000     mov      word ptr [r8 + 0x188], di
000000014204890d  4989b834010000       mov      qword ptr [r8 + 0x134], rdi
0000000142048914  4989b83c010000       mov      qword ptr [r8 + 0x13c], rdi
000000014204891b  4989b890010000       mov      qword ptr [r8 + 0x190], rdi
0000000142048922  4189b898010000       mov      dword ptr [r8 + 0x198], edi
0000000142048929  6645898856010000     mov      word ptr [r8 + 0x156], r9w
0000000142048931  48397e18             cmp      qword ptr [rsi + 0x18], rdi
0000000142048935  488d4ee0             lea      rcx, [rsi - 0x20]
0000000142048939  0f84750a0000         je       0x1420493b4
000000014204893f  0f104630             movups   xmm0, xmmword ptr [rsi + 0x30]
0000000142048943  410f1180d0000000     movups   xmmword ptr [r8 + 0xd0], xmm0
000000014204894b  0f104e40             movups   xmm1, xmmword ptr [rsi + 0x40]
000000014204894f  440f29842480010000   movaps   xmmword ptr [rsp + 0x180], xmm8
0000000142048958  410f1188e0000000     movups   xmmword ptr [r8 + 0xe0], xmm1
0000000142048960  8b4654               mov      eax, dword ptr [rsi + 0x54]
0000000142048963  41898028010000       mov      dword ptr [r8 + 0x128], eax
000000014204896a  488b4618             mov      rax, qword ptr [rsi + 0x18]
000000014204896e  440f29a42440010000   movaps   xmmword ptr [rsp + 0x140], xmm12
0000000142048977  49898090010000       mov      qword ptr [r8 + 0x190], rax
000000014204897e  418b8098010000       mov      eax, dword ptr [r8 + 0x198]
0000000142048985  440f29ac2430010000   movaps   xmmword ptr [rsp + 0x130], xmm13
000000014204898e  440f29b42420010000   movaps   xmmword ptr [rsp + 0x120], xmm14
0000000142048997  440f29bc2410010000   movaps   xmmword ptr [rsp + 0x110], xmm15
00000001420489a0  398618010000         cmp      dword ptr [rsi + 0x118], eax
00000001420489a6  7405                 je       0x1420489ad
00000001420489a8  e8d3460000           call     0x14204d080
00000001420489ad  0fb78356010000       movzx    eax, word ptr [rbx + 0x156]
00000001420489b4  4c89bc24d0010000     mov      qword ptr [rsp + 0x1d0], r15
00000001420489bc  66413bc6             cmp      ax, r14w
00000001420489c0  0f8587020000         jne      0x142048c4d
00000001420489c6  4c8bff               mov      r15, rdi
00000001420489c9  4c8bf7               mov      r14, rdi
00000001420489cc  440f10b5e0000000     movups   xmm14, xmmword ptr [rbp + 0xe0]
00000001420489d4  440f10a5d0000000     movups   xmm12, xmmword ptr [rbp + 0xd0]
00000001420489dc  440f10bdf0000000     movups   xmm15, xmmword ptr [rbp + 0xf0]
00000001420489e4  0f29b424a0010000     movaps   xmmword ptr [rsp + 0x1a0], xmm6
00000001420489ec  0f29bc2490010000     movaps   xmmword ptr [rsp + 0x190], xmm7
00000001420489f4  440f298c2470010000   movaps   xmmword ptr [rsp + 0x170], xmm9
00000001420489fd  440f29942460010000   movaps   xmmword ptr [rsp + 0x160], xmm10
0000000142048a06  440f299c2450010000   movaps   xmmword ptr [rsp + 0x150], xmm11
0000000142048a0f  440f29742430         movaps   xmmword ptr [rsp + 0x30], xmm14
0000000142048a15  4839bd98020000       cmp      qword ptr [rbp + 0x298], rdi
0000000142048a1c  0f84bc020000         je       0x142048cde
0000000142048a22  488d9424b0000000     lea      rdx, [rsp + 0xb0]
0000000142048a2a  488bcd               mov      rcx, rbp
0000000142048a2d  e85e21fbff           call     0x141ffab90
0000000142048a32  f3440f109424bc000000 movss    xmm10, dword ptr [rsp + 0xbc]
0000000142048a3c  410f28c4             movaps   xmm0, xmm12
0000000142048a40  f3440f109c24b0000000 movss    xmm11, dword ptr [rsp + 0xb0]
0000000142048a4a  410f28f4             movaps   xmm6, xmm12
0000000142048a4e  f3440f108424b4000000 movss    xmm8, dword ptr [rsp + 0xb4]
0000000142048a58  410f28db             movaps   xmm3, xmm11
0000000142048a5c  f3440f108c24b8000000 movss    xmm9, dword ptr [rsp + 0xb8]
0000000142048a66  410f28fb             movaps   xmm7, xmm11
0000000142048a6a  440f282d7e1f9d01     movaps   xmm13, xmmword ptr [rip + 0x19d1f7e]
0000000142048a72  0f28ac24c0000000     movaps   xmm5, xmmword ptr [rsp + 0xc0]
0000000142048a7a  410fc6c4d2           shufps   xmm0, xmm12, 0xd2
0000000142048a7f  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
0000000142048a83  f3410f10f8           movss    xmm7, xmm8
0000000142048a88  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142048a8c  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
0000000142048a90  f3410f10d8           movss    xmm3, xmm8
0000000142048a95  f3410f10f9           movss    xmm7, xmm9
0000000142048a9a  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
0000000142048a9f  0fc6ff27             shufps   xmm7, xmm7, 0x27
0000000142048aa3  f3450f10d8           movss    xmm11, xmm8
0000000142048aa8  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142048aac  f3410f10fa           movss    xmm7, xmm10
0000000142048ab1  0fc6ff39             shufps   xmm7, xmm7, 0x39
0000000142048ab5  f3410f10d9           movss    xmm3, xmm9
0000000142048aba  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142048abf  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
0000000142048ac4  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000142048ac8  f3450f10d9           movss    xmm11, xmm9
0000000142048acd  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142048ad1  f3410f10da           movss    xmm3, xmm10
0000000142048ad6  450fc6db27           shufps   xmm11, xmm11, 0x27
0000000142048adb  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142048adf  f3450f10da           movss    xmm11, xmm10
0000000142048ae4  450fc6db39           shufps   xmm11, xmm11, 0x39
0000000142048ae9  0f28d3               movaps   xmm2, xmm3
0000000142048aec  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142048af0  0f28cb               movaps   xmm1, xmm3
0000000142048af3  0f59d0               mulps    xmm2, xmm0
0000000142048af6  0f28e3               movaps   xmm4, xmm3
0000000142048af9  0fc6cbd2             shufps   xmm1, xmm3, 0xd2
0000000142048afd  410f28c4             movaps   xmm0, xmm12
0000000142048b01  410fc6c4c9           shufps   xmm0, xmm12, 0xc9
0000000142048b06  0f59c8               mulps    xmm1, xmm0
0000000142048b09  0f28c7               movaps   xmm0, xmm7
0000000142048b0c  410f59c4             mulps    xmm0, xmm12
0000000142048b10  410f59e4             mulps    xmm4, xmm12
0000000142048b14  0f5cd1               subps    xmm2, xmm1
0000000142048b17  410fc6f4ff           shufps   xmm6, xmm12, 0xff
0000000142048b1c  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142048b21  0f59fe               mulps    xmm7, xmm6
0000000142048b24  0f28cc               movaps   xmm1, xmm4
0000000142048b27  0f59de               mulps    xmm3, xmm6
0000000142048b2a  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142048b2e  440f295c2420         movaps   xmmword ptr [rsp + 0x20], xmm11
0000000142048b34  410f59ee             mulps    xmm5, xmm14
0000000142048b38  0f58c3               addps    xmm0, xmm3
0000000142048b3b  0f58d0               addps    xmm2, xmm0
0000000142048b3e  0f28c4               movaps   xmm0, xmm4
0000000142048b41  0fc6c400             shufps   xmm0, xmm4, 0
0000000142048b45  0f58c8               addps    xmm1, xmm0
0000000142048b48  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142048b4c  410f28c7             movaps   xmm0, xmm15
0000000142048b50  410fc6c7c9           shufps   xmm0, xmm15, 0xc9
0000000142048b55  440f55ea             andnps   xmm13, xmm2
0000000142048b59  410f28d3             movaps   xmm2, xmm11
0000000142048b5d  410fc6d3d2           shufps   xmm2, xmm11, 0xd2
0000000142048b62  0f58cc               addps    xmm1, xmm4
0000000142048b65  0f59c2               mulps    xmm0, xmm2
0000000142048b68  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142048b6d  0f5cf9               subps    xmm7, xmm1
0000000142048b70  410f28cf             movaps   xmm1, xmm15
0000000142048b74  410fc6cfd2           shufps   xmm1, xmm15, 0xd2
0000000142048b79  410f59cb             mulps    xmm1, xmm11
0000000142048b7d  0f543d6c1e9d01       andps    xmm7, xmmword ptr [rip + 0x19d1e6c]
0000000142048b84  440f56ef             orps     xmm13, xmm7
0000000142048b88  0f5cc8               subps    xmm1, xmm0
0000000142048b8b  410f28c2             movaps   xmm0, xmm10
0000000142048b8f  0fc6c000             shufps   xmm0, xmm0, 0
0000000142048b93  440f2835e5412401     movaps   xmm14, xmmword ptr [rip + 0x12441e5]
0000000142048b9b  410f59c7             mulps    xmm0, xmm15
0000000142048b9f  0f58c8               addps    xmm1, xmm0
0000000142048ba2  410f28c5             movaps   xmm0, xmm13
0000000142048ba6  410fc6c5aa           shufps   xmm0, xmm13, 0xaa
0000000142048bab  f30f59c0             mulss    xmm0, xmm0
0000000142048baf  0f28e1               movaps   xmm4, xmm1
0000000142048bb2  0fc6e1d2             shufps   xmm4, xmm1, 0xd2
0000000142048bb6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142048bba  0f59ca               mulps    xmm1, xmm2
0000000142048bbd  410f28d5             movaps   xmm2, xmm13
0000000142048bc1  410f59e3             mulps    xmm4, xmm11
0000000142048bc5  410fc6d5ff           shufps   xmm2, xmm13, 0xff
0000000142048bca  f30f59d2             mulss    xmm2, xmm2
0000000142048bce  0f5ce1               subps    xmm4, xmm1
0000000142048bd1  410f28cd             movaps   xmm1, xmm13
0000000142048bd5  410fc6cd55           shufps   xmm1, xmm13, 0x55
0000000142048bda  f30f58d0             addss    xmm2, xmm0
0000000142048bde  f30f59c9             mulss    xmm1, xmm1
0000000142048be2  410f28c5             movaps   xmm0, xmm13
0000000142048be6  410f59e6             mulps    xmm4, xmm14
0000000142048bea  f3410f59c5           mulss    xmm0, xmm13
0000000142048bef  410f58e7             addps    xmm4, xmm15
0000000142048bf3  f30f58c8             addss    xmm1, xmm0
0000000142048bf7  0f59a424c0000000     mulps    xmm4, xmmword ptr [rsp + 0xc0]
0000000142048bff  f30f58d1             addss    xmm2, xmm1
0000000142048c03  0f58a424d0000000     addps    xmm4, xmmword ptr [rsp + 0xd0]
0000000142048c0b  0f2f15be1ef300       comiss   xmm2, dword ptr [rip + 0xf31ebe]
0000000142048c12  726c                 jb       0x142048c80
0000000142048c14  440f2825b42b3201     movaps   xmm12, xmmword ptr [rip + 0x1322bb4]
0000000142048c1c  410f28d5             movaps   xmm2, xmm13
0000000142048c20  410f59d5             mulps    xmm2, xmm13
0000000142048c24  f20f7cd2             haddps   xmm2, xmm2
0000000142048c28  f20f7cd2             haddps   xmm2, xmm2
0000000142048c2c  0f52ca               rsqrtps  xmm1, xmm2
0000000142048c2f  0f28c1               movaps   xmm0, xmm1
0000000142048c32  0f59c1               mulps    xmm0, xmm1
0000000142048c35  0f590db42b3201       mulps    xmm1, xmmword ptr [rip + 0x1322bb4]
0000000142048c3c  0f59c2               mulps    xmm0, xmm2
0000000142048c3f  440f5ce0             subps    xmm12, xmm0
0000000142048c43  440f59e1             mulps    xmm12, xmm1
0000000142048c47  450f59e5             mulps    xmm12, xmm13
0000000142048c4b  eb77                 jmp      0x142048cc4
0000000142048c4d  488bc8               mov      rcx, rax
0000000142048c50  4c8d3c18             lea      r15, [rax + rbx]
0000000142048c54  b800100000           mov      eax, 0x1000
0000000142048c59  66858350010000       test     word ptr [rbx + 0x150], ax
0000000142048c60  0f8463fdffff         je       0x1420489c9
0000000142048c66  4c0fbfb34c010000     movsx    r14, word ptr [rbx + 0x14c]
0000000142048c6e  49c1e606             shl      r14, 6
0000000142048c72  4c03f1               add      r14, rcx
0000000142048c75  458bf6               mov      r14d, r14d
0000000142048c78  4c03f3               add      r14, rbx
0000000142048c7b  e94cfdffff           jmp      0x1420489cc
0000000142048c80  f3440f1025d7402401   movss    xmm12, dword ptr [rip + 0x12440d7]
0000000142048c89  f30f1005d3402401     movss    xmm0, dword ptr [rip + 0x12440d3]
0000000142048c91  f30f100dcf402401     movss    xmm1, dword ptr [rip + 0x12440cf]
0000000142048c99  f30f1015cb402401     movss    xmm2, dword ptr [rip + 0x12440cb]
0000000142048ca1  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
0000000142048ca6  f3440f10e0           movss    xmm12, xmm0
0000000142048cab  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
0000000142048cb0  f3440f10e1           movss    xmm12, xmm1
0000000142048cb5  450fc6e427           shufps   xmm12, xmm12, 0x27
0000000142048cba  f3440f10e2           movss    xmm12, xmm2
0000000142048cbf  450fc6e439           shufps   xmm12, xmm12, 0x39
0000000142048cc4  48b80000008001000000 movabs   rax, 0x180000000
0000000142048cce  48858530020000       test     qword ptr [rbp + 0x230], rax
0000000142048cd5  7417                 je       0x142048cee
0000000142048cd7  0f286c2430           movaps   xmm5, xmmword ptr [rsp + 0x30]
0000000142048cdc  eb10                 jmp      0x142048cee
0000000142048cde  410f28ee             movaps   xmm5, xmm14
0000000142048ce2  410f28e7             movaps   xmm4, xmm15
0000000142048ce6  440f283592402401     movaps   xmm14, xmmword ptr [rip + 0x1244092]
0000000142048cee  440f57250a1d9d01     xorps    xmm12, xmmword ptr [rip + 0x19d1d0a]
0000000142048cf6  8bd7                 mov      edx, edi
0000000142048cf8  440f282de02a3201     movaps   xmm13, xmmword ptr [rip + 0x1322ae0]
0000000142048d00  410f28dc             movaps   xmm3, xmm12
0000000142048d04  8b8694000000         mov      eax, dword ptr [rsi + 0x94]
0000000142048d0a  410f28d4             movaps   xmm2, xmm12
0000000142048d0e  410fc6dcd2           shufps   xmm3, xmm12, 0xd2
0000000142048d13  410fc6d4c9           shufps   xmm2, xmm12, 0xc9
0000000142048d18  440f29642440         movaps   xmmword ptr [rsp + 0x40], xmm12
0000000142048d1e  0f53cd               rcpps    xmm1, xmm5
0000000142048d21  0f28c1               movaps   xmm0, xmm1
0000000142048d24  0f59c5               mulps    xmm0, xmm5
0000000142048d27  410f28ec             movaps   xmm5, xmm12
0000000142048d2b  0fc6edff             shufps   xmm5, xmm5, 0xff
0000000142048d2f  0f296c2450           movaps   xmmword ptr [rsp + 0x50], xmm5
0000000142048d34  440f28c5             movaps   xmm8, xmm5
0000000142048d38  450fc6c000           shufps   xmm8, xmm8, 0
0000000142048d3d  440f298424f0000000   movaps   xmmword ptr [rsp + 0xf0], xmm8
0000000142048d46  440f5ce8             subps    xmm13, xmm0
0000000142048d4a  0f28c4               movaps   xmm0, xmm4
0000000142048d4d  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142048d51  0f59c3               mulps    xmm0, xmm3
0000000142048d54  440f59e9             mulps    xmm13, xmm1
0000000142048d58  0f28cc               movaps   xmm1, xmm4
0000000142048d5b  0fc6ccd2             shufps   xmm1, xmm4, 0xd2
0000000142048d5f  0f59ca               mulps    xmm1, xmm2
0000000142048d62  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000142048d68  0f5cc8               subps    xmm1, xmm0
0000000142048d6b  410f28c0             movaps   xmm0, xmm8
0000000142048d6f  0f59c4               mulps    xmm0, xmm4
0000000142048d72  0f58c8               addps    xmm1, xmm0
0000000142048d75  410f28c5             movaps   xmm0, xmm13
0000000142048d79  0f5705d03f2401       xorps    xmm0, xmmword ptr [rip + 0x1243fd0]
0000000142048d80  440f28f9             movaps   xmm15, xmm1
0000000142048d84  440fc6f9d2           shufps   xmm15, xmm1, 0xd2
0000000142048d89  440f59fa             mulps    xmm15, xmm2
0000000142048d8d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142048d91  0f59cb               mulps    xmm1, xmm3
0000000142048d94  440f5cf9             subps    xmm15, xmm1
0000000142048d98  410f28cc             movaps   xmm1, xmm12
0000000142048d9c  410fc6cc55           shufps   xmm1, xmm12, 0x55
0000000142048da1  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142048da6  450f59fe             mulps    xmm15, xmm14
0000000142048daa  440f58fc             addps    xmm15, xmm4
0000000142048dae  440f59f8             mulps    xmm15, xmm0
0000000142048db2  410f28c4             movaps   xmm0, xmm12
0000000142048db6  410fc6c4aa           shufps   xmm0, xmm12, 0xaa
0000000142048dbb  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142048dc0  85c0                 test     eax, eax
0000000142048dc2  0f8ed9020000         jle      0x1420490a1
0000000142048dc8  450f28dc             movaps   xmm11, xmm12
0000000142048dcc  450f28d4             movaps   xmm10, xmm12
0000000142048dd0  450fc6d2e1           shufps   xmm10, xmm10, 0xe1
0000000142048dd5  450f28ec             movaps   xmm13, xmm12
0000000142048dd9  440f28642430         movaps   xmm12, xmmword ptr [rsp + 0x30]
0000000142048ddf  f3440f10d1           movss    xmm10, xmm1
0000000142048de4  450fc6ede1           shufps   xmm13, xmm13, 0xe1
0000000142048de9  488bcf               mov      rcx, rdi
0000000142048dec  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
0000000142048df1  f3440f10e9           movss    xmm13, xmm1
0000000142048df6  f3440f10d9           movss    xmm11, xmm1
0000000142048dfb  450fc6d2c6           shufps   xmm10, xmm10, 0xc6
0000000142048e00  f3440f10d0           movss    xmm10, xmm0
0000000142048e05  450fc6edc6           shufps   xmm13, xmm13, 0xc6
0000000142048e0a  f3440f10e8           movss    xmm13, xmm0
0000000142048e0f  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
0000000142048e14  f3440f10d8           movss    xmm11, xmm0
0000000142048e19  450fc6d227           shufps   xmm10, xmm10, 0x27
0000000142048e1e  450fc6ed27           shufps   xmm13, xmm13, 0x27
0000000142048e23  f3440f10d5           movss    xmm10, xmm5
0000000142048e28  450fc6d239           shufps   xmm10, xmm10, 0x39
0000000142048e2d  f3440f10ed           movss    xmm13, xmm5
0000000142048e32  450fc6db27           shufps   xmm11, xmm11, 0x27
0000000142048e37  410f28c2             movaps   xmm0, xmm10
0000000142048e3b  450fc6ed39           shufps   xmm13, xmm13, 0x39
0000000142048e40  f3440f10dd           movss    xmm11, xmm5
0000000142048e45  450fc6db39           shufps   xmm11, xmm11, 0x39
0000000142048e4a  4983c720             add      r15, 0x20
0000000142048e4e  440f296c2420         movaps   xmmword ptr [rsp + 0x20], xmm13
0000000142048e54  450f28cb             movaps   xmm9, xmm11
0000000142048e58  410fc6c2d2           shufps   xmm0, xmm10, 0xd2
0000000142048e5d  410f28d3             movaps   xmm2, xmm11
0000000142048e61  450fc6cbd2           shufps   xmm9, xmm11, 0xd2
0000000142048e66  410fc6d3c9           shufps   xmm2, xmm11, 0xc9
0000000142048e6b  440f295c2420         movaps   xmmword ptr [rsp + 0x20], xmm11
0000000142048e71  440f29542420         movaps   xmmword ptr [rsp + 0x20], xmm10
0000000142048e77  440f298c2400010000   movaps   xmmword ptr [rsp + 0x100], xmm9
0000000142048e80  0f299424e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm2
0000000142048e88  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142048e8d  450fc6edff           shufps   xmm13, xmm13, 0xff
0000000142048e92  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142048e97  660f1f840000000000   nop      word ptr [rax + rax]
0000000142048ea0  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
0000000142048ea7  0f101c01             movups   xmm3, xmmword ptr [rcx + rax]
0000000142048eab  0f107c0120           movups   xmm7, xmmword ptr [rcx + rax + 0x20]
0000000142048eb0  0f28f3               movaps   xmm6, xmm3
0000000142048eb3  0fc6f3ff             shufps   xmm6, xmm3, 0xff
0000000142048eb7  0f28d3               movaps   xmm2, xmm3
0000000142048eba  0fc6d3d2             shufps   xmm2, xmm3, 0xd2
0000000142048ebe  0f28c3               movaps   xmm0, xmm3
0000000142048ec1  0f599424e0000000     mulps    xmm2, xmmword ptr [rsp + 0xe0]
0000000142048ec9  0f28e3               movaps   xmm4, xmm3
0000000142048ecc  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142048ed0  0f28ce               movaps   xmm1, xmm6
0000000142048ed3  410f59c1             mulps    xmm0, xmm9
0000000142048ed7  450f28cc             movaps   xmm9, xmm12
0000000142048edb  440f594c0110         mulps    xmm9, xmmword ptr [rcx + rax + 0x10]
0000000142048ee1  410f59cb             mulps    xmm1, xmm11
0000000142048ee5  0f5cd0               subps    xmm2, xmm0
0000000142048ee8  410f59e3             mulps    xmm4, xmm11
0000000142048eec  410f59dd             mulps    xmm3, xmm13
0000000142048ef0  410f59f5             mulps    xmm6, xmm13
0000000142048ef4  0f28c4               movaps   xmm0, xmm4
0000000142048ef7  0f58cb               addps    xmm1, xmm3
0000000142048efa  0fc6c400             shufps   xmm0, xmm4, 0
0000000142048efe  0f281deb1a9d01       movaps   xmm3, xmmword ptr [rip + 0x19d1aeb]
0000000142048f05  0f58d1               addps    xmm2, xmm1
0000000142048f08  0f28cc               movaps   xmm1, xmm4
0000000142048f0b  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142048f0f  0f58c8               addps    xmm1, xmm0
0000000142048f12  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142048f16  0f28c7               movaps   xmm0, xmm7
0000000142048f19  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
0000000142048f1d  0f59442420           mulps    xmm0, xmmword ptr [rsp + 0x20]
0000000142048f22  0f55da               andnps   xmm3, xmm2
0000000142048f25  0f58cc               addps    xmm1, xmm4
0000000142048f28  0f5cf1               subps    xmm6, xmm1
0000000142048f2b  0f28cf               movaps   xmm1, xmm7
0000000142048f2e  0fc6cfd2             shufps   xmm1, xmm7, 0xd2
0000000142048f32  410f59ca             mulps    xmm1, xmm10
0000000142048f36  0f5435b31a9d01       andps    xmm6, xmmword ptr [rip + 0x19d1ab3]
0000000142048f3d  0f56de               orps     xmm3, xmm6
0000000142048f40  0f5cc8               subps    xmm1, xmm0
0000000142048f43  0f28eb               movaps   xmm5, xmm3
0000000142048f46  0f58eb               addps    xmm5, xmm3
0000000142048f49  0f28e3               movaps   xmm4, xmm3
0000000142048f4c  0fc6e3fe             shufps   xmm4, xmm3, 0xfe
0000000142048f50  0f28c7               movaps   xmm0, xmm7
0000000142048f53  410f59c0             mulps    xmm0, xmm8
0000000142048f57  0f28f5               movaps   xmm6, xmm5
0000000142048f5a  0fc6f5a5             shufps   xmm6, xmm5, 0xa5
0000000142048f5e  0f58c8               addps    xmm1, xmm0
0000000142048f61  0f28c3               movaps   xmm0, xmm3
0000000142048f64  0fc6c341             shufps   xmm0, xmm3, 0x41
0000000142048f68  0f59f0               mulps    xmm6, xmm0
0000000142048f6b  0f28c5               movaps   xmm0, xmm5
0000000142048f6e  0fc6c51a             shufps   xmm0, xmm5, 0x1a
0000000142048f72  440f28c1             movaps   xmm8, xmm1
0000000142048f76  0f59e0               mulps    xmm4, xmm0
0000000142048f79  440fc6c1d2           shufps   xmm8, xmm1, 0xd2
0000000142048f7e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142048f82  0f594c2420           mulps    xmm1, xmmword ptr [rsp + 0x20]
0000000142048f87  450f59c2             mulps    xmm8, xmm10
0000000142048f8b  0f28c4               movaps   xmm0, xmm4
0000000142048f8e  0f57058b1a9d01       xorps    xmm0, xmmword ptr [rip + 0x19d1a8b]
0000000142048f95  0fc6db00             shufps   xmm3, xmm3, 0
0000000142048f99  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142048f9d  440f5cc1             subps    xmm8, xmm1
0000000142048fa1  0f59eb               mulps    xmm5, xmm3
0000000142048fa4  0f28ce               movaps   xmm1, xmm6
0000000142048fa7  0f28de               movaps   xmm3, xmm6
0000000142048faa  0f570d5f1a9d01       xorps    xmm1, xmmword ptr [rip + 0x19d1a5f]
0000000142048fb1  0f5cc8               subps    xmm1, xmm0
0000000142048fb4  0f28c4               movaps   xmm0, xmm4
0000000142048fb7  450f59c6             mulps    xmm8, xmm14
0000000142048fbb  0fc6c431             shufps   xmm0, xmm4, 0x31
0000000142048fbf  0fc6dd0d             shufps   xmm3, xmm5, 0xd
0000000142048fc3  0f580df63d2401       addps    xmm1, xmmword ptr [rip + 0x1243df6]
0000000142048fca  440f58c7             addps    xmm8, xmm7
0000000142048fce  410f114fe0           movups   xmmword ptr [r15 - 0x20], xmm1
0000000142048fd3  0f5705561a9d01       xorps    xmm0, xmmword ptr [rip + 0x19d1a56]
0000000142048fda  450f59c4             mulps    xmm8, xmm12
0000000142048fde  450f58c7             addps    xmm8, xmm15
0000000142048fe2  0fc6db18             shufps   xmm3, xmm3, 0x18
0000000142048fe6  0f28d6               movaps   xmm2, xmm6
0000000142048fe9  0f571d301a9d01       xorps    xmm3, xmmword ptr [rip + 0x19d1a30]
0000000142048ff0  ffc2                 inc      edx
0000000142048ff2  0f5cd8               subps    xmm3, xmm0
0000000142048ff5  0fc6d50e             shufps   xmm2, xmm5, 0xe
0000000142048ff9  0fc6e60e             shufps   xmm4, xmm6, 0xe
0000000142048ffd  410f28c1             movaps   xmm0, xmm9
0000000142049001  0fc6c000             shufps   xmm0, xmm0, 0
0000000142049005  4883c130             add      rcx, 0x30
0000000142049009  0f59c1               mulps    xmm0, xmm1
000000014204900c  410f28c9             movaps   xmm1, xmm9
0000000142049010  0f581db93d2401       addps    xmm3, xmmword ptr [rip + 0x1243db9]
0000000142049017  0fc6c955             shufps   xmm1, xmm1, 0x55
000000014204901b  410f115ff0           movups   xmmword ptr [r15 - 0x10], xmm3
0000000142049020  0f5715091a9d01       xorps    xmm2, xmmword ptr [rip + 0x19d1a09]
0000000142049027  0f5725e2199d01       xorps    xmm4, xmmword ptr [rip + 0x19d19e2]
000000014204902e  0f5cd4               subps    xmm2, xmm4
0000000142049031  0f59cb               mulps    xmm1, xmm3
0000000142049034  0f5815a53d2401       addps    xmm2, xmmword ptr [rip + 0x1243da5]
000000014204903b  410f1147e0           movups   xmmword ptr [r15 - 0x20], xmm0
0000000142049040  410f28c1             movaps   xmm0, xmm9
0000000142049044  410f114ff0           movups   xmmword ptr [r15 - 0x10], xmm1
0000000142049049  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
000000014204904d  0f59c2               mulps    xmm0, xmm2
0000000142049050  410f1107             movups   xmmword ptr [r15], xmm0
0000000142049054  450f114710           movups   xmmword ptr [r15 + 0x10], xmm8
0000000142049059  4983c740             add      r15, 0x40
000000014204905d  8b8694000000         mov      eax, dword ptr [rsi + 0x94]
0000000142049063  440f2835153d2401     movaps   xmm14, xmmword ptr [rip + 0x1243d15]
000000014204906b  3bd0                 cmp      edx, eax
000000014204906d  7d17                 jge      0x142049086
000000014204906f  440f288424f0000000   movaps   xmm8, xmmword ptr [rsp + 0xf0]
0000000142049078  440f288c2400010000   movaps   xmm9, xmmword ptr [rsp + 0x100]
0000000142049081  e91afeffff           jmp      0x142048ea0
0000000142049086  440f28642440         movaps   xmm12, xmmword ptr [rsp + 0x40]
000000014204908c  0f286c2450           movaps   xmm5, xmmword ptr [rsp + 0x50]
0000000142049091  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000142049096  0f284c2470           movaps   xmm1, xmmword ptr [rsp + 0x70]
000000014204909b  440f286c2430         movaps   xmm13, xmmword ptr [rsp + 0x30]
00000001420490a1  4c8bbc24d0010000     mov      r15, qword ptr [rsp + 0x1d0]
00000001420490a9  48397e78             cmp      qword ptr [rsi + 0x78], rdi
00000001420490ad  0f84a9020000         je       0x14204935c
00000001420490b3  4d85f6               test     r14, r14
00000001420490b6  0f84a0020000         je       0x14204935c
00000001420490bc  85c0                 test     eax, eax
00000001420490be  0f8e98020000         jle      0x14204935c
00000001420490c4  450f28d4             movaps   xmm10, xmm12
00000001420490c8  450f28dc             movaps   xmm11, xmm12
00000001420490cc  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
00000001420490d1  440f28c5             movaps   xmm8, xmm5
00000001420490d5  450fc6d2e1           shufps   xmm10, xmm10, 0xe1
00000001420490da  f3440f10e1           movss    xmm12, xmm1
00000001420490df  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
00000001420490e4  f3440f10d1           movss    xmm10, xmm1
00000001420490e9  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
00000001420490ee  f3440f10d9           movss    xmm11, xmm1
00000001420490f3  f3440f10e0           movss    xmm12, xmm0
00000001420490f8  450fc6d2c6           shufps   xmm10, xmm10, 0xc6
00000001420490fd  f3440f10d0           movss    xmm10, xmm0
0000000142049102  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
0000000142049107  f3440f10d8           movss    xmm11, xmm0
000000014204910c  450fc6e427           shufps   xmm12, xmm12, 0x27
0000000142049111  450fc6d227           shufps   xmm10, xmm10, 0x27
0000000142049116  f3440f10e5           movss    xmm12, xmm5
000000014204911b  450fc6e439           shufps   xmm12, xmm12, 0x39
0000000142049120  f3440f10d5           movss    xmm10, xmm5
0000000142049125  450fc6d239           shufps   xmm10, xmm10, 0x39
000000014204912a  410f28c4             movaps   xmm0, xmm12
000000014204912e  450fc6db27           shufps   xmm11, xmm11, 0x27
0000000142049133  450f28ca             movaps   xmm9, xmm10
0000000142049137  410fc6c4d2           shufps   xmm0, xmm12, 0xd2
000000014204913c  410f28d2             movaps   xmm2, xmm10
0000000142049140  450fc6cad2           shufps   xmm9, xmm10, 0xd2
0000000142049145  f3440f10dd           movss    xmm11, xmm5
000000014204914a  410fc6d2c9           shufps   xmm2, xmm10, 0xc9
000000014204914f  488bcf               mov      rcx, rdi
0000000142049152  450fc6c000           shufps   xmm8, xmm8, 0
0000000142049157  4983c620             add      r14, 0x20
000000014204915b  440f294c2440         movaps   xmmword ptr [rsp + 0x40], xmm9
0000000142049161  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142049166  450fc6db00           shufps   xmm11, xmm11, 0
000000014204916b  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142049170  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142049175  440f29442450         movaps   xmmword ptr [rsp + 0x50], xmm8
000000014204917b  0f1f440000           nop      dword ptr [rax + rax]
0000000142049180  488b4678             mov      rax, qword ptr [rsi + 0x78]
0000000142049184  410f28ca             movaps   xmm1, xmm10
0000000142049188  410f28e2             movaps   xmm4, xmm10
000000014204918c  0f101c08             movups   xmm3, xmmword ptr [rax + rcx]
0000000142049190  0f107c0820           movups   xmm7, xmmword ptr [rax + rcx + 0x20]
0000000142049195  0f28d3               movaps   xmm2, xmm3
0000000142049198  0f59e3               mulps    xmm4, xmm3
000000014204919b  0f28c3               movaps   xmm0, xmm3
000000014204919e  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
00000001420491a2  0f28f3               movaps   xmm6, xmm3
00000001420491a5  410f59c1             mulps    xmm0, xmm9
00000001420491a9  450f28cd             movaps   xmm9, xmm13
00000001420491ad  440f594c0810         mulps    xmm9, xmmword ptr [rax + rcx + 0x10]
00000001420491b3  0fc6f3ff             shufps   xmm6, xmm3, 0xff
00000001420491b7  0f59ce               mulps    xmm1, xmm6
00000001420491ba  0fc6d3d2             shufps   xmm2, xmm3, 0xd2
00000001420491be  0f59542470           mulps    xmm2, xmmword ptr [rsp + 0x70]
00000001420491c3  440f59c7             mulps    xmm8, xmm7
00000001420491c7  0f5cd0               subps    xmm2, xmm0
00000001420491ca  410f28c3             movaps   xmm0, xmm11
00000001420491ce  0f59c3               mulps    xmm0, xmm3
00000001420491d1  0f281d18189d01       movaps   xmm3, xmmword ptr [rip + 0x19d1818]
00000001420491d8  0f58c8               addps    xmm1, xmm0
00000001420491db  0f28c4               movaps   xmm0, xmm4
00000001420491de  0fc6c400             shufps   xmm0, xmm4, 0
00000001420491e2  0f58d1               addps    xmm2, xmm1
00000001420491e5  0f28cc               movaps   xmm1, xmm4
00000001420491e8  0fc6cc55             shufps   xmm1, xmm4, 0x55
00000001420491ec  0f58c8               addps    xmm1, xmm0
00000001420491ef  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
00000001420491f3  410f28c3             movaps   xmm0, xmm11
00000001420491f7  0f59c6               mulps    xmm0, xmm6
00000001420491fa  0f55da               andnps   xmm3, xmm2
00000001420491fd  0f58cc               addps    xmm1, xmm4
0000000142049200  0f5cc1               subps    xmm0, xmm1
0000000142049203  0f28cf               movaps   xmm1, xmm7
0000000142049206  0fc6cfd2             shufps   xmm1, xmm7, 0xd2
000000014204920a  410f59cc             mulps    xmm1, xmm12
000000014204920e  0f5405db179d01       andps    xmm0, xmmword ptr [rip + 0x19d17db]
0000000142049215  0f56d8               orps     xmm3, xmm0
0000000142049218  0f28c7               movaps   xmm0, xmm7
000000014204921b  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
000000014204921f  0f28eb               movaps   xmm5, xmm3
0000000142049222  0f59442460           mulps    xmm0, xmmword ptr [rsp + 0x60]
0000000142049227  0f58eb               addps    xmm5, xmm3
000000014204922a  0f28e3               movaps   xmm4, xmm3
000000014204922d  0fc6e3fe             shufps   xmm4, xmm3, 0xfe
0000000142049231  0f5cc8               subps    xmm1, xmm0
0000000142049234  0f28f5               movaps   xmm6, xmm5
0000000142049237  0f28c3               movaps   xmm0, xmm3
000000014204923a  0fc6f5a5             shufps   xmm6, xmm5, 0xa5
000000014204923e  0fc6c341             shufps   xmm0, xmm3, 0x41
0000000142049242  0f59f0               mulps    xmm6, xmm0
0000000142049245  0f28c5               movaps   xmm0, xmm5
0000000142049248  410f58c8             addps    xmm1, xmm8
000000014204924c  0fc6c51a             shufps   xmm0, xmm5, 0x1a
0000000142049250  0fc6db00             shufps   xmm3, xmm3, 0
0000000142049254  0f59e0               mulps    xmm4, xmm0
0000000142049257  0fc6ed00             shufps   xmm5, xmm5, 0
000000014204925b  440f28c1             movaps   xmm8, xmm1
000000014204925f  0f59eb               mulps    xmm5, xmm3
0000000142049262  440fc6c1d2           shufps   xmm8, xmm1, 0xd2
0000000142049267  0f28de               movaps   xmm3, xmm6
000000014204926a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
000000014204926e  0f28c4               movaps   xmm0, xmm4
0000000142049271  0f594c2460           mulps    xmm1, xmmword ptr [rsp + 0x60]
0000000142049276  0f5705a3179d01       xorps    xmm0, xmmword ptr [rip + 0x19d17a3]
000000014204927d  450f59c4             mulps    xmm8, xmm12
0000000142049281  0fc6dd0d             shufps   xmm3, xmm5, 0xd
0000000142049285  0fc6db18             shufps   xmm3, xmm3, 0x18
0000000142049289  440f5cc1             subps    xmm8, xmm1
000000014204928d  0f28ce               movaps   xmm1, xmm6
0000000142049290  0f570d79179d01       xorps    xmm1, xmmword ptr [rip + 0x19d1779]
0000000142049297  0f5cc8               subps    xmm1, xmm0
000000014204929a  450f59c6             mulps    xmm8, xmm14
000000014204929e  0f580d1b3b2401       addps    xmm1, xmmword ptr [rip + 0x1243b1b]
00000001420492a5  440f58c7             addps    xmm8, xmm7
00000001420492a9  410f114ee0           movups   xmmword ptr [r14 - 0x20], xmm1
00000001420492ae  0f571d6b179d01       xorps    xmm3, xmmword ptr [rip + 0x19d176b]
00000001420492b5  450f59c5             mulps    xmm8, xmm13
00000001420492b9  450f58c7             addps    xmm8, xmm15
00000001420492bd  0f28c4               movaps   xmm0, xmm4
00000001420492c0  0f28d6               movaps   xmm2, xmm6
00000001420492c3  0fc6c431             shufps   xmm0, xmm4, 0x31
00000001420492c7  ffc7                 inc      edi
00000001420492c9  0f570560179d01       xorps    xmm0, xmmword ptr [rip + 0x19d1760]
00000001420492d0  4883c130             add      rcx, 0x30
00000001420492d4  0f5cd8               subps    xmm3, xmm0
00000001420492d7  0fc6d50e             shufps   xmm2, xmm5, 0xe
00000001420492db  0fc6e60e             shufps   xmm4, xmm6, 0xe
00000001420492df  410f28c1             movaps   xmm0, xmm9
00000001420492e3  0fc6c000             shufps   xmm0, xmm0, 0
00000001420492e7  0f59c1               mulps    xmm0, xmm1
00000001420492ea  410f28c9             movaps   xmm1, xmm9
00000001420492ee  0f581ddb3a2401       addps    xmm3, xmmword ptr [rip + 0x1243adb]
00000001420492f5  0fc6c955             shufps   xmm1, xmm1, 0x55
00000001420492f9  410f115ef0           movups   xmmword ptr [r14 - 0x10], xmm3
00000001420492fe  0f57152b179d01       xorps    xmm2, xmmword ptr [rip + 0x19d172b]
0000000142049305  0f572504179d01       xorps    xmm4, xmmword ptr [rip + 0x19d1704]
000000014204930c  0f5cd4               subps    xmm2, xmm4
000000014204930f  0f59cb               mulps    xmm1, xmm3
0000000142049312  0f5815c73a2401       addps    xmm2, xmmword ptr [rip + 0x1243ac7]
0000000142049319  410f1146e0           movups   xmmword ptr [r14 - 0x20], xmm0
000000014204931e  410f28c1             movaps   xmm0, xmm9
0000000142049322  410f114ef0           movups   xmmword ptr [r14 - 0x10], xmm1
0000000142049327  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
000000014204932b  0f59c2               mulps    xmm0, xmm2
000000014204932e  410f1106             movups   xmmword ptr [r14], xmm0
0000000142049332  450f114610           movups   xmmword ptr [r14 + 0x10], xmm8
0000000142049337  4983c640             add      r14, 0x40
000000014204933b  3bbe94000000         cmp      edi, dword ptr [rsi + 0x94]
0000000142049341  7d19                 jge      0x14204935c
0000000142049343  440f2835353a2401     movaps   xmm14, xmmword ptr [rip + 0x1243a35]
000000014204934b  440f28442450         movaps   xmm8, xmmword ptr [rsp + 0x50]
0000000142049351  440f284c2440         movaps   xmm9, xmmword ptr [rsp + 0x40]
0000000142049357  e924feffff           jmp      0x142049180
000000014204935c  0f28bc2490010000     movaps   xmm7, xmmword ptr [rsp + 0x190]
0000000142049364  440f288c2470010000   movaps   xmm9, xmmword ptr [rsp + 0x170]
000000014204936d  440f28942460010000   movaps   xmm10, xmmword ptr [rsp + 0x160]
0000000142049376  440f289c2450010000   movaps   xmm11, xmmword ptr [rsp + 0x150]
000000014204937f  0f28b424a0010000     movaps   xmm6, xmmword ptr [rsp + 0x1a0]
0000000142049387  440f28a42440010000   movaps   xmm12, xmmword ptr [rsp + 0x140]
0000000142049390  440f28842480010000   movaps   xmm8, xmmword ptr [rsp + 0x180]
0000000142049399  440f28ac2430010000   movaps   xmm13, xmmword ptr [rsp + 0x130]
00000001420493a2  440f28b42420010000   movaps   xmm14, xmmword ptr [rsp + 0x120]
00000001420493ab  440f28bc2410010000   movaps   xmm15, xmmword ptr [rsp + 0x110]
00000001420493b4  4c8d9c24b0010000     lea      r11, [rsp + 0x1b0]
00000001420493bc  498b5b28             mov      rbx, qword ptr [r11 + 0x28]
00000001420493c0  498b6b30             mov      rbp, qword ptr [r11 + 0x30]
00000001420493c4  498be3               mov      rsp, r11
00000001420493c7  415e                 pop      r14
00000001420493c9  5f                   pop      rdi
00000001420493ca  5e                   pop      rsi
00000001420493cb  c3                   ret      
