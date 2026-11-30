; 0x142cf6130..0x142cf685c linear .pdata disassembly
0000000142cf6130  488bc4               mov      rax, rsp
0000000142cf6133  4881ecb8000000       sub      rsp, 0xb8
0000000142cf613a  0f105950             movups   xmm3, xmmword ptr [rcx + 0x50]
0000000142cf613e  4c8bda               mov      r11, rdx
0000000142cf6141  0f105120             movups   xmm2, xmmword ptr [rcx + 0x20]
0000000142cf6145  0f28c3               movaps   xmm0, xmm3
0000000142cf6148  0f59c2               mulps    xmm0, xmm2
0000000142cf614b  4c8bd1               mov      r10, rcx
0000000142cf614e  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cf6152  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cf6156  f30f103d86492800     movss    xmm7, dword ptr [rip + 0x284986]
0000000142cf615e  0f28c8               movaps   xmm1, xmm0
0000000142cf6161  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cf6166  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf616a  0f58c8               addps    xmm1, xmm0
0000000142cf616d  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cf6172  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cf6177  440f28cf             movaps   xmm9, xmm7
0000000142cf617b  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cf6180  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cf6185  488b8424e0000000     mov      rax, qword ptr [rsp + 0xe0]
0000000142cf618d  0f28c1               movaps   xmm0, xmm1
0000000142cf6190  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000142cf6196  440f29742420         movaps   xmmword ptr [rsp + 0x20], xmm14
0000000142cf619c  440f297c2410         movaps   xmmword ptr [rsp + 0x10], xmm15
0000000142cf61a2  0f1030               movups   xmm6, xmmword ptr [rax]
0000000142cf61a5  440f283553e82800     movaps   xmm14, xmmword ptr [rip + 0x28e853]
0000000142cf61ad  440f107910           movups   xmm15, xmmword ptr [rcx + 0x10]
0000000142cf61b2  440f5c7940           subps    xmm15, xmmword ptr [rcx + 0x40]
0000000142cf61b7  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf61bb  0f58c1               addps    xmm0, xmm1
0000000142cf61be  410f28ce             movaps   xmm1, xmm14
0000000142cf61c2  440f59fe             mulps    xmm15, xmm6
0000000142cf61c6  0fc2c801             cmpltps  xmm1, xmm0
0000000142cf61ca  0f28e1               movaps   xmm4, xmm1
0000000142cf61cd  0f28c2               movaps   xmm0, xmm2
0000000142cf61d0  0f5705c9b52800       xorps    xmm0, xmmword ptr [rip + 0x28b5c9]
0000000142cf61d7  0f54d1               andps    xmm2, xmm1
0000000142cf61da  440f587940           addps    xmm15, xmmword ptr [rcx + 0x40]
0000000142cf61df  0f55e0               andnps   xmm4, xmm0
0000000142cf61e2  0f56e2               orps     xmm4, xmm2
0000000142cf61e5  0f5ce3               subps    xmm4, xmm3
0000000142cf61e8  0f59e6               mulps    xmm4, xmm6
0000000142cf61eb  0f58e3               addps    xmm4, xmm3
0000000142cf61ee  0f105930             movups   xmm3, xmmword ptr [rcx + 0x30]
0000000142cf61f2  0f28c4               movaps   xmm0, xmm4
0000000142cf61f5  0f59c4               mulps    xmm0, xmm4
0000000142cf61f8  0f28c8               movaps   xmm1, xmm0
0000000142cf61fb  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf61ff  0f58c8               addps    xmm1, xmm0
0000000142cf6202  0f28c1               movaps   xmm0, xmm1
0000000142cf6205  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf6209  0f58c1               addps    xmm0, xmm1
0000000142cf620c  0f28cb               movaps   xmm1, xmm3
0000000142cf620f  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf6213  f30f51c0             sqrtss   xmm0, xmm0
0000000142cf6217  f3440f5ec8           divss    xmm9, xmm0
0000000142cf621c  0f28c3               movaps   xmm0, xmm3
0000000142cf621f  450fc6c900           shufps   xmm9, xmm9, 0
0000000142cf6224  440f59cc             mulps    xmm9, xmm4
0000000142cf6228  0f10a1b0000000       movups   xmm4, xmmword ptr [rcx + 0xb0]
0000000142cf622f  410f59c9             mulps    xmm1, xmm9
0000000142cf6233  450f28d9             movaps   xmm11, xmm9
0000000142cf6237  450fc6d9c9           shufps   xmm11, xmm9, 0xc9
0000000142cf623c  450f28e1             movaps   xmm12, xmm9
0000000142cf6240  410f59c3             mulps    xmm0, xmm11
0000000142cf6244  450fc6e1ff           shufps   xmm12, xmm9, 0xff
0000000142cf6249  0f5cc8               subps    xmm1, xmm0
0000000142cf624c  0f28c3               movaps   xmm0, xmm3
0000000142cf624f  410f59c4             mulps    xmm0, xmm12
0000000142cf6253  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6257  0f58c8               addps    xmm1, xmm0
0000000142cf625a  0f28c4               movaps   xmm0, xmm4
0000000142cf625d  0f28d1               movaps   xmm2, xmm1
0000000142cf6260  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf6264  410f59d1             mulps    xmm2, xmm9
0000000142cf6268  410f59cb             mulps    xmm1, xmm11
0000000142cf626c  0f5cd1               subps    xmm2, xmm1
0000000142cf626f  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf6273  0f58d2               addps    xmm2, xmm2
0000000142cf6276  0f58d3               addps    xmm2, xmm3
0000000142cf6279  0f109980000000       movups   xmm3, xmmword ptr [rcx + 0x80]
0000000142cf6280  440f5cfa             subps    xmm15, xmm2
0000000142cf6284  0f59c3               mulps    xmm0, xmm3
0000000142cf6287  410f28d6             movaps   xmm2, xmm14
0000000142cf628b  440f28d7             movaps   xmm10, xmm7
0000000142cf628f  0f28c8               movaps   xmm1, xmm0
0000000142cf6292  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf6296  0f58c8               addps    xmm1, xmm0
0000000142cf6299  0f28c1               movaps   xmm0, xmm1
0000000142cf629c  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf62a0  0f58c1               addps    xmm0, xmm1
0000000142cf62a3  0fc2d001             cmpltps  xmm2, xmm0
0000000142cf62a7  0f28ea               movaps   xmm5, xmm2
0000000142cf62aa  0f28c3               movaps   xmm0, xmm3
0000000142cf62ad  0f5705ecb42800       xorps    xmm0, xmmword ptr [rip + 0x28b4ec]
0000000142cf62b4  0f54da               andps    xmm3, xmm2
0000000142cf62b7  0f55e8               andnps   xmm5, xmm0
0000000142cf62ba  0f56eb               orps     xmm5, xmm3
0000000142cf62bd  0f109990000000       movups   xmm3, xmmword ptr [rcx + 0x90]
0000000142cf62c4  0f5cec               subps    xmm5, xmm4
0000000142cf62c7  0f59ee               mulps    xmm5, xmm6
0000000142cf62ca  0f58ec               addps    xmm5, xmm4
0000000142cf62cd  0f28c5               movaps   xmm0, xmm5
0000000142cf62d0  0f59c5               mulps    xmm0, xmm5
0000000142cf62d3  0f28c8               movaps   xmm1, xmm0
0000000142cf62d6  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf62da  0f58c8               addps    xmm1, xmm0
0000000142cf62dd  0f28c1               movaps   xmm0, xmm1
0000000142cf62e0  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf62e4  0f58c1               addps    xmm0, xmm1
0000000142cf62e7  0f28cb               movaps   xmm1, xmm3
0000000142cf62ea  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf62ee  f30f51c0             sqrtss   xmm0, xmm0
0000000142cf62f2  f3440f5ed0           divss    xmm10, xmm0
0000000142cf62f7  0f28c3               movaps   xmm0, xmm3
0000000142cf62fa  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cf62ff  440f59d5             mulps    xmm10, xmm5
0000000142cf6303  410f59ca             mulps    xmm1, xmm10
0000000142cf6307  450f28c2             movaps   xmm8, xmm10
0000000142cf630b  450fc6c2c9           shufps   xmm8, xmm10, 0xc9
0000000142cf6310  450f28ea             movaps   xmm13, xmm10
0000000142cf6314  410f59c0             mulps    xmm0, xmm8
0000000142cf6318  450fc6eaff           shufps   xmm13, xmm10, 0xff
0000000142cf631d  0f5cc8               subps    xmm1, xmm0
0000000142cf6320  0f28c3               movaps   xmm0, xmm3
0000000142cf6323  410f59c5             mulps    xmm0, xmm13
0000000142cf6327  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf632b  0f58c8               addps    xmm1, xmm0
0000000142cf632e  0f1081a0000000       movups   xmm0, xmmword ptr [rcx + 0xa0]
0000000142cf6335  0f28d1               movaps   xmm2, xmm1
0000000142cf6338  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf633c  410f59c8             mulps    xmm1, xmm8
0000000142cf6340  410f59d2             mulps    xmm2, xmm10
0000000142cf6344  0f5cd1               subps    xmm2, xmm1
0000000142cf6347  0f104970             movups   xmm1, xmmword ptr [rcx + 0x70]
0000000142cf634b  8b89d0000000         mov      ecx, dword ptr [rcx + 0xd0]
0000000142cf6351  0f5cc8               subps    xmm1, xmm0
0000000142cf6354  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf6358  0f59ce               mulps    xmm1, xmm6
0000000142cf635b  0f58d2               addps    xmm2, xmm2
0000000142cf635e  0f58c8               addps    xmm1, xmm0
0000000142cf6361  0f58d3               addps    xmm2, xmm3
0000000142cf6364  0f5cca               subps    xmm1, xmm2
0000000142cf6367  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142cf636b  85c9                 test     ecx, ecx
0000000142cf636d  0f84d6030000         je       0x142cf6749
0000000142cf6373  83e901               sub      ecx, 1
0000000142cf6376  0f84db020000         je       0x142cf6657
0000000142cf637c  83e901               sub      ecx, 1
0000000142cf637f  0f84de010000         je       0x142cf6563
0000000142cf6385  83f901               cmp      ecx, 1
0000000142cf6388  0f85ca010000         jne      0x142cf6558
0000000142cf638e  410f109210010000     movups   xmm2, xmmword ptr [r10 + 0x110]
0000000142cf6396  410f28c0             movaps   xmm0, xmm8
0000000142cf639a  410f109a00010000     movups   xmm3, xmmword ptr [r10 + 0x100]
0000000142cf63a2  0f28ca               movaps   xmm1, xmm2
0000000142cf63a5  0f59c2               mulps    xmm0, xmm2
0000000142cf63a8  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf63ac  410f59ca             mulps    xmm1, xmm10
0000000142cf63b0  0f5cc8               subps    xmm1, xmm0
0000000142cf63b3  410f28c5             movaps   xmm0, xmm13
0000000142cf63b7  0f59c2               mulps    xmm0, xmm2
0000000142cf63ba  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf63be  0f58c8               addps    xmm1, xmm0
0000000142cf63c1  410f28c0             movaps   xmm0, xmm8
0000000142cf63c5  0f59c1               mulps    xmm0, xmm1
0000000142cf63c8  0f28f1               movaps   xmm6, xmm1
0000000142cf63cb  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cf63cf  0f28cb               movaps   xmm1, xmm3
0000000142cf63d2  410f59f2             mulps    xmm6, xmm10
0000000142cf63d6  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf63da  410f59c9             mulps    xmm1, xmm9
0000000142cf63de  0f5cf0               subps    xmm6, xmm0
0000000142cf63e1  0f28c3               movaps   xmm0, xmm3
0000000142cf63e4  410f59c3             mulps    xmm0, xmm11
0000000142cf63e8  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf63ec  0f5cc8               subps    xmm1, xmm0
0000000142cf63ef  0f28c3               movaps   xmm0, xmm3
0000000142cf63f2  410f59c4             mulps    xmm0, xmm12
0000000142cf63f6  0f58f6               addps    xmm6, xmm6
0000000142cf63f9  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf63fd  0f58f2               addps    xmm6, xmm2
0000000142cf6400  0f58c8               addps    xmm1, xmm0
0000000142cf6403  0f28d1               movaps   xmm2, xmm1
0000000142cf6406  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cf640a  410f59d1             mulps    xmm2, xmm9
0000000142cf640e  410f59cb             mulps    xmm1, xmm11
0000000142cf6412  0f5cd1               subps    xmm2, xmm1
0000000142cf6415  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf6419  0f58d2               addps    xmm2, xmm2
0000000142cf641c  0f58d3               addps    xmm2, xmm3
0000000142cf641f  0f28c2               movaps   xmm0, xmm2
0000000142cf6422  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf6426  0f59c6               mulps    xmm0, xmm6
0000000142cf6429  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf642d  0f59f2               mulps    xmm6, xmm2
0000000142cf6430  410f1092f0000000     movups   xmm2, xmmword ptr [r10 + 0xf0]
0000000142cf6438  0f5cf0               subps    xmm6, xmm0
0000000142cf643b  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf643f  0f59d6               mulps    xmm2, xmm6
0000000142cf6442  0f28ca               movaps   xmm1, xmm2
0000000142cf6445  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf6449  f30f58d1             addss    xmm2, xmm1
0000000142cf644d  0f28c1               movaps   xmm0, xmm1
0000000142cf6450  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf6454  f30f58d0             addss    xmm2, xmm0
0000000142cf6458  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf645c  410fc2d602           cmpleps  xmm2, xmm14
0000000142cf6461  0f50c2               movmskps eax, xmm2
0000000142cf6464  83f80f               cmp      eax, 0xf
0000000142cf6467  0f84eb000000         je       0x142cf6558
0000000142cf646d  0f28d6               movaps   xmm2, xmm6
0000000142cf6470  0f59d6               mulps    xmm2, xmm6
0000000142cf6473  0f28ca               movaps   xmm1, xmm2
0000000142cf6476  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf647a  f30f58d1             addss    xmm2, xmm1
0000000142cf647e  0f28c1               movaps   xmm0, xmm1
0000000142cf6481  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf6485  f30f58d0             addss    xmm2, xmm0
0000000142cf6489  0f2f1588a34100       comiss   xmm2, dword ptr [rip + 0x41a388]
0000000142cf6490  0f86c2000000         jbe      0x142cf6558
0000000142cf6496  498b02               mov      rax, qword ptr [r10]
0000000142cf6499  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf649d  4963d0               movsxd   rdx, r8d
0000000142cf64a0  4803d2               add      rdx, rdx
0000000142cf64a3  488b08               mov      rcx, qword ptr [rax]
0000000142cf64a6  498b4208             mov      rax, qword ptr [r10 + 8]
0000000142cf64aa  0f102cd1             movups   xmm5, xmmword ptr [rcx + rdx*8]
0000000142cf64ae  488b08               mov      rcx, qword ptr [rax]
0000000142cf64b1  0f28cd               movaps   xmm1, xmm5
0000000142cf64b4  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cf64b8  0f28c5               movaps   xmm0, xmm5
0000000142cf64bb  410f59c9             mulps    xmm1, xmm9
0000000142cf64bf  4963d1               movsxd   rdx, r9d
0000000142cf64c2  410f59c3             mulps    xmm0, xmm11
0000000142cf64c6  4803d2               add      rdx, rdx
0000000142cf64c9  f30f5efa             divss    xmm7, xmm2
0000000142cf64cd  0f1014d1             movups   xmm2, xmmword ptr [rcx + rdx*8]
0000000142cf64d1  0f5cc8               subps    xmm1, xmm0
0000000142cf64d4  0f28c5               movaps   xmm0, xmm5
0000000142cf64d7  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142cf64db  410f59c4             mulps    xmm0, xmm12
0000000142cf64df  0f59fe               mulps    xmm7, xmm6
0000000142cf64e2  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf64e6  0f58c8               addps    xmm1, xmm0
0000000142cf64e9  410f28c0             movaps   xmm0, xmm8
0000000142cf64ed  0f59c2               mulps    xmm0, xmm2
0000000142cf64f0  0f28e1               movaps   xmm4, xmm1
0000000142cf64f3  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf64f7  410f59cb             mulps    xmm1, xmm11
0000000142cf64fb  410f59e1             mulps    xmm4, xmm9
0000000142cf64ff  0f5ce1               subps    xmm4, xmm1
0000000142cf6502  0f28ca               movaps   xmm1, xmm2
0000000142cf6505  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6509  410f59ca             mulps    xmm1, xmm10
0000000142cf650d  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf6511  0f58e4               addps    xmm4, xmm4
0000000142cf6514  0f5cc8               subps    xmm1, xmm0
0000000142cf6517  0f28c2               movaps   xmm0, xmm2
0000000142cf651a  410f59c5             mulps    xmm0, xmm13
0000000142cf651e  0f58e5               addps    xmm4, xmm5
0000000142cf6521  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6525  0f58c8               addps    xmm1, xmm0
0000000142cf6528  410f58e7             addps    xmm4, xmm15
0000000142cf652c  0f28d9               movaps   xmm3, xmm1
0000000142cf652f  440f59c1             mulps    xmm8, xmm1
0000000142cf6533  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf6537  410f59da             mulps    xmm3, xmm10
0000000142cf653b  410f5cd8             subps    xmm3, xmm8
0000000142cf653f  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf6543  0f58db               addps    xmm3, xmm3
0000000142cf6546  0f58da               addps    xmm3, xmm2
0000000142cf6549  0f581c24             addps    xmm3, xmmword ptr [rsp]
0000000142cf654d  0f5cdc               subps    xmm3, xmm4
0000000142cf6550  0f59df               mulps    xmm3, xmm7
0000000142cf6553  e9a3020000           jmp      0x142cf67fb
0000000142cf6558  440f1132             movups   xmmword ptr [rdx], xmm14
0000000142cf655c  32c0                 xor      al, al
0000000142cf655e  e9b8020000           jmp      0x142cf681b
0000000142cf6563  410f10baf0000000     movups   xmm7, xmmword ptr [r10 + 0xf0]
0000000142cf656b  410f28c0             movaps   xmm0, xmm8
0000000142cf656f  410f10aae0000000     movups   xmm5, xmmword ptr [r10 + 0xe0]
0000000142cf6577  0f28cf               movaps   xmm1, xmm7
0000000142cf657a  498b02               mov      rax, qword ptr [r10]
0000000142cf657d  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142cf6581  410f59ca             mulps    xmm1, xmm10
0000000142cf6585  4963d0               movsxd   rdx, r8d
0000000142cf6588  488b08               mov      rcx, qword ptr [rax]
0000000142cf658b  4803d2               add      rdx, rdx
0000000142cf658e  0f59c7               mulps    xmm0, xmm7
0000000142cf6591  0f1014d1             movups   xmm2, xmmword ptr [rcx + rdx*8]
0000000142cf6595  0f5cc8               subps    xmm1, xmm0
0000000142cf6598  410f28c5             movaps   xmm0, xmm13
0000000142cf659c  0f59c7               mulps    xmm0, xmm7
0000000142cf659f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf65a3  0f58c8               addps    xmm1, xmm0
0000000142cf65a6  410f28c0             movaps   xmm0, xmm8
0000000142cf65aa  0f59c1               mulps    xmm0, xmm1
0000000142cf65ad  0f28f1               movaps   xmm6, xmm1
0000000142cf65b0  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cf65b4  0f28cd               movaps   xmm1, xmm5
0000000142cf65b7  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cf65bb  410f59ca             mulps    xmm1, xmm10
0000000142cf65bf  410f59f2             mulps    xmm6, xmm10
0000000142cf65c3  0f5cf0               subps    xmm6, xmm0
0000000142cf65c6  410f28c0             movaps   xmm0, xmm8
0000000142cf65ca  0f59c5               mulps    xmm0, xmm5
0000000142cf65cd  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf65d1  0f5cc8               subps    xmm1, xmm0
0000000142cf65d4  0f28c5               movaps   xmm0, xmm5
0000000142cf65d7  410f59c5             mulps    xmm0, xmm13
0000000142cf65db  0f58f6               addps    xmm6, xmm6
0000000142cf65de  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf65e2  0f58c8               addps    xmm1, xmm0
0000000142cf65e5  0f28c2               movaps   xmm0, xmm2
0000000142cf65e8  410f59c3             mulps    xmm0, xmm11
0000000142cf65ec  0f58f7               addps    xmm6, xmm7
0000000142cf65ef  0f28e1               movaps   xmm4, xmm1
0000000142cf65f2  440f59c1             mulps    xmm8, xmm1
0000000142cf65f6  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf65fa  0f28ca               movaps   xmm1, xmm2
0000000142cf65fd  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf6601  410f59e2             mulps    xmm4, xmm10
0000000142cf6605  410f59c9             mulps    xmm1, xmm9
0000000142cf6609  410f5ce0             subps    xmm4, xmm8
0000000142cf660d  0f5cc8               subps    xmm1, xmm0
0000000142cf6610  0f28c2               movaps   xmm0, xmm2
0000000142cf6613  410f59c4             mulps    xmm0, xmm12
0000000142cf6617  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf661b  0f58e4               addps    xmm4, xmm4
0000000142cf661e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6622  0f58c8               addps    xmm1, xmm0
0000000142cf6625  0f58e5               addps    xmm4, xmm5
0000000142cf6628  0f28d9               movaps   xmm3, xmm1
0000000142cf662b  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf662f  410f59d9             mulps    xmm3, xmm9
0000000142cf6633  0f582424             addps    xmm4, xmmword ptr [rsp]
0000000142cf6637  410f59cb             mulps    xmm1, xmm11
0000000142cf663b  0f5cd9               subps    xmm3, xmm1
0000000142cf663e  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf6642  0f58db               addps    xmm3, xmm3
0000000142cf6645  0f58da               addps    xmm3, xmm2
0000000142cf6648  410f58df             addps    xmm3, xmm15
0000000142cf664c  0f5cdc               subps    xmm3, xmm4
0000000142cf664f  0f59de               mulps    xmm3, xmm6
0000000142cf6652  e9a4010000           jmp      0x142cf67fb
0000000142cf6657  410f10baf0000000     movups   xmm7, xmmword ptr [r10 + 0xf0]
0000000142cf665f  410f10aae0000000     movups   xmm5, xmmword ptr [r10 + 0xe0]
0000000142cf6667  0f28cf               movaps   xmm1, xmm7
0000000142cf666a  498b4208             mov      rax, qword ptr [r10 + 8]
0000000142cf666e  0f28c7               movaps   xmm0, xmm7
0000000142cf6671  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142cf6675  410f59c9             mulps    xmm1, xmm9
0000000142cf6679  4963d1               movsxd   rdx, r9d
0000000142cf667c  488b08               mov      rcx, qword ptr [rax]
0000000142cf667f  4803d2               add      rdx, rdx
0000000142cf6682  410f59c3             mulps    xmm0, xmm11
0000000142cf6686  0f1014d1             movups   xmm2, xmmword ptr [rcx + rdx*8]
0000000142cf668a  0f5cc8               subps    xmm1, xmm0
0000000142cf668d  0f28c7               movaps   xmm0, xmm7
0000000142cf6690  410f59c4             mulps    xmm0, xmm12
0000000142cf6694  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6698  0f58c8               addps    xmm1, xmm0
0000000142cf669b  0f28c5               movaps   xmm0, xmm5
0000000142cf669e  410f59c3             mulps    xmm0, xmm11
0000000142cf66a2  0f28f1               movaps   xmm6, xmm1
0000000142cf66a5  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cf66a9  410f59cb             mulps    xmm1, xmm11
0000000142cf66ad  410f59f1             mulps    xmm6, xmm9
0000000142cf66b1  0f5cf1               subps    xmm6, xmm1
0000000142cf66b4  0f28cd               movaps   xmm1, xmm5
0000000142cf66b7  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cf66bb  410f59c9             mulps    xmm1, xmm9
0000000142cf66bf  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf66c3  0f58f6               addps    xmm6, xmm6
0000000142cf66c6  0f5cc8               subps    xmm1, xmm0
0000000142cf66c9  0f28c5               movaps   xmm0, xmm5
0000000142cf66cc  410f59c4             mulps    xmm0, xmm12
0000000142cf66d0  0f58f7               addps    xmm6, xmm7
0000000142cf66d3  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf66d7  0f58c8               addps    xmm1, xmm0
0000000142cf66da  410f28c0             movaps   xmm0, xmm8
0000000142cf66de  0f59c2               mulps    xmm0, xmm2
0000000142cf66e1  0f28e1               movaps   xmm4, xmm1
0000000142cf66e4  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf66e8  410f59cb             mulps    xmm1, xmm11
0000000142cf66ec  410f59e1             mulps    xmm4, xmm9
0000000142cf66f0  0f5ce1               subps    xmm4, xmm1
0000000142cf66f3  0f28ca               movaps   xmm1, xmm2
0000000142cf66f6  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf66fa  410f59ca             mulps    xmm1, xmm10
0000000142cf66fe  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf6702  0f58e4               addps    xmm4, xmm4
0000000142cf6705  0f5cc8               subps    xmm1, xmm0
0000000142cf6708  0f28c2               movaps   xmm0, xmm2
0000000142cf670b  410f59c5             mulps    xmm0, xmm13
0000000142cf670f  0f58e5               addps    xmm4, xmm5
0000000142cf6712  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf6716  0f58c8               addps    xmm1, xmm0
0000000142cf6719  410f58e7             addps    xmm4, xmm15
0000000142cf671d  0f28d9               movaps   xmm3, xmm1
0000000142cf6720  440f59c1             mulps    xmm8, xmm1
0000000142cf6724  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf6728  410f59da             mulps    xmm3, xmm10
0000000142cf672c  410f5cd8             subps    xmm3, xmm8
0000000142cf6730  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf6734  0f58db               addps    xmm3, xmm3
0000000142cf6737  0f58da               addps    xmm3, xmm2
0000000142cf673a  0f581c24             addps    xmm3, xmmword ptr [rsp]
0000000142cf673e  0f5cdc               subps    xmm3, xmm4
0000000142cf6741  0f59de               mulps    xmm3, xmm6
0000000142cf6744  e9b2000000           jmp      0x142cf67fb
0000000142cf6749  498b02               mov      rax, qword ptr [r10]
0000000142cf674c  4963d0               movsxd   rdx, r8d
0000000142cf674f  4803d2               add      rdx, rdx
0000000142cf6752  488b08               mov      rcx, qword ptr [rax]
0000000142cf6755  498b4208             mov      rax, qword ptr [r10 + 8]
0000000142cf6759  0f102cd1             movups   xmm5, xmmword ptr [rcx + rdx*8]
0000000142cf675d  488b08               mov      rcx, qword ptr [rax]
0000000142cf6760  0f28cd               movaps   xmm1, xmm5
0000000142cf6763  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cf6767  0f28c5               movaps   xmm0, xmm5
0000000142cf676a  410f59c9             mulps    xmm1, xmm9
0000000142cf676e  4963d1               movsxd   rdx, r9d
0000000142cf6771  410f59c3             mulps    xmm0, xmm11
0000000142cf6775  4803d2               add      rdx, rdx
0000000142cf6778  0f1014d1             movups   xmm2, xmmword ptr [rcx + rdx*8]
0000000142cf677c  0f5cc8               subps    xmm1, xmm0
0000000142cf677f  0f28c5               movaps   xmm0, xmm5
0000000142cf6782  410f59c4             mulps    xmm0, xmm12
0000000142cf6786  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf678a  0f58c8               addps    xmm1, xmm0
0000000142cf678d  410f28c0             movaps   xmm0, xmm8
0000000142cf6791  0f59c2               mulps    xmm0, xmm2
0000000142cf6794  0f28e1               movaps   xmm4, xmm1
0000000142cf6797  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf679b  410f59cb             mulps    xmm1, xmm11
0000000142cf679f  410f59e1             mulps    xmm4, xmm9
0000000142cf67a3  0f5ce1               subps    xmm4, xmm1
0000000142cf67a6  0f28ca               movaps   xmm1, xmm2
0000000142cf67a9  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf67ad  410f59ca             mulps    xmm1, xmm10
0000000142cf67b1  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf67b5  0f58e4               addps    xmm4, xmm4
0000000142cf67b8  0f5cc8               subps    xmm1, xmm0
0000000142cf67bb  0f28c2               movaps   xmm0, xmm2
0000000142cf67be  410f59c5             mulps    xmm0, xmm13
0000000142cf67c2  0f58e5               addps    xmm4, xmm5
0000000142cf67c5  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf67c9  0f58c8               addps    xmm1, xmm0
0000000142cf67cc  410f58e7             addps    xmm4, xmm15
0000000142cf67d0  0f28d9               movaps   xmm3, xmm1
0000000142cf67d3  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cf67d7  410f59da             mulps    xmm3, xmm10
0000000142cf67db  410f59c8             mulps    xmm1, xmm8
0000000142cf67df  0f5cd9               subps    xmm3, xmm1
0000000142cf67e2  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf67e6  0f58db               addps    xmm3, xmm3
0000000142cf67e9  0f58da               addps    xmm3, xmm2
0000000142cf67ec  0f581c24             addps    xmm3, xmmword ptr [rsp]
0000000142cf67f0  0f5cdc               subps    xmm3, xmm4
0000000142cf67f3  410f599af0000000     mulps    xmm3, xmmword ptr [r10 + 0xf0]
0000000142cf67fb  0f28cb               movaps   xmm1, xmm3
0000000142cf67fe  b001                 mov      al, 1
0000000142cf6800  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cf6804  f30f58d9             addss    xmm3, xmm1
0000000142cf6808  0f28c1               movaps   xmm0, xmm1
0000000142cf680b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf680f  f30f58d8             addss    xmm3, xmm0
0000000142cf6813  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf6817  410f111b             movups   xmmword ptr [r11], xmm3
0000000142cf681b  440f286c2430         movaps   xmm13, xmmword ptr [rsp + 0x30]
0000000142cf6821  4c8d9c24b8000000     lea      r11, [rsp + 0xb8]
0000000142cf6829  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cf682e  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cf6833  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cf6838  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cf683d  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cf6842  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cf6847  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cf684c  440f28742420         movaps   xmm14, xmmword ptr [rsp + 0x20]
0000000142cf6852  440f287c2410         movaps   xmm15, xmmword ptr [rsp + 0x10]
0000000142cf6858  498be3               mov      rsp, r11
0000000142cf685b  c3                   ret      
