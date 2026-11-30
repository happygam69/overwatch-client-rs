; 0x142cf6860..0x142cf71d0 linear .pdata disassembly
0000000142cf6860  488bc4               mov      rax, rsp
0000000142cf6863  48895808             mov      qword ptr [rax + 8], rbx
0000000142cf6867  48897010             mov      qword ptr [rax + 0x10], rsi
0000000142cf686b  48897818             mov      qword ptr [rax + 0x18], rdi
0000000142cf686f  4c897020             mov      qword ptr [rax + 0x20], r14
0000000142cf6873  55                   push     rbp
0000000142cf6874  488d68a9             lea      rbp, [rax - 0x57]
0000000142cf6878  4881ec00010000       sub      rsp, 0x100
0000000142cf687f  0f105950             movups   xmm3, xmmword ptr [rcx + 0x50]
0000000142cf6883  498bf9               mov      rdi, r9
0000000142cf6886  0f105120             movups   xmm2, xmmword ptr [rcx + 0x20]
0000000142cf688a  0f28c3               movaps   xmm0, xmm3
0000000142cf688d  0f59c2               mulps    xmm0, xmm2
0000000142cf6890  498bf0               mov      rsi, r8
0000000142cf6893  4c8bf2               mov      r14, rdx
0000000142cf6896  488bd9               mov      rbx, rcx
0000000142cf6899  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cf689d  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cf68a1  f30f103d3b422800     movss    xmm7, dword ptr [rip + 0x28423b]
0000000142cf68a9  0f28c8               movaps   xmm1, xmm0
0000000142cf68ac  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cf68b1  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf68b5  0f58c8               addps    xmm1, xmm0
0000000142cf68b8  440f104110           movups   xmm8, xmmword ptr [rcx + 0x10]
0000000142cf68bd  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cf68c2  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cf68c7  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cf68cc  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cf68d1  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142cf68d9  440f29742470         movaps   xmmword ptr [rsp + 0x70], xmm14
0000000142cf68df  440f297c2460         movaps   xmmword ptr [rsp + 0x60], xmm15
0000000142cf68e5  0f28c1               movaps   xmm0, xmm1
0000000142cf68e8  66440f6f0dafae2800   movdqa   xmm9, xmmword ptr [rip + 0x28aeaf]
0000000142cf68f1  440f28e7             movaps   xmm12, xmm7
0000000142cf68f5  488b457f             mov      rax, qword ptr [rbp + 0x7f]
0000000142cf68f9  440f5c4140           subps    xmm8, xmmword ptr [rcx + 0x40]
0000000142cf68fe  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf6902  0f58c1               addps    xmm0, xmm1
0000000142cf6905  0f280df4e02800       movaps   xmm1, xmmword ptr [rip + 0x28e0f4]
0000000142cf690c  0f1030               movups   xmm6, xmmword ptr [rax]
0000000142cf690f  440f59c6             mulps    xmm8, xmm6
0000000142cf6913  0fc2c801             cmpltps  xmm1, xmm0
0000000142cf6917  0f28e1               movaps   xmm4, xmm1
0000000142cf691a  0f28c2               movaps   xmm0, xmm2
0000000142cf691d  0f54d1               andps    xmm2, xmm1
0000000142cf6920  410f57c1             xorps    xmm0, xmm9
0000000142cf6924  440f584140           addps    xmm8, xmmword ptr [rcx + 0x40]
0000000142cf6929  0f55e0               andnps   xmm4, xmm0
0000000142cf692c  0f56e2               orps     xmm4, xmm2
0000000142cf692f  0f5ce3               subps    xmm4, xmm3
0000000142cf6932  0f59e6               mulps    xmm4, xmm6
0000000142cf6935  0f58e3               addps    xmm4, xmm3
0000000142cf6938  0f105930             movups   xmm3, xmmword ptr [rcx + 0x30]
0000000142cf693c  0f28c4               movaps   xmm0, xmm4
0000000142cf693f  0f59c4               mulps    xmm0, xmm4
0000000142cf6942  0f28c8               movaps   xmm1, xmm0
0000000142cf6945  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf6949  0f58c8               addps    xmm1, xmm0
0000000142cf694c  0f28c1               movaps   xmm0, xmm1
0000000142cf694f  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf6953  0f58c1               addps    xmm0, xmm1
0000000142cf6956  0f28cb               movaps   xmm1, xmm3
0000000142cf6959  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf695d  f30f51c0             sqrtss   xmm0, xmm0
0000000142cf6961  f3440f5ee0           divss    xmm12, xmm0
0000000142cf6966  0f28c3               movaps   xmm0, xmm3
0000000142cf6969  450fc6e400           shufps   xmm12, xmm12, 0
0000000142cf696e  440f59e4             mulps    xmm12, xmm4
0000000142cf6972  410f59cc             mulps    xmm1, xmm12
0000000142cf6976  450f28dc             movaps   xmm11, xmm12
0000000142cf697a  450fc6dcc9           shufps   xmm11, xmm12, 0xc9
0000000142cf697f  450f28f4             movaps   xmm14, xmm12
0000000142cf6983  410f59c3             mulps    xmm0, xmm11
0000000142cf6987  450fc6f4ff           shufps   xmm14, xmm12, 0xff
0000000142cf698c  0f5cc8               subps    xmm1, xmm0
0000000142cf698f  0f28c3               movaps   xmm0, xmm3
0000000142cf6992  410f59c6             mulps    xmm0, xmm14
0000000142cf6996  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf699a  0f58c8               addps    xmm1, xmm0
0000000142cf699d  0f28d1               movaps   xmm2, xmm1
0000000142cf69a0  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf69a4  410f59d4             mulps    xmm2, xmm12
0000000142cf69a8  410f59cb             mulps    xmm1, xmm11
0000000142cf69ac  0f5cd1               subps    xmm2, xmm1
0000000142cf69af  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf69b3  0f58d2               addps    xmm2, xmm2
0000000142cf69b6  0f58d3               addps    xmm2, xmm3
0000000142cf69b9  440f5cc2             subps    xmm8, xmm2
0000000142cf69bd  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142cf69c3  0f10a1b0000000       movups   xmm4, xmmword ptr [rcx + 0xb0]
0000000142cf69ca  440f28ef             movaps   xmm13, xmm7
0000000142cf69ce  0f109980000000       movups   xmm3, xmmword ptr [rcx + 0x80]
0000000142cf69d5  0f28c4               movaps   xmm0, xmm4
0000000142cf69d8  0f281521e02800       movaps   xmm2, xmmword ptr [rip + 0x28e021]
0000000142cf69df  0f59c3               mulps    xmm0, xmm3
0000000142cf69e2  0f28c8               movaps   xmm1, xmm0
0000000142cf69e5  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf69e9  0f58c8               addps    xmm1, xmm0
0000000142cf69ec  0f28c1               movaps   xmm0, xmm1
0000000142cf69ef  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf69f3  0f58c1               addps    xmm0, xmm1
0000000142cf69f6  0fc2d001             cmpltps  xmm2, xmm0
0000000142cf69fa  0f28ea               movaps   xmm5, xmm2
0000000142cf69fd  0f28c3               movaps   xmm0, xmm3
0000000142cf6a00  410f57c1             xorps    xmm0, xmm9
0000000142cf6a04  0f54da               andps    xmm3, xmm2
0000000142cf6a07  0f55e8               andnps   xmm5, xmm0
0000000142cf6a0a  0f56eb               orps     xmm5, xmm3
0000000142cf6a0d  0f109990000000       movups   xmm3, xmmword ptr [rcx + 0x90]
0000000142cf6a14  0f5cec               subps    xmm5, xmm4
0000000142cf6a17  0f59ee               mulps    xmm5, xmm6
0000000142cf6a1a  0f58ec               addps    xmm5, xmm4
0000000142cf6a1d  0f28c5               movaps   xmm0, xmm5
0000000142cf6a20  0f59c5               mulps    xmm0, xmm5
0000000142cf6a23  0f28c8               movaps   xmm1, xmm0
0000000142cf6a26  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf6a2a  0f58c8               addps    xmm1, xmm0
0000000142cf6a2d  0f28c1               movaps   xmm0, xmm1
0000000142cf6a30  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf6a34  0f58c1               addps    xmm0, xmm1
0000000142cf6a37  0f28cb               movaps   xmm1, xmm3
0000000142cf6a3a  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf6a3e  f30f51c0             sqrtss   xmm0, xmm0
0000000142cf6a42  f3440f5ee8           divss    xmm13, xmm0
0000000142cf6a47  0f28c3               movaps   xmm0, xmm3
0000000142cf6a4a  450fc6ed00           shufps   xmm13, xmm13, 0
0000000142cf6a4f  440f59ed             mulps    xmm13, xmm5
0000000142cf6a53  410f59cd             mulps    xmm1, xmm13
0000000142cf6a57  450f28d5             movaps   xmm10, xmm13
0000000142cf6a5b  450fc6d5c9           shufps   xmm10, xmm13, 0xc9
0000000142cf6a60  450f28fd             movaps   xmm15, xmm13
0000000142cf6a64  410f59c2             mulps    xmm0, xmm10
0000000142cf6a68  450fc6fdff           shufps   xmm15, xmm13, 0xff
0000000142cf6a6d  0f5cc8               subps    xmm1, xmm0
0000000142cf6a70  0f28c3               movaps   xmm0, xmm3
0000000142cf6a73  410f59c7             mulps    xmm0, xmm15
0000000142cf6a77  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6a7b  0f58c8               addps    xmm1, xmm0
0000000142cf6a7e  0f1081a0000000       movups   xmm0, xmmword ptr [rcx + 0xa0]
0000000142cf6a85  0f28d1               movaps   xmm2, xmm1
0000000142cf6a88  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf6a8c  410f59ca             mulps    xmm1, xmm10
0000000142cf6a90  410f59d5             mulps    xmm2, xmm13
0000000142cf6a94  0f5cd1               subps    xmm2, xmm1
0000000142cf6a97  0f104970             movups   xmm1, xmmword ptr [rcx + 0x70]
0000000142cf6a9b  8b89d0000000         mov      ecx, dword ptr [rcx + 0xd0]
0000000142cf6aa1  0f5cc8               subps    xmm1, xmm0
0000000142cf6aa4  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf6aa8  0f59ce               mulps    xmm1, xmm6
0000000142cf6aab  0f58d2               addps    xmm2, xmm2
0000000142cf6aae  0f58c8               addps    xmm1, xmm0
0000000142cf6ab1  0f58d3               addps    xmm2, xmm3
0000000142cf6ab4  0f5cca               subps    xmm1, xmm2
0000000142cf6ab7  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142cf6abc  85c9                 test     ecx, ecx
0000000142cf6abe  0f8446050000         je       0x142cf700a
0000000142cf6ac4  83e901               sub      ecx, 1
0000000142cf6ac7  0f84ec030000         je       0x142cf6eb9
0000000142cf6acd  83e901               sub      ecx, 1
0000000142cf6ad0  0f8493020000         je       0x142cf6d69
0000000142cf6ad6  83f901               cmp      ecx, 1
0000000142cf6ad9  0f856b020000         jne      0x142cf6d4a
0000000142cf6adf  0f109310010000       movups   xmm2, xmmword ptr [rbx + 0x110]
0000000142cf6ae6  410f28c2             movaps   xmm0, xmm10
0000000142cf6aea  0f109b00010000       movups   xmm3, xmmword ptr [rbx + 0x100]
0000000142cf6af1  0f28ca               movaps   xmm1, xmm2
0000000142cf6af4  0f59c2               mulps    xmm0, xmm2
0000000142cf6af7  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6afb  410f59cd             mulps    xmm1, xmm13
0000000142cf6aff  0f5cc8               subps    xmm1, xmm0
0000000142cf6b02  410f28c7             movaps   xmm0, xmm15
0000000142cf6b06  0f59c2               mulps    xmm0, xmm2
0000000142cf6b09  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6b0d  0f58c8               addps    xmm1, xmm0
0000000142cf6b10  410f28c2             movaps   xmm0, xmm10
0000000142cf6b14  0f59c1               mulps    xmm0, xmm1
0000000142cf6b17  0f28e1               movaps   xmm4, xmm1
0000000142cf6b1a  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf6b1e  0f28cb               movaps   xmm1, xmm3
0000000142cf6b21  410f59e5             mulps    xmm4, xmm13
0000000142cf6b25  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf6b29  410f59cc             mulps    xmm1, xmm12
0000000142cf6b2d  0f5ce0               subps    xmm4, xmm0
0000000142cf6b30  410f28c3             movaps   xmm0, xmm11
0000000142cf6b34  0f59c3               mulps    xmm0, xmm3
0000000142cf6b37  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf6b3b  0f5cc8               subps    xmm1, xmm0
0000000142cf6b3e  410f28c6             movaps   xmm0, xmm14
0000000142cf6b42  0f59c3               mulps    xmm0, xmm3
0000000142cf6b45  0f58e4               addps    xmm4, xmm4
0000000142cf6b48  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6b4c  0f58e2               addps    xmm4, xmm2
0000000142cf6b4f  0f58c8               addps    xmm1, xmm0
0000000142cf6b52  410f28c3             movaps   xmm0, xmm11
0000000142cf6b56  0f59c1               mulps    xmm0, xmm1
0000000142cf6b59  0f28d1               movaps   xmm2, xmm1
0000000142cf6b5c  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf6b60  410f59d4             mulps    xmm2, xmm12
0000000142cf6b64  0f5cd0               subps    xmm2, xmm0
0000000142cf6b67  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf6b6b  0f58d2               addps    xmm2, xmm2
0000000142cf6b6e  0f58d3               addps    xmm2, xmm3
0000000142cf6b71  0f28c2               movaps   xmm0, xmm2
0000000142cf6b74  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf6b78  0f59c4               mulps    xmm0, xmm4
0000000142cf6b7b  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf6b7f  0f59e2               mulps    xmm4, xmm2
0000000142cf6b82  0f1093f0000000       movups   xmm2, xmmword ptr [rbx + 0xf0]
0000000142cf6b89  0f5ce0               subps    xmm4, xmm0
0000000142cf6b8c  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf6b90  0f59d4               mulps    xmm2, xmm4
0000000142cf6b93  0f28ca               movaps   xmm1, xmm2
0000000142cf6b96  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf6b9a  f30f58d1             addss    xmm2, xmm1
0000000142cf6b9e  0f28c1               movaps   xmm0, xmm1
0000000142cf6ba1  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf6ba5  f30f58d0             addss    xmm2, xmm0
0000000142cf6ba9  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf6bad  0fc2154bde280002     cmpleps  xmm2, xmmword ptr [rip + 0x28de4b]
0000000142cf6bb5  0f50c2               movmskps eax, xmm2
0000000142cf6bb8  83f80f               cmp      eax, 0xf
0000000142cf6bbb  0f8489010000         je       0x142cf6d4a
0000000142cf6bc1  0f28d4               movaps   xmm2, xmm4
0000000142cf6bc4  0f59d4               mulps    xmm2, xmm4
0000000142cf6bc7  0f28ca               movaps   xmm1, xmm2
0000000142cf6bca  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf6bce  f30f58d1             addss    xmm2, xmm1
0000000142cf6bd2  0f28c1               movaps   xmm0, xmm1
0000000142cf6bd5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf6bd9  f30f58d0             addss    xmm2, xmm0
0000000142cf6bdd  0f2f15349c4100       comiss   xmm2, dword ptr [rip + 0x419c34]
0000000142cf6be4  0f8660010000         jbe      0x142cf6d4a
0000000142cf6bea  488b0b               mov      rcx, qword ptr [rbx]
0000000142cf6bed  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cf6bf2  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf6bf6  488d558f             lea      rdx, [rbp - 0x71]
0000000142cf6bfa  410f28cb             movaps   xmm1, xmm11
0000000142cf6bfe  410f28f2             movaps   xmm6, xmm10
0000000142cf6c02  f30f5efa             divss    xmm7, xmm2
0000000142cf6c06  410f28d3             movaps   xmm2, xmm11
0000000142cf6c0a  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142cf6c0e  0f59fc               mulps    xmm7, xmm4
0000000142cf6c11  440f57cf             xorps    xmm9, xmm7
0000000142cf6c15  0f59cf               mulps    xmm1, xmm7
0000000142cf6c18  410f59f1             mulps    xmm6, xmm9
0000000142cf6c1c  0f28c7               movaps   xmm0, xmm7
0000000142cf6c1f  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
0000000142cf6c23  410f59c4             mulps    xmm0, xmm12
0000000142cf6c27  0f5cc8               subps    xmm1, xmm0
0000000142cf6c2a  410f28c6             movaps   xmm0, xmm14
0000000142cf6c2e  0f59c7               mulps    xmm0, xmm7
0000000142cf6c31  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6c35  0f58c8               addps    xmm1, xmm0
0000000142cf6c38  0f59d1               mulps    xmm2, xmm1
0000000142cf6c3b  0f28c1               movaps   xmm0, xmm1
0000000142cf6c3e  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf6c42  410f59c4             mulps    xmm0, xmm12
0000000142cf6c46  0f5cd0               subps    xmm2, xmm0
0000000142cf6c49  410f28c1             movaps   xmm0, xmm9
0000000142cf6c4d  410fc6c1c9           shufps   xmm0, xmm9, 0xc9
0000000142cf6c52  410f59c5             mulps    xmm0, xmm13
0000000142cf6c56  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf6c5a  0f58d2               addps    xmm2, xmm2
0000000142cf6c5d  0f5cf0               subps    xmm6, xmm0
0000000142cf6c60  410f28c7             movaps   xmm0, xmm15
0000000142cf6c64  410f59c1             mulps    xmm0, xmm9
0000000142cf6c68  0f58d7               addps    xmm2, xmm7
0000000142cf6c6b  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf6c6f  0f58f0               addps    xmm6, xmm0
0000000142cf6c72  0f29542430           movaps   xmmword ptr [rsp + 0x30], xmm2
0000000142cf6c77  0f28c6               movaps   xmm0, xmm6
0000000142cf6c7a  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cf6c7e  410f59f2             mulps    xmm6, xmm10
0000000142cf6c82  410f59c5             mulps    xmm0, xmm13
0000000142cf6c86  0f5cf0               subps    xmm6, xmm0
0000000142cf6c89  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf6c8d  e8feedfcff           call     0x142cc5a90
0000000142cf6c92  0f58f6               addps    xmm6, xmm6
0000000142cf6c95  8906                 mov      dword ptr [rsi], eax
0000000142cf6c97  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142cf6c9b  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cf6ca0  488d559f             lea      rdx, [rbp - 0x61]
0000000142cf6ca4  410f58f1             addps    xmm6, xmm9
0000000142cf6ca8  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142cf6cad  e8deedfcff           call     0x142cc5a90
0000000142cf6cb2  0f286d8f             movaps   xmm5, xmmword ptr [rbp - 0x71]
0000000142cf6cb6  410f28c3             movaps   xmm0, xmm11
0000000142cf6cba  0f28559f             movaps   xmm2, xmmword ptr [rbp - 0x61]
0000000142cf6cbe  0f28cd               movaps   xmm1, xmm5
0000000142cf6cc1  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cf6cc5  410f59cc             mulps    xmm1, xmm12
0000000142cf6cc9  8907                 mov      dword ptr [rdi], eax
0000000142cf6ccb  0f59c5               mulps    xmm0, xmm5
0000000142cf6cce  440f59f5             mulps    xmm14, xmm5
0000000142cf6cd2  440f59fa             mulps    xmm15, xmm2
0000000142cf6cd6  0f5cc8               subps    xmm1, xmm0
0000000142cf6cd9  410f28c2             movaps   xmm0, xmm10
0000000142cf6cdd  0f59c2               mulps    xmm0, xmm2
0000000142cf6ce0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6ce4  410f58ce             addps    xmm1, xmm14
0000000142cf6ce8  0f28e1               movaps   xmm4, xmm1
0000000142cf6ceb  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf6cef  410f59cb             mulps    xmm1, xmm11
0000000142cf6cf3  410f59e4             mulps    xmm4, xmm12
0000000142cf6cf7  0f5ce1               subps    xmm4, xmm1
0000000142cf6cfa  0f28ca               movaps   xmm1, xmm2
0000000142cf6cfd  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6d01  410f59cd             mulps    xmm1, xmm13
0000000142cf6d05  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf6d09  0f5cc8               subps    xmm1, xmm0
0000000142cf6d0c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6d10  410f58cf             addps    xmm1, xmm15
0000000142cf6d14  0f28d9               movaps   xmm3, xmm1
0000000142cf6d17  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf6d1b  0f58e4               addps    xmm4, xmm4
0000000142cf6d1e  410f59dd             mulps    xmm3, xmm13
0000000142cf6d22  410f59ca             mulps    xmm1, xmm10
0000000142cf6d26  0f58e5               addps    xmm4, xmm5
0000000142cf6d29  0f5cd9               subps    xmm3, xmm1
0000000142cf6d2c  410f58e0             addps    xmm4, xmm8
0000000142cf6d30  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf6d34  0f58db               addps    xmm3, xmm3
0000000142cf6d37  0f58da               addps    xmm3, xmm2
0000000142cf6d3a  0f585c2420           addps    xmm3, xmmword ptr [rsp + 0x20]
0000000142cf6d3f  0f5cdc               subps    xmm3, xmm4
0000000142cf6d42  0f59df               mulps    xmm3, xmm7
0000000142cf6d45  e915040000           jmp      0x142cf715f
0000000142cf6d4a  41c700ffffffff       mov      dword ptr [r8], 0xffffffff
0000000142cf6d51  32c0                 xor      al, al
0000000142cf6d53  41c701ffffffff       mov      dword ptr [r9], 0xffffffff
0000000142cf6d5a  0f28059fdc2800       movaps   xmm0, xmmword ptr [rip + 0x28dc9f]
0000000142cf6d61  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cf6d64  e916040000           jmp      0x142cf717f
0000000142cf6d69  0f1093f0000000       movups   xmm2, xmmword ptr [rbx + 0xf0]
0000000142cf6d70  4c8d459f             lea      r8, [rbp - 0x61]
0000000142cf6d74  0f10bbe0000000       movups   xmm7, xmmword ptr [rbx + 0xe0]
0000000142cf6d7b  488d558f             lea      rdx, [rbp - 0x71]
0000000142cf6d7f  410f28c2             movaps   xmm0, xmm10
0000000142cf6d83  41c701ffffffff       mov      dword ptr [r9], 0xffffffff
0000000142cf6d8a  488b0b               mov      rcx, qword ptr [rbx]
0000000142cf6d8d  0f28ca               movaps   xmm1, xmm2
0000000142cf6d90  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6d94  410f59cd             mulps    xmm1, xmm13
0000000142cf6d98  0f59c2               mulps    xmm0, xmm2
0000000142cf6d9b  0f5cc8               subps    xmm1, xmm0
0000000142cf6d9e  410f28c7             movaps   xmm0, xmm15
0000000142cf6da2  0f59c2               mulps    xmm0, xmm2
0000000142cf6da5  440f59ff             mulps    xmm15, xmm7
0000000142cf6da9  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6dad  0f58c8               addps    xmm1, xmm0
0000000142cf6db0  410f28c2             movaps   xmm0, xmm10
0000000142cf6db4  0f59c1               mulps    xmm0, xmm1
0000000142cf6db7  440f28c1             movaps   xmm8, xmm1
0000000142cf6dbb  440fc6c1c9           shufps   xmm8, xmm1, 0xc9
0000000142cf6dc0  0f28cf               movaps   xmm1, xmm7
0000000142cf6dc3  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142cf6dc7  410f59cd             mulps    xmm1, xmm13
0000000142cf6dcb  450f59c5             mulps    xmm8, xmm13
0000000142cf6dcf  440f5cc0             subps    xmm8, xmm0
0000000142cf6dd3  410f28c2             movaps   xmm0, xmm10
0000000142cf6dd7  0f59c7               mulps    xmm0, xmm7
0000000142cf6dda  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142cf6ddf  0f5cc8               subps    xmm1, xmm0
0000000142cf6de2  450f58c0             addps    xmm8, xmm8
0000000142cf6de6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6dea  410f58cf             addps    xmm1, xmm15
0000000142cf6dee  440f58c2             addps    xmm8, xmm2
0000000142cf6df2  0f28f1               movaps   xmm6, xmm1
0000000142cf6df5  440f59d1             mulps    xmm10, xmm1
0000000142cf6df9  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cf6dfd  450f57c8             xorps    xmm9, xmm8
0000000142cf6e01  410f28c1             movaps   xmm0, xmm9
0000000142cf6e05  410f59f5             mulps    xmm6, xmm13
0000000142cf6e09  410fc6c1c9           shufps   xmm0, xmm9, 0xc9
0000000142cf6e0e  410f28cb             movaps   xmm1, xmm11
0000000142cf6e12  410f59c9             mulps    xmm1, xmm9
0000000142cf6e16  410f59c4             mulps    xmm0, xmm12
0000000142cf6e1a  410f5cf2             subps    xmm6, xmm10
0000000142cf6e1e  0f5cc8               subps    xmm1, xmm0
0000000142cf6e21  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf6e25  410f28c6             movaps   xmm0, xmm14
0000000142cf6e29  410f59c1             mulps    xmm0, xmm9
0000000142cf6e2d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6e31  0f58c8               addps    xmm1, xmm0
0000000142cf6e34  0f28c1               movaps   xmm0, xmm1
0000000142cf6e37  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf6e3b  410f59cb             mulps    xmm1, xmm11
0000000142cf6e3f  410f59c4             mulps    xmm0, xmm12
0000000142cf6e43  0f5cc8               subps    xmm1, xmm0
0000000142cf6e46  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6e4a  0f58c9               addps    xmm1, xmm1
0000000142cf6e4d  410f58c9             addps    xmm1, xmm9
0000000142cf6e51  0f294d9f             movaps   xmmword ptr [rbp - 0x61], xmm1
0000000142cf6e55  e836ecfcff           call     0x142cc5a90
0000000142cf6e5a  0f28558f             movaps   xmm2, xmmword ptr [rbp - 0x71]
0000000142cf6e5e  410f28c3             movaps   xmm0, xmm11
0000000142cf6e62  0f28ca               movaps   xmm1, xmm2
0000000142cf6e65  0f59c2               mulps    xmm0, xmm2
0000000142cf6e68  8906                 mov      dword ptr [rsi], eax
0000000142cf6e6a  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6e6e  410f59cc             mulps    xmm1, xmm12
0000000142cf6e72  440f59f2             mulps    xmm14, xmm2
0000000142cf6e76  0f5cc8               subps    xmm1, xmm0
0000000142cf6e79  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6e7d  410f58ce             addps    xmm1, xmm14
0000000142cf6e81  0f28d9               movaps   xmm3, xmm1
0000000142cf6e84  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf6e88  410f59dc             mulps    xmm3, xmm12
0000000142cf6e8c  410f59cb             mulps    xmm1, xmm11
0000000142cf6e90  0f5cd9               subps    xmm3, xmm1
0000000142cf6e93  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf6e97  0f58db               addps    xmm3, xmm3
0000000142cf6e9a  0f58da               addps    xmm3, xmm2
0000000142cf6e9d  0f585c2430           addps    xmm3, xmmword ptr [rsp + 0x30]
0000000142cf6ea2  0f58f6               addps    xmm6, xmm6
0000000142cf6ea5  0f58f7               addps    xmm6, xmm7
0000000142cf6ea8  0f58742420           addps    xmm6, xmmword ptr [rsp + 0x20]
0000000142cf6ead  0f5cde               subps    xmm3, xmm6
0000000142cf6eb0  410f59d8             mulps    xmm3, xmm8
0000000142cf6eb4  e9a6020000           jmp      0x142cf715f
0000000142cf6eb9  0f1093f0000000       movups   xmm2, xmmword ptr [rbx + 0xf0]
0000000142cf6ec0  488d558f             lea      rdx, [rbp - 0x71]
0000000142cf6ec4  0f10bbe0000000       movups   xmm7, xmmword ptr [rbx + 0xe0]
0000000142cf6ecb  410f28c3             movaps   xmm0, xmm11
0000000142cf6ecf  0f59c2               mulps    xmm0, xmm2
0000000142cf6ed2  0f28ca               movaps   xmm1, xmm2
0000000142cf6ed5  41c700ffffffff       mov      dword ptr [r8], 0xffffffff
0000000142cf6edc  4c8d459f             lea      r8, [rbp - 0x61]
0000000142cf6ee0  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142cf6ee4  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6ee8  410f59cc             mulps    xmm1, xmm12
0000000142cf6eec  0f5cc8               subps    xmm1, xmm0
0000000142cf6eef  410f28c6             movaps   xmm0, xmm14
0000000142cf6ef3  0f59c2               mulps    xmm0, xmm2
0000000142cf6ef6  440f59f7             mulps    xmm14, xmm7
0000000142cf6efa  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6efe  0f58c8               addps    xmm1, xmm0
0000000142cf6f01  410f28c3             movaps   xmm0, xmm11
0000000142cf6f05  0f59c1               mulps    xmm0, xmm1
0000000142cf6f08  440f28c1             movaps   xmm8, xmm1
0000000142cf6f0c  440fc6c1c9           shufps   xmm8, xmm1, 0xc9
0000000142cf6f11  0f28cf               movaps   xmm1, xmm7
0000000142cf6f14  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142cf6f18  410f59cc             mulps    xmm1, xmm12
0000000142cf6f1c  450f59c4             mulps    xmm8, xmm12
0000000142cf6f20  440f5cc0             subps    xmm8, xmm0
0000000142cf6f24  410f28c3             movaps   xmm0, xmm11
0000000142cf6f28  0f59c7               mulps    xmm0, xmm7
0000000142cf6f2b  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142cf6f30  0f5cc8               subps    xmm1, xmm0
0000000142cf6f33  450f58c0             addps    xmm8, xmm8
0000000142cf6f37  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6f3b  410f58ce             addps    xmm1, xmm14
0000000142cf6f3f  440f58c2             addps    xmm8, xmm2
0000000142cf6f43  0f28f1               movaps   xmm6, xmm1
0000000142cf6f46  440f59d9             mulps    xmm11, xmm1
0000000142cf6f4a  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cf6f4e  450f57c8             xorps    xmm9, xmm8
0000000142cf6f52  410f28c1             movaps   xmm0, xmm9
0000000142cf6f56  410f59f4             mulps    xmm6, xmm12
0000000142cf6f5a  410fc6c1c9           shufps   xmm0, xmm9, 0xc9
0000000142cf6f5f  410f28ca             movaps   xmm1, xmm10
0000000142cf6f63  410f59c9             mulps    xmm1, xmm9
0000000142cf6f67  410f59c5             mulps    xmm0, xmm13
0000000142cf6f6b  410f5cf3             subps    xmm6, xmm11
0000000142cf6f6f  0f5cc8               subps    xmm1, xmm0
0000000142cf6f72  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf6f76  410f28c7             movaps   xmm0, xmm15
0000000142cf6f7a  410f59c1             mulps    xmm0, xmm9
0000000142cf6f7e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6f82  0f58c8               addps    xmm1, xmm0
0000000142cf6f85  0f28c1               movaps   xmm0, xmm1
0000000142cf6f88  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf6f8c  410f59ca             mulps    xmm1, xmm10
0000000142cf6f90  410f59c5             mulps    xmm0, xmm13
0000000142cf6f94  0f5cc8               subps    xmm1, xmm0
0000000142cf6f97  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6f9b  0f58c9               addps    xmm1, xmm1
0000000142cf6f9e  410f58c9             addps    xmm1, xmm9
0000000142cf6fa2  0f294d9f             movaps   xmmword ptr [rbp - 0x61], xmm1
0000000142cf6fa6  e8e5eafcff           call     0x142cc5a90
0000000142cf6fab  0f28558f             movaps   xmm2, xmmword ptr [rbp - 0x71]
0000000142cf6faf  0f58f6               addps    xmm6, xmm6
0000000142cf6fb2  0f28ca               movaps   xmm1, xmm2
0000000142cf6fb5  440f59fa             mulps    xmm15, xmm2
0000000142cf6fb9  8907                 mov      dword ptr [rdi], eax
0000000142cf6fbb  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6fbf  410f28c2             movaps   xmm0, xmm10
0000000142cf6fc3  410f59cd             mulps    xmm1, xmm13
0000000142cf6fc7  0f59c2               mulps    xmm0, xmm2
0000000142cf6fca  0f58f7               addps    xmm6, xmm7
0000000142cf6fcd  0f58742430           addps    xmm6, xmmword ptr [rsp + 0x30]
0000000142cf6fd2  0f5cc8               subps    xmm1, xmm0
0000000142cf6fd5  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6fd9  410f58cf             addps    xmm1, xmm15
0000000142cf6fdd  0f28d9               movaps   xmm3, xmm1
0000000142cf6fe0  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf6fe4  410f59dd             mulps    xmm3, xmm13
0000000142cf6fe8  410f59ca             mulps    xmm1, xmm10
0000000142cf6fec  0f5cd9               subps    xmm3, xmm1
0000000142cf6fef  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf6ff3  0f58db               addps    xmm3, xmm3
0000000142cf6ff6  0f58da               addps    xmm3, xmm2
0000000142cf6ff9  0f585c2420           addps    xmm3, xmmword ptr [rsp + 0x20]
0000000142cf6ffe  0f5cde               subps    xmm3, xmm6
0000000142cf7001  410f59d8             mulps    xmm3, xmm8
0000000142cf7005  e955010000           jmp      0x142cf715f
0000000142cf700a  0f109bf0000000       movups   xmm3, xmmword ptr [rbx + 0xf0]
0000000142cf7011  4c8d459f             lea      r8, [rbp - 0x61]
0000000142cf7015  488b0b               mov      rcx, qword ptr [rbx]
0000000142cf7018  488d558f             lea      rdx, [rbp - 0x71]
0000000142cf701c  440f57cb             xorps    xmm9, xmm3
0000000142cf7020  0f28c3               movaps   xmm0, xmm3
0000000142cf7023  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cf7027  410f28d3             movaps   xmm2, xmm11
0000000142cf702b  410f59c4             mulps    xmm0, xmm12
0000000142cf702f  410f28c9             movaps   xmm1, xmm9
0000000142cf7033  0f59d3               mulps    xmm2, xmm3
0000000142cf7036  410f28f2             movaps   xmm6, xmm10
0000000142cf703a  410f59ca             mulps    xmm1, xmm10
0000000142cf703e  0f5cd0               subps    xmm2, xmm0
0000000142cf7041  410f28c6             movaps   xmm0, xmm14
0000000142cf7045  0f59c3               mulps    xmm0, xmm3
0000000142cf7048  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf704c  0f58d0               addps    xmm2, xmm0
0000000142cf704f  0f28c2               movaps   xmm0, xmm2
0000000142cf7052  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf7056  410f59c4             mulps    xmm0, xmm12
0000000142cf705a  410f59d3             mulps    xmm2, xmm11
0000000142cf705e  0f5cd0               subps    xmm2, xmm0
0000000142cf7061  410f28c1             movaps   xmm0, xmm9
0000000142cf7065  410fc6c1c9           shufps   xmm0, xmm9, 0xc9
0000000142cf706a  410f59c5             mulps    xmm0, xmm13
0000000142cf706e  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf7072  0f58d2               addps    xmm2, xmm2
0000000142cf7075  0f5cc8               subps    xmm1, xmm0
0000000142cf7078  410f28c1             movaps   xmm0, xmm9
0000000142cf707c  410f59c7             mulps    xmm0, xmm15
0000000142cf7080  0f58d3               addps    xmm2, xmm3
0000000142cf7083  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7087  0f58c8               addps    xmm1, xmm0
0000000142cf708a  0f29559f             movaps   xmmword ptr [rbp - 0x61], xmm2
0000000142cf708e  0f59f1               mulps    xmm6, xmm1
0000000142cf7091  0f28c1               movaps   xmm0, xmm1
0000000142cf7094  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf7098  410f59c5             mulps    xmm0, xmm13
0000000142cf709c  0f5cf0               subps    xmm6, xmm0
0000000142cf709f  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf70a3  e8e8e9fcff           call     0x142cc5a90
0000000142cf70a8  0f58f6               addps    xmm6, xmm6
0000000142cf70ab  8906                 mov      dword ptr [rsi], eax
0000000142cf70ad  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142cf70b1  4c8d459f             lea      r8, [rbp - 0x61]
0000000142cf70b5  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf70ba  410f58f1             addps    xmm6, xmm9
0000000142cf70be  0f29759f             movaps   xmmword ptr [rbp - 0x61], xmm6
0000000142cf70c2  e8c9e9fcff           call     0x142cc5a90
0000000142cf70c7  0f286d8f             movaps   xmm5, xmmword ptr [rbp - 0x71]
0000000142cf70cb  410f28c3             movaps   xmm0, xmm11
0000000142cf70cf  0f28542430           movaps   xmm2, xmmword ptr [rsp + 0x30]
0000000142cf70d4  0f28cd               movaps   xmm1, xmm5
0000000142cf70d7  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cf70db  410f59cc             mulps    xmm1, xmm12
0000000142cf70df  8907                 mov      dword ptr [rdi], eax
0000000142cf70e1  0f59c5               mulps    xmm0, xmm5
0000000142cf70e4  440f59f5             mulps    xmm14, xmm5
0000000142cf70e8  440f59fa             mulps    xmm15, xmm2
0000000142cf70ec  0f5cc8               subps    xmm1, xmm0
0000000142cf70ef  410f28c2             movaps   xmm0, xmm10
0000000142cf70f3  0f59c2               mulps    xmm0, xmm2
0000000142cf70f6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf70fa  410f58ce             addps    xmm1, xmm14
0000000142cf70fe  0f28e1               movaps   xmm4, xmm1
0000000142cf7101  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf7105  410f59cb             mulps    xmm1, xmm11
0000000142cf7109  410f59e4             mulps    xmm4, xmm12
0000000142cf710d  0f5ce1               subps    xmm4, xmm1
0000000142cf7110  0f28ca               movaps   xmm1, xmm2
0000000142cf7113  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf7117  410f59cd             mulps    xmm1, xmm13
0000000142cf711b  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf711f  0f5cc8               subps    xmm1, xmm0
0000000142cf7122  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf7126  410f58cf             addps    xmm1, xmm15
0000000142cf712a  0f28d9               movaps   xmm3, xmm1
0000000142cf712d  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf7131  410f59dd             mulps    xmm3, xmm13
0000000142cf7135  410f59ca             mulps    xmm1, xmm10
0000000142cf7139  0f5cd9               subps    xmm3, xmm1
0000000142cf713c  0f58e4               addps    xmm4, xmm4
0000000142cf713f  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf7143  0f58db               addps    xmm3, xmm3
0000000142cf7146  0f58e5               addps    xmm4, xmm5
0000000142cf7149  0f58da               addps    xmm3, xmm2
0000000142cf714c  410f58e0             addps    xmm4, xmm8
0000000142cf7150  0f585c2420           addps    xmm3, xmmword ptr [rsp + 0x20]
0000000142cf7155  0f5cdc               subps    xmm3, xmm4
0000000142cf7158  0f599bf0000000       mulps    xmm3, xmmword ptr [rbx + 0xf0]
0000000142cf715f  0f28cb               movaps   xmm1, xmm3
0000000142cf7162  b001                 mov      al, 1
0000000142cf7164  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cf7168  f30f58d9             addss    xmm3, xmm1
0000000142cf716c  0f28c1               movaps   xmm0, xmm1
0000000142cf716f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf7173  f30f58d8             addss    xmm3, xmm0
0000000142cf7177  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf717b  410f111e             movups   xmmword ptr [r14], xmm3
0000000142cf717f  440f28742470         movaps   xmm14, xmmword ptr [rsp + 0x70]
0000000142cf7185  4c8d9c2400010000     lea      r11, [rsp + 0x100]
0000000142cf718d  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000142cf7191  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000142cf7195  498b7b20             mov      rdi, qword ptr [r11 + 0x20]
0000000142cf7199  4d8b7328             mov      r14, qword ptr [r11 + 0x28]
0000000142cf719d  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cf71a2  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cf71a7  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cf71ac  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cf71b1  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cf71b6  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cf71bb  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cf71c0  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cf71c5  440f287c2460         movaps   xmm15, xmmword ptr [rsp + 0x60]
0000000142cf71cb  498be3               mov      rsp, r11
0000000142cf71ce  5d                   pop      rbp
0000000142cf71cf  c3                   ret      
