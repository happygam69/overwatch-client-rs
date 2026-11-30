; 0x142cf71d0..0x142cf7a82 linear .pdata disassembly
0000000142cf71d0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cf71d5  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000142cf71da  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142cf71df  4157                 push     r15
0000000142cf71e1  4881ecb0000000       sub      rsp, 0xb0
0000000142cf71e8  488b8424e8000000     mov      rax, qword ptr [rsp + 0xe8]
0000000142cf71f0  4d8bf0               mov      r14, r8
0000000142cf71f3  4c8bbc24e0000000     mov      r15, qword ptr [rsp + 0xe0]
0000000142cf71fb  4c8bda               mov      r11, rdx
0000000142cf71fe  4c897908             mov      qword ptr [rcx + 8], r15
0000000142cf7202  4c8bd1               mov      r10, rcx
0000000142cf7205  4c8901               mov      qword ptr [rcx], r8
0000000142cf7208  410f1001             movups   xmm0, xmmword ptr [r9]
0000000142cf720c  0f114110             movups   xmmword ptr [rcx + 0x10], xmm0
0000000142cf7210  410f104910           movups   xmm1, xmmword ptr [r9 + 0x10]
0000000142cf7215  0f114920             movups   xmmword ptr [rcx + 0x20], xmm1
0000000142cf7219  410f104120           movups   xmm0, xmmword ptr [r9 + 0x20]
0000000142cf721e  0f114130             movups   xmmword ptr [rcx + 0x30], xmm0
0000000142cf7222  410f104930           movups   xmm1, xmmword ptr [r9 + 0x30]
0000000142cf7227  0f114940             movups   xmmword ptr [rcx + 0x40], xmm1
0000000142cf722b  410f104140           movups   xmm0, xmmword ptr [r9 + 0x40]
0000000142cf7230  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
0000000142cf7234  410f104950           movups   xmm1, xmmword ptr [r9 + 0x50]
0000000142cf7239  0f114960             movups   xmmword ptr [rcx + 0x60], xmm1
0000000142cf723d  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cf7240  0f114170             movups   xmmword ptr [rcx + 0x70], xmm0
0000000142cf7244  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cf7248  0f118980000000       movups   xmmword ptr [rcx + 0x80], xmm1
0000000142cf724f  0f104020             movups   xmm0, xmmword ptr [rax + 0x20]
0000000142cf7253  0f118190000000       movups   xmmword ptr [rcx + 0x90], xmm0
0000000142cf725a  0f104830             movups   xmm1, xmmword ptr [rax + 0x30]
0000000142cf725e  0f1189a0000000       movups   xmmword ptr [rcx + 0xa0], xmm1
0000000142cf7265  0f104040             movups   xmm0, xmmword ptr [rax + 0x40]
0000000142cf7269  0f1181b0000000       movups   xmmword ptr [rcx + 0xb0], xmm0
0000000142cf7270  0f104850             movups   xmm1, xmmword ptr [rax + 0x50]
0000000142cf7274  0f1189c0000000       movups   xmmword ptr [rcx + 0xc0], xmm1
0000000142cf727b  0fb65a34             movzx    ebx, byte ptr [rdx + 0x34]
0000000142cf727f  80fbff               cmp      bl, 0xff
0000000142cf7282  7505                 jne      0x142cf7289
0000000142cf7284  4533c0               xor      r8d, r8d
0000000142cf7287  eb2a                 jmp      0x142cf72b3
0000000142cf7289  807a35ff             cmp      byte ptr [rdx + 0x35], 0xff
0000000142cf728d  0f84d5070000         je       0x142cf7a68
0000000142cf7293  807a36ff             cmp      byte ptr [rdx + 0x36], 0xff
0000000142cf7297  7508                 jne      0x142cf72a1
0000000142cf7299  41b802000000         mov      r8d, 2
0000000142cf729f  eb12                 jmp      0x142cf72b3
0000000142cf72a1  807a37ff             cmp      byte ptr [rdx + 0x37], 0xff
0000000142cf72a5  41b803000000         mov      r8d, 3
0000000142cf72ab  7406                 je       0x142cf72b3
0000000142cf72ad  41b804000000         mov      r8d, 4
0000000142cf72b3  410f105a50           movups   xmm3, xmmword ptr [r10 + 0x50]
0000000142cf72b8  ba36000000           mov      edx, 0x36
0000000142cf72bd  410f105220           movups   xmm2, xmmword ptr [r10 + 0x20]
0000000142cf72c2  0f28c3               movaps   xmm0, xmm3
0000000142cf72c5  0f282d34d72800       movaps   xmm5, xmmword ptr [rip + 0x28d734]
0000000142cf72cc  498bfb               mov      rdi, r11
0000000142cf72cf  488b8424f8000000     mov      rax, qword ptr [rsp + 0xf8]
0000000142cf72d7  b935000000           mov      ecx, 0x35
0000000142cf72dc  0f59c2               mulps    xmm0, xmm2
0000000142cf72df  4d8bcb               mov      r9, r11
0000000142cf72e2  0f29b424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm6
0000000142cf72ea  0f1030               movups   xmm6, xmmword ptr [rax]
0000000142cf72ed  0f29bc2490000000     movaps   xmmword ptr [rsp + 0x90], xmm7
0000000142cf72f5  0f28c8               movaps   xmm1, xmm0
0000000142cf72f8  440f29842480000000   movaps   xmmword ptr [rsp + 0x80], xmm8
0000000142cf7301  f3440f1005da372800   movss    xmm8, dword ptr [rip + 0x2837da]
0000000142cf730a  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf730e  0f58c8               addps    xmm1, xmm0
0000000142cf7311  440f29542460         movaps   xmmword ptr [rsp + 0x60], xmm10
0000000142cf7317  440f295c2450         movaps   xmmword ptr [rsp + 0x50], xmm11
0000000142cf731d  450f28d0             movaps   xmm10, xmm8
0000000142cf7321  440f29642440         movaps   xmmword ptr [rsp + 0x40], xmm12
0000000142cf7327  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000142cf732d  440f29742420         movaps   xmmword ptr [rsp + 0x20], xmm14
0000000142cf7333  66440f6f3564a42800   movdqa   xmm14, xmmword ptr [rip + 0x28a464]
0000000142cf733c  0f28c1               movaps   xmm0, xmm1
0000000142cf733f  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf7343  0f58c1               addps    xmm0, xmm1
0000000142cf7346  440f297c2410         movaps   xmmword ptr [rsp + 0x10], xmm15
0000000142cf734c  450f107a10           movups   xmm15, xmmword ptr [r10 + 0x10]
0000000142cf7351  0f28cd               movaps   xmm1, xmm5
0000000142cf7354  450f5c7a40           subps    xmm15, xmmword ptr [r10 + 0x40]
0000000142cf7359  0fc2c801             cmpltps  xmm1, xmm0
0000000142cf735d  0f28e1               movaps   xmm4, xmm1
0000000142cf7360  0f28c2               movaps   xmm0, xmm2
0000000142cf7363  0f54d1               andps    xmm2, xmm1
0000000142cf7366  440f59fe             mulps    xmm15, xmm6
0000000142cf736a  410f57c6             xorps    xmm0, xmm14
0000000142cf736e  0f55e0               andnps   xmm4, xmm0
0000000142cf7371  0f56e2               orps     xmm4, xmm2
0000000142cf7374  450f587a40           addps    xmm15, xmmword ptr [r10 + 0x40]
0000000142cf7379  0f5ce3               subps    xmm4, xmm3
0000000142cf737c  0f59e6               mulps    xmm4, xmm6
0000000142cf737f  0f58e3               addps    xmm4, xmm3
0000000142cf7382  410f105a30           movups   xmm3, xmmword ptr [r10 + 0x30]
0000000142cf7387  0f28c4               movaps   xmm0, xmm4
0000000142cf738a  0f59c4               mulps    xmm0, xmm4
0000000142cf738d  0f28c8               movaps   xmm1, xmm0
0000000142cf7390  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf7394  0f58c8               addps    xmm1, xmm0
0000000142cf7397  0f28c1               movaps   xmm0, xmm1
0000000142cf739a  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf739e  0f58c1               addps    xmm0, xmm1
0000000142cf73a1  0f28cb               movaps   xmm1, xmm3
0000000142cf73a4  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf73a8  f30f51c0             sqrtss   xmm0, xmm0
0000000142cf73ac  f3440f5ed0           divss    xmm10, xmm0
0000000142cf73b1  0f28c3               movaps   xmm0, xmm3
0000000142cf73b4  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cf73b9  440f59d4             mulps    xmm10, xmm4
0000000142cf73bd  410f59ca             mulps    xmm1, xmm10
0000000142cf73c1  410f28fa             movaps   xmm7, xmm10
0000000142cf73c5  410fc6fac9           shufps   xmm7, xmm10, 0xc9
0000000142cf73ca  450f28e2             movaps   xmm12, xmm10
0000000142cf73ce  0f59c7               mulps    xmm0, xmm7
0000000142cf73d1  450fc6e2ff           shufps   xmm12, xmm10, 0xff
0000000142cf73d6  0f5cc8               subps    xmm1, xmm0
0000000142cf73d9  0f28c3               movaps   xmm0, xmm3
0000000142cf73dc  410f59c4             mulps    xmm0, xmm12
0000000142cf73e0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf73e4  0f58c8               addps    xmm1, xmm0
0000000142cf73e7  0f28d1               movaps   xmm2, xmm1
0000000142cf73ea  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf73ee  410f59d2             mulps    xmm2, xmm10
0000000142cf73f2  0f59cf               mulps    xmm1, xmm7
0000000142cf73f5  0f5cd1               subps    xmm2, xmm1
0000000142cf73f8  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf73fc  0f58d2               addps    xmm2, xmm2
0000000142cf73ff  0f58d3               addps    xmm2, xmm3
0000000142cf7402  440f5cfa             subps    xmm15, xmm2
0000000142cf7406  410f109280000000     movups   xmm2, xmmword ptr [r10 + 0x80]
0000000142cf740e  410f109ab0000000     movups   xmm3, xmmword ptr [r10 + 0xb0]
0000000142cf7416  450f28d8             movaps   xmm11, xmm8
0000000142cf741a  0f28c3               movaps   xmm0, xmm3
0000000142cf741d  0f59c2               mulps    xmm0, xmm2
0000000142cf7420  0f28c8               movaps   xmm1, xmm0
0000000142cf7423  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf7427  0f58c8               addps    xmm1, xmm0
0000000142cf742a  0f28c1               movaps   xmm0, xmm1
0000000142cf742d  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf7431  0f58c1               addps    xmm0, xmm1
0000000142cf7434  0fc2e801             cmpltps  xmm5, xmm0
0000000142cf7438  0f28c2               movaps   xmm0, xmm2
0000000142cf743b  0f54d5               andps    xmm2, xmm5
0000000142cf743e  410f57c6             xorps    xmm0, xmm14
0000000142cf7442  0f28e5               movaps   xmm4, xmm5
0000000142cf7445  0f55e0               andnps   xmm4, xmm0
0000000142cf7448  0f56e2               orps     xmm4, xmm2
0000000142cf744b  0f5ce3               subps    xmm4, xmm3
0000000142cf744e  0f59e6               mulps    xmm4, xmm6
0000000142cf7451  0f58e3               addps    xmm4, xmm3
0000000142cf7454  410f109a90000000     movups   xmm3, xmmword ptr [r10 + 0x90]
0000000142cf745c  0f28c4               movaps   xmm0, xmm4
0000000142cf745f  0f59c4               mulps    xmm0, xmm4
0000000142cf7462  0f28c8               movaps   xmm1, xmm0
0000000142cf7465  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf7469  0f58c8               addps    xmm1, xmm0
0000000142cf746c  0f28c1               movaps   xmm0, xmm1
0000000142cf746f  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf7473  0f58c1               addps    xmm0, xmm1
0000000142cf7476  0f28cb               movaps   xmm1, xmm3
0000000142cf7479  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf747d  f30f51c0             sqrtss   xmm0, xmm0
0000000142cf7481  f3440f5ed8           divss    xmm11, xmm0
0000000142cf7486  0f28c3               movaps   xmm0, xmm3
0000000142cf7489  450fc6db00           shufps   xmm11, xmm11, 0
0000000142cf748e  440f59dc             mulps    xmm11, xmm4
0000000142cf7492  410f59cb             mulps    xmm1, xmm11
0000000142cf7496  410f28e3             movaps   xmm4, xmm11
0000000142cf749a  410fc6e3c9           shufps   xmm4, xmm11, 0xc9
0000000142cf749f  450f28eb             movaps   xmm13, xmm11
0000000142cf74a3  0f59c4               mulps    xmm0, xmm4
0000000142cf74a6  450fc6ebff           shufps   xmm13, xmm11, 0xff
0000000142cf74ab  0f5cc8               subps    xmm1, xmm0
0000000142cf74ae  0f28c3               movaps   xmm0, xmm3
0000000142cf74b1  410f59c5             mulps    xmm0, xmm13
0000000142cf74b5  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf74b9  0f58c8               addps    xmm1, xmm0
0000000142cf74bc  410f1082a0000000     movups   xmm0, xmmword ptr [r10 + 0xa0]
0000000142cf74c4  0f28d1               movaps   xmm2, xmm1
0000000142cf74c7  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf74cb  0f59cc               mulps    xmm1, xmm4
0000000142cf74ce  410f59d3             mulps    xmm2, xmm11
0000000142cf74d2  0f5cd1               subps    xmm2, xmm1
0000000142cf74d5  410f104a70           movups   xmm1, xmmword ptr [r10 + 0x70]
0000000142cf74da  0f5cc8               subps    xmm1, xmm0
0000000142cf74dd  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf74e1  0f59ce               mulps    xmm1, xmm6
0000000142cf74e4  0f58d2               addps    xmm2, xmm2
0000000142cf74e7  0f58c8               addps    xmm1, xmm0
0000000142cf74ea  0f58d3               addps    xmm2, xmm3
0000000142cf74ed  0f5cca               subps    xmm1, xmm2
0000000142cf74f0  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142cf74f4  4183f802             cmp      r8d, 2
0000000142cf74f8  0f8563010000         jne      0x142cf7661
0000000142cf74fe  410fb64339           movzx    eax, byte ptr [r11 + 0x39]
0000000142cf7503  41384338             cmp      byte ptr [r11 + 0x38], al
0000000142cf7507  0f85a8000000         jne      0x142cf75b5
0000000142cf750d  0f28d7               movaps   xmm2, xmm7
0000000142cf7510  41c782d000000001000000 mov      dword ptr [r10 + 0xd0], 1
0000000142cf751b  410f101b             movups   xmm3, xmmword ptr [r11]
0000000142cf751f  0f28cf               movaps   xmm1, xmm7
0000000142cf7522  410f5cdf             subps    xmm3, xmm15
0000000142cf7526  0f59d3               mulps    xmm2, xmm3
0000000142cf7529  0f28c3               movaps   xmm0, xmm3
0000000142cf752c  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cf7530  410f59c2             mulps    xmm0, xmm10
0000000142cf7534  0f5cd0               subps    xmm2, xmm0
0000000142cf7537  0f28c3               movaps   xmm0, xmm3
0000000142cf753a  410f59c4             mulps    xmm0, xmm12
0000000142cf753e  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf7542  0f58d0               addps    xmm2, xmm0
0000000142cf7545  0f59ca               mulps    xmm1, xmm2
0000000142cf7548  0f28c2               movaps   xmm0, xmm2
0000000142cf754b  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf754f  410f59c2             mulps    xmm0, xmm10
0000000142cf7553  0f5cc8               subps    xmm1, xmm0
0000000142cf7556  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf755a  0f58c9               addps    xmm1, xmm1
0000000142cf755d  0f58cb               addps    xmm1, xmm3
0000000142cf7560  410f118ae0000000     movups   xmmword ptr [r10 + 0xe0], xmm1
0000000142cf7568  0f28cf               movaps   xmm1, xmm7
0000000142cf756b  410f105320           movups   xmm2, xmmword ptr [r11 + 0x20]
0000000142cf7570  0f59ca               mulps    xmm1, xmm2
0000000142cf7573  0f28c2               movaps   xmm0, xmm2
0000000142cf7576  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf757a  410f59c2             mulps    xmm0, xmm10
0000000142cf757e  440f59e2             mulps    xmm12, xmm2
0000000142cf7582  0f5cc8               subps    xmm1, xmm0
0000000142cf7585  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7589  410f58cc             addps    xmm1, xmm12
0000000142cf758d  0f59f9               mulps    xmm7, xmm1
0000000142cf7590  0f28c1               movaps   xmm0, xmm1
0000000142cf7593  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf7597  410f59c2             mulps    xmm0, xmm10
0000000142cf759b  0f5cf8               subps    xmm7, xmm0
0000000142cf759e  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cf75a2  0f58ff               addps    xmm7, xmm7
0000000142cf75a5  0f58fa               addps    xmm7, xmm2
0000000142cf75a8  410f11baf0000000     movups   xmmword ptr [r10 + 0xf0], xmm7
0000000142cf75b0  e98a030000           jmp      0x142cf793f
0000000142cf75b5  0f28d4               movaps   xmm2, xmm4
0000000142cf75b8  41c782d000000002000000 mov      dword ptr [r10 + 0xd0], 2
0000000142cf75c3  410f105b10           movups   xmm3, xmmword ptr [r11 + 0x10]
0000000142cf75c8  0f5cd9               subps    xmm3, xmm1
0000000142cf75cb  0f28cc               movaps   xmm1, xmm4
0000000142cf75ce  0f59d3               mulps    xmm2, xmm3
0000000142cf75d1  0f28c3               movaps   xmm0, xmm3
0000000142cf75d4  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cf75d8  410f59c3             mulps    xmm0, xmm11
0000000142cf75dc  0f5cd0               subps    xmm2, xmm0
0000000142cf75df  410f28c5             movaps   xmm0, xmm13
0000000142cf75e3  0f59c3               mulps    xmm0, xmm3
0000000142cf75e6  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf75ea  0f58d0               addps    xmm2, xmm0
0000000142cf75ed  0f59ca               mulps    xmm1, xmm2
0000000142cf75f0  0f28c2               movaps   xmm0, xmm2
0000000142cf75f3  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf75f7  410f59c3             mulps    xmm0, xmm11
0000000142cf75fb  0f5cc8               subps    xmm1, xmm0
0000000142cf75fe  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7602  0f58c9               addps    xmm1, xmm1
0000000142cf7605  0f58cb               addps    xmm1, xmm3
0000000142cf7608  410f118ae0000000     movups   xmmword ptr [r10 + 0xe0], xmm1
0000000142cf7610  0f28cc               movaps   xmm1, xmm4
0000000142cf7613  410f105320           movups   xmm2, xmmword ptr [r11 + 0x20]
0000000142cf7618  0f59ca               mulps    xmm1, xmm2
0000000142cf761b  0f28c2               movaps   xmm0, xmm2
0000000142cf761e  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf7622  410f59c3             mulps    xmm0, xmm11
0000000142cf7626  440f59ea             mulps    xmm13, xmm2
0000000142cf762a  0f5cc8               subps    xmm1, xmm0
0000000142cf762d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7631  410f58cd             addps    xmm1, xmm13
0000000142cf7635  0f59e1               mulps    xmm4, xmm1
0000000142cf7638  0f28c1               movaps   xmm0, xmm1
0000000142cf763b  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf763f  410f59c3             mulps    xmm0, xmm11
0000000142cf7643  0f5ce0               subps    xmm4, xmm0
0000000142cf7646  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf764a  0f58e4               addps    xmm4, xmm4
0000000142cf764d  0f58e2               addps    xmm4, xmm2
0000000142cf7650  410f57e6             xorps    xmm4, xmm14
0000000142cf7654  410f11a2f0000000     movups   xmmword ptr [r10 + 0xf0], xmm4
0000000142cf765c  e9de020000           jmp      0x142cf793f
0000000142cf7661  4183f803             cmp      r8d, 3
0000000142cf7665  0f85d4020000         jne      0x142cf793f
0000000142cf766b  0fb60417             movzx    eax, byte ptr [rdi + rdx]
0000000142cf766f  410fb67b38           movzx    edi, byte ptr [r11 + 0x38]
0000000142cf7674  410fb65339           movzx    edx, byte ptr [r11 + 0x39]
0000000142cf7679  4889b424c0000000     mov      qword ptr [rsp + 0xc0], rsi
0000000142cf7681  488bf3               mov      rsi, rbx
0000000142cf7684  420fb61c09           movzx    ebx, byte ptr [rcx + r9]
0000000142cf7689  458bc8               mov      r9d, r8d
0000000142cf768c  410fb64b3a           movzx    ecx, byte ptr [r11 + 0x3a]
0000000142cf7691  3bf3                 cmp      esi, ebx
0000000142cf7693  740a                 je       0x142cf769f
0000000142cf7695  3bf0                 cmp      esi, eax
0000000142cf7697  7414                 je       0x142cf76ad
0000000142cf7699  3bd8                 cmp      ebx, eax
0000000142cf769b  7516                 jne      0x142cf76b3
0000000142cf769d  eb0e                 jmp      0x142cf76ad
0000000142cf769f  3bd8                 cmp      ebx, eax
0000000142cf76a1  7508                 jne      0x142cf76ab
0000000142cf76a3  41b901000000         mov      r9d, 1
0000000142cf76a9  eb08                 jmp      0x142cf76b3
0000000142cf76ab  8bd8                 mov      ebx, eax
0000000142cf76ad  41b902000000         mov      r9d, 2
0000000142cf76b3  3bfa                 cmp      edi, edx
0000000142cf76b5  740a                 je       0x142cf76c1
0000000142cf76b7  3bf9                 cmp      edi, ecx
0000000142cf76b9  7414                 je       0x142cf76cf
0000000142cf76bb  3bd1                 cmp      edx, ecx
0000000142cf76bd  7516                 jne      0x142cf76d5
0000000142cf76bf  eb0e                 jmp      0x142cf76cf
0000000142cf76c1  3bd1                 cmp      edx, ecx
0000000142cf76c3  7508                 jne      0x142cf76cd
0000000142cf76c5  41b801000000         mov      r8d, 1
0000000142cf76cb  eb08                 jmp      0x142cf76d5
0000000142cf76cd  8bd1                 mov      edx, ecx
0000000142cf76cf  41b802000000         mov      r8d, 2
0000000142cf76d5  440f294c2470         movaps   xmmword ptr [rsp + 0x70], xmm9
0000000142cf76db  4183f902             cmp      r9d, 2
0000000142cf76df  0f8575010000         jne      0x142cf785a
0000000142cf76e5  453bc1               cmp      r8d, r9d
0000000142cf76e8  0f856c010000         jne      0x142cf785a
0000000142cf76ee  80bc24f000000000     cmp      byte ptr [rsp + 0xf0], 0
0000000142cf76f6  0f845e010000         je       0x142cf785a
0000000142cf76fc  41c782d000000003000000 mov      dword ptr [r10 + 0xd0], 3
0000000142cf7707  488bc7               mov      rax, rdi
0000000142cf770a  498b0f               mov      rcx, qword ptr [r15]
0000000142cf770d  4803c0               add      rax, rax
0000000142cf7710  0f1004c1             movups   xmm0, xmmword ptr [rcx + rax*8]
0000000142cf7714  8bc2                 mov      eax, edx
0000000142cf7716  498b16               mov      rdx, qword ptr [r14]
0000000142cf7719  4803c0               add      rax, rax
0000000142cf771c  440f100cc1           movups   xmm9, xmmword ptr [rcx + rax*8]
0000000142cf7721  488bc6               mov      rax, rsi
0000000142cf7724  440f5cc8             subps    xmm9, xmm0
0000000142cf7728  8bcb                 mov      ecx, ebx
0000000142cf772a  4803c9               add      rcx, rcx
0000000142cf772d  4803c0               add      rax, rax
0000000142cf7730  0f28c4               movaps   xmm0, xmm4
0000000142cf7733  0f101cca             movups   xmm3, xmmword ptr [rdx + rcx*8]
0000000142cf7737  410f28c9             movaps   xmm1, xmm9
0000000142cf773b  0f5c1cc2             subps    xmm3, xmmword ptr [rdx + rax*8]
0000000142cf773f  410f59c1             mulps    xmm0, xmm9
0000000142cf7743  410fc6c9c9           shufps   xmm1, xmm9, 0xc9
0000000142cf7748  410f59cb             mulps    xmm1, xmm11
0000000142cf774c  410f119a00010000     movups   xmmword ptr [r10 + 0x100], xmm3
0000000142cf7754  450f118a10010000     movups   xmmword ptr [r10 + 0x110], xmm9
0000000142cf775c  410f106b20           movups   xmm5, xmmword ptr [r11 + 0x20]
0000000142cf7761  0f5cc8               subps    xmm1, xmm0
0000000142cf7764  410f11aaf0000000     movups   xmmword ptr [r10 + 0xf0], xmm5
0000000142cf776c  410f28c5             movaps   xmm0, xmm13
0000000142cf7770  410f59c1             mulps    xmm0, xmm9
0000000142cf7774  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7778  0f58c8               addps    xmm1, xmm0
0000000142cf777b  0f28c4               movaps   xmm0, xmm4
0000000142cf777e  0f59c1               mulps    xmm0, xmm1
0000000142cf7781  0f28f1               movaps   xmm6, xmm1
0000000142cf7784  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cf7788  0f28cb               movaps   xmm1, xmm3
0000000142cf778b  410f59f3             mulps    xmm6, xmm11
0000000142cf778f  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf7793  410f59ca             mulps    xmm1, xmm10
0000000142cf7797  0f5cf0               subps    xmm6, xmm0
0000000142cf779a  0f28c7               movaps   xmm0, xmm7
0000000142cf779d  0f59c3               mulps    xmm0, xmm3
0000000142cf77a0  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf77a4  0f5cc8               subps    xmm1, xmm0
0000000142cf77a7  410f28c4             movaps   xmm0, xmm12
0000000142cf77ab  0f59c3               mulps    xmm0, xmm3
0000000142cf77ae  0f58f6               addps    xmm6, xmm6
0000000142cf77b1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf77b5  0f58c8               addps    xmm1, xmm0
0000000142cf77b8  410f58f1             addps    xmm6, xmm9
0000000142cf77bc  0f28d1               movaps   xmm2, xmm1
0000000142cf77bf  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf77c3  410f59d2             mulps    xmm2, xmm10
0000000142cf77c7  0f59cf               mulps    xmm1, xmm7
0000000142cf77ca  0f5cd1               subps    xmm2, xmm1
0000000142cf77cd  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf77d1  0f58d2               addps    xmm2, xmm2
0000000142cf77d4  0f58d3               addps    xmm2, xmm3
0000000142cf77d7  0f28c2               movaps   xmm0, xmm2
0000000142cf77da  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf77de  0f59c6               mulps    xmm0, xmm6
0000000142cf77e1  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf77e5  0f59f2               mulps    xmm6, xmm2
0000000142cf77e8  0f5cf0               subps    xmm6, xmm0
0000000142cf77eb  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf77ef  0f28d6               movaps   xmm2, xmm6
0000000142cf77f2  0f59d6               mulps    xmm2, xmm6
0000000142cf77f5  0f28ca               movaps   xmm1, xmm2
0000000142cf77f8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf77fc  f30f58d1             addss    xmm2, xmm1
0000000142cf7800  0f28c1               movaps   xmm0, xmm1
0000000142cf7803  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf7807  f30f58d0             addss    xmm2, xmm0
0000000142cf780b  0f2f1506904100       comiss   xmm2, dword ptr [rip + 0x419006]
0000000142cf7812  7642                 jbe      0x142cf7856
0000000142cf7814  0f59ee               mulps    xmm5, xmm6
0000000142cf7817  0f28cd               movaps   xmm1, xmm5
0000000142cf781a  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cf781e  f30f58e9             addss    xmm5, xmm1
0000000142cf7822  0f28c1               movaps   xmm0, xmm1
0000000142cf7825  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf7829  f30f58e8             addss    xmm5, xmm0
0000000142cf782d  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cf7831  0fc22dc7d1280001     cmpltps  xmm5, xmmword ptr [rip + 0x28d1c7]
0000000142cf7839  0f50c5               movmskps eax, xmm5
0000000142cf783c  83f80f               cmp      eax, 0xf
0000000142cf783f  0f85ec000000         jne      0x142cf7931
0000000142cf7845  450f57ce             xorps    xmm9, xmm14
0000000142cf7849  450f118a10010000     movups   xmmword ptr [r10 + 0x110], xmm9
0000000142cf7851  e9db000000           jmp      0x142cf7931
0000000142cf7856  0f280c24             movaps   xmm1, xmmword ptr [rsp]
0000000142cf785a  453bc8               cmp      r9d, r8d
0000000142cf785d  0f8233010000         jb       0x142cf7996
0000000142cf7863  41c782d000000001000000 mov      dword ptr [r10 + 0xd0], 1
0000000142cf786e  0f28df               movaps   xmm3, xmm7
0000000142cf7871  410f1013             movups   xmm2, xmmword ptr [r11]
0000000142cf7875  410f5cd7             subps    xmm2, xmm15
0000000142cf7879  0f28c2               movaps   xmm0, xmm2
0000000142cf787c  0f28ca               movaps   xmm1, xmm2
0000000142cf787f  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf7883  410f59c2             mulps    xmm0, xmm10
0000000142cf7887  0f59cf               mulps    xmm1, xmm7
0000000142cf788a  0f5cc8               subps    xmm1, xmm0
0000000142cf788d  0f28c2               movaps   xmm0, xmm2
0000000142cf7890  410f59c4             mulps    xmm0, xmm12
0000000142cf7894  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7898  0f58c8               addps    xmm1, xmm0
0000000142cf789b  0f28c1               movaps   xmm0, xmm1
0000000142cf789e  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf78a2  410f59c2             mulps    xmm0, xmm10
0000000142cf78a6  0f59cf               mulps    xmm1, xmm7
0000000142cf78a9  0f5cc8               subps    xmm1, xmm0
0000000142cf78ac  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf78b0  0f58c9               addps    xmm1, xmm1
0000000142cf78b3  0f58ca               addps    xmm1, xmm2
0000000142cf78b6  410f118ae0000000     movups   xmmword ptr [r10 + 0xe0], xmm1
0000000142cf78be  410f105320           movups   xmm2, xmmword ptr [r11 + 0x20]
0000000142cf78c3  0f59da               mulps    xmm3, xmm2
0000000142cf78c6  0f28c2               movaps   xmm0, xmm2
0000000142cf78c9  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf78cd  410f59c2             mulps    xmm0, xmm10
0000000142cf78d1  440f59e2             mulps    xmm12, xmm2
0000000142cf78d5  0f5cd8               subps    xmm3, xmm0
0000000142cf78d8  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf78dc  410f58dc             addps    xmm3, xmm12
0000000142cf78e0  0f28c3               movaps   xmm0, xmm3
0000000142cf78e3  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cf78e7  0f59df               mulps    xmm3, xmm7
0000000142cf78ea  410f59c2             mulps    xmm0, xmm10
0000000142cf78ee  0f5cd8               subps    xmm3, xmm0
0000000142cf78f1  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf78f5  0f58db               addps    xmm3, xmm3
0000000142cf78f8  0f58da               addps    xmm3, xmm2
0000000142cf78fb  0f28d3               movaps   xmm2, xmm3
0000000142cf78fe  0f59d3               mulps    xmm2, xmm3
0000000142cf7901  0f28ca               movaps   xmm1, xmm2
0000000142cf7904  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf7908  f30f58d1             addss    xmm2, xmm1
0000000142cf790c  0f28c1               movaps   xmm0, xmm1
0000000142cf790f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf7913  f30f58d0             addss    xmm2, xmm0
0000000142cf7917  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf791b  f3440f5ec2           divss    xmm8, xmm2
0000000142cf7920  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cf7925  440f59c3             mulps    xmm8, xmm3
0000000142cf7929  450f1182f0000000     movups   xmmword ptr [r10 + 0xf0], xmm8
0000000142cf7931  440f284c2470         movaps   xmm9, xmmword ptr [rsp + 0x70]
0000000142cf7937  488bb424c0000000     mov      rsi, qword ptr [rsp + 0xc0]
0000000142cf793f  440f28642440         movaps   xmm12, xmmword ptr [rsp + 0x40]
0000000142cf7945  440f285c2450         movaps   xmm11, xmmword ptr [rsp + 0x50]
0000000142cf794b  440f28542460         movaps   xmm10, xmmword ptr [rsp + 0x60]
0000000142cf7951  440f286c2430         movaps   xmm13, xmmword ptr [rsp + 0x30]
0000000142cf7957  440f28842480000000   movaps   xmm8, xmmword ptr [rsp + 0x80]
0000000142cf7960  0f28bc2490000000     movaps   xmm7, xmmword ptr [rsp + 0x90]
0000000142cf7968  0f28b424a0000000     movaps   xmm6, xmmword ptr [rsp + 0xa0]
0000000142cf7970  440f28742420         movaps   xmm14, xmmword ptr [rsp + 0x20]
0000000142cf7976  440f287c2410         movaps   xmm15, xmmword ptr [rsp + 0x10]
0000000142cf797c  4c8d9c24b0000000     lea      r11, [rsp + 0xb0]
0000000142cf7984  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
0000000142cf7988  498b7b20             mov      rdi, qword ptr [r11 + 0x20]
0000000142cf798c  4d8b7328             mov      r14, qword ptr [r11 + 0x28]
0000000142cf7990  498be3               mov      rsp, r11
0000000142cf7993  415f                 pop      r15
0000000142cf7995  c3                   ret      
0000000142cf7996  0f28d4               movaps   xmm2, xmm4
0000000142cf7999  41c782d000000002000000 mov      dword ptr [r10 + 0xd0], 2
0000000142cf79a4  410f105b10           movups   xmm3, xmmword ptr [r11 + 0x10]
0000000142cf79a9  0f5cd9               subps    xmm3, xmm1
0000000142cf79ac  0f28cc               movaps   xmm1, xmm4
0000000142cf79af  0f59d3               mulps    xmm2, xmm3
0000000142cf79b2  0f28c3               movaps   xmm0, xmm3
0000000142cf79b5  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cf79b9  410f59c3             mulps    xmm0, xmm11
0000000142cf79bd  0f5cd0               subps    xmm2, xmm0
0000000142cf79c0  410f28c5             movaps   xmm0, xmm13
0000000142cf79c4  0f59c3               mulps    xmm0, xmm3
0000000142cf79c7  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf79cb  0f58d0               addps    xmm2, xmm0
0000000142cf79ce  0f59ca               mulps    xmm1, xmm2
0000000142cf79d1  0f28c2               movaps   xmm0, xmm2
0000000142cf79d4  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf79d8  410f59c3             mulps    xmm0, xmm11
0000000142cf79dc  0f5cc8               subps    xmm1, xmm0
0000000142cf79df  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf79e3  0f58c9               addps    xmm1, xmm1
0000000142cf79e6  0f58cb               addps    xmm1, xmm3
0000000142cf79e9  410f118ae0000000     movups   xmmword ptr [r10 + 0xe0], xmm1
0000000142cf79f1  0f28cc               movaps   xmm1, xmm4
0000000142cf79f4  410f105320           movups   xmm2, xmmword ptr [r11 + 0x20]
0000000142cf79f9  0f59ca               mulps    xmm1, xmm2
0000000142cf79fc  0f28c2               movaps   xmm0, xmm2
0000000142cf79ff  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf7a03  410f59c3             mulps    xmm0, xmm11
0000000142cf7a07  440f59ea             mulps    xmm13, xmm2
0000000142cf7a0b  0f5cc8               subps    xmm1, xmm0
0000000142cf7a0e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7a12  410f58cd             addps    xmm1, xmm13
0000000142cf7a16  0f59e1               mulps    xmm4, xmm1
0000000142cf7a19  0f28c1               movaps   xmm0, xmm1
0000000142cf7a1c  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf7a20  410f59c3             mulps    xmm0, xmm11
0000000142cf7a24  0f5ce0               subps    xmm4, xmm0
0000000142cf7a27  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf7a2b  0f58e4               addps    xmm4, xmm4
0000000142cf7a2e  0f58e2               addps    xmm4, xmm2
0000000142cf7a31  410f57e6             xorps    xmm4, xmm14
0000000142cf7a35  0f28d4               movaps   xmm2, xmm4
0000000142cf7a38  0f59d4               mulps    xmm2, xmm4
0000000142cf7a3b  0f28ca               movaps   xmm1, xmm2
0000000142cf7a3e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf7a42  f30f58d1             addss    xmm2, xmm1
0000000142cf7a46  0f28c1               movaps   xmm0, xmm1
0000000142cf7a49  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf7a4d  f30f58d0             addss    xmm2, xmm0
0000000142cf7a51  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf7a55  f3440f5ec2           divss    xmm8, xmm2
0000000142cf7a5a  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cf7a5f  440f59c4             mulps    xmm8, xmm4
0000000142cf7a63  e9c1feffff           jmp      0x142cf7929
0000000142cf7a68  4533c0               xor      r8d, r8d
0000000142cf7a6b  448981d0000000       mov      dword ptr [rcx + 0xd0], r8d
0000000142cf7a72  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142cf7a76  0f1181f0000000       movups   xmmword ptr [rcx + 0xf0], xmm0
0000000142cf7a7d  e9fafeffff           jmp      0x142cf797c
