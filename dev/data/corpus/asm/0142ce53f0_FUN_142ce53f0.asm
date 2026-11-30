; 0x142ce53f0..0x142ce5a3a linear .pdata disassembly
0000000142ce53f0  488bc4               mov      rax, rsp
0000000142ce53f3  48895808             mov      qword ptr [rax + 8], rbx
0000000142ce53f7  57                   push     rdi
0000000142ce53f8  4881ec10010000       sub      rsp, 0x110
0000000142ce53ff  410f109010010000     movups   xmm2, xmmword ptr [r8 + 0x110]
0000000142ce5407  498bf9               mov      rdi, r9
0000000142ce540a  4c631a               movsxd   r11, dword ptr [rdx]
0000000142ce540d  488bd9               mov      rbx, rcx
0000000142ce5410  488b8910010000       mov      rcx, qword ptr [rcx + 0x110]
0000000142ce5417  4d03db               add      r11, r11
0000000142ce541a  410f10a030010000     movups   xmm4, xmmword ptr [r8 + 0x130]
0000000142ce5422  4c634a04             movsxd   r9, dword ptr [rdx + 4]
0000000142ce5426  4c635208             movsxd   r10, dword ptr [rdx + 8]
0000000142ce542a  4d03c9               add      r9, r9
0000000142ce542d  410f10a870010000     movups   xmm5, xmmword ptr [r8 + 0x170]
0000000142ce5435  4d03d2               add      r10, r10
0000000142ce5438  4863520c             movsxd   rdx, dword ptr [rdx + 0xc]
0000000142ce543c  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142ce5440  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142ce5444  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142ce5449  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142ce544e  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142ce5453  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142ce5458  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142ce545d  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142ce5465  440f29b068ffffff     movaps   xmmword ptr [rax - 0x98], xmm14
0000000142ce546d  440f297c2470         movaps   xmmword ptr [rsp + 0x70], xmm15
0000000142ce5473  4803d2               add      rdx, rdx
0000000142ce5476  420f101cc9           movups   xmm3, xmmword ptr [rcx + r9*8]
0000000142ce547b  450f108800010000     movups   xmm9, xmmword ptr [r8 + 0x100]
0000000142ce5483  0f28c3               movaps   xmm0, xmm3
0000000142ce5486  460f1004d9           movups   xmm8, xmmword ptr [rcx + r11*8]
0000000142ce548b  450f28e1             movaps   xmm12, xmm9
0000000142ce548f  0f1404d1             unpcklps xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce5493  450f28f0             movaps   xmm14, xmm8
0000000142ce5497  460f1434d1           unpcklps xmm14, xmmword ptr [rcx + r10*8]
0000000142ce549c  450f28d9             movaps   xmm11, xmm9
0000000142ce54a0  0f151cd1             unpckhps xmm3, xmmword ptr [rcx + rdx*8]
0000000142ce54a4  450f28ee             movaps   xmm13, xmm14
0000000142ce54a8  460f1504d1           unpckhps xmm8, xmmword ptr [rcx + r10*8]
0000000142ce54ad  450f109080010000     movups   xmm10, xmmword ptr [r8 + 0x180]
0000000142ce54b5  410f10b890010000     movups   xmm7, xmmword ptr [r8 + 0x190]
0000000142ce54bd  410f28f2             movaps   xmm6, xmm10
0000000142ce54c1  450f10b860010000     movups   xmm15, xmmword ptr [r8 + 0x160]
0000000142ce54c9  440f14e8             unpcklps xmm13, xmm0
0000000142ce54cd  440f15f0             unpckhps xmm14, xmm0
0000000142ce54d1  0f28c2               movaps   xmm0, xmm2
0000000142ce54d4  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce54d8  410f59c6             mulps    xmm0, xmm14
0000000142ce54dc  450fc6e100           shufps   xmm12, xmm9, 0
0000000142ce54e1  450fc6d955           shufps   xmm11, xmm9, 0x55
0000000142ce54e6  440f14c3             unpcklps xmm8, xmm3
0000000142ce54ea  410f109820010000     movups   xmm3, xmmword ptr [r8 + 0x120]
0000000142ce54f2  450f59e5             mulps    xmm12, xmm13
0000000142ce54f6  0f28cb               movaps   xmm1, xmm3
0000000142ce54f9  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce54fd  410f59c8             mulps    xmm1, xmm8
0000000142ce5501  440f58e0             addps    xmm12, xmm0
0000000142ce5505  450f59dd             mulps    xmm11, xmm13
0000000142ce5509  0f28c4               movaps   xmm0, xmm4
0000000142ce550c  450fc6c9aa           shufps   xmm9, xmm9, 0xaa
0000000142ce5511  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce5515  410fc6f2aa           shufps   xmm6, xmm10, 0xaa
0000000142ce551a  440f58e1             addps    xmm12, xmm1
0000000142ce551e  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142ce5524  0f28cd               movaps   xmm1, xmm5
0000000142ce5527  450f59cd             mulps    xmm9, xmm13
0000000142ce552b  0fc6cd00             shufps   xmm1, xmm5, 0
0000000142ce552f  440f58e0             addps    xmm12, xmm0
0000000142ce5533  0f28c2               movaps   xmm0, xmm2
0000000142ce5536  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce553a  410f59c6             mulps    xmm0, xmm14
0000000142ce553e  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce5542  440f59e1             mulps    xmm12, xmm1
0000000142ce5546  0f28cb               movaps   xmm1, xmm3
0000000142ce5549  440f58d8             addps    xmm11, xmm0
0000000142ce554d  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce5551  410f59c8             mulps    xmm1, xmm8
0000000142ce5555  0f28c4               movaps   xmm0, xmm4
0000000142ce5558  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce555c  440f58d9             addps    xmm11, xmm1
0000000142ce5560  0f28cd               movaps   xmm1, xmm5
0000000142ce5563  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142ce5567  440f58d8             addps    xmm11, xmm0
0000000142ce556b  440f59d9             mulps    xmm11, xmm1
0000000142ce556f  410f59d6             mulps    xmm2, xmm14
0000000142ce5573  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce5577  410f59d8             mulps    xmm3, xmm8
0000000142ce557b  440f58ca             addps    xmm9, xmm2
0000000142ce557f  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce5583  660f6f1515c22900     movdqa   xmm2, xmmword ptr [rip + 0x29c215]
0000000142ce558b  0f57d6               xorps    xmm2, xmm6
0000000142ce558e  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce5592  440f58cb             addps    xmm9, xmm3
0000000142ce5596  410f28db             movaps   xmm3, xmm11
0000000142ce559a  410f59db             mulps    xmm3, xmm11
0000000142ce559e  440f58cc             addps    xmm9, xmm4
0000000142ce55a2  440f59cd             mulps    xmm9, xmm5
0000000142ce55a6  410f28c1             movaps   xmm0, xmm9
0000000142ce55aa  410f59c1             mulps    xmm0, xmm9
0000000142ce55ae  0f58d8               addps    xmm3, xmm0
0000000142ce55b1  0f28c3               movaps   xmm0, xmm3
0000000142ce55b4  0f5805e57a9000       addps    xmm0, xmmword ptr [rip + 0x907ae5]
0000000142ce55bb  0f52c8               rsqrtps  xmm1, xmm0
0000000142ce55be  0f28c7               movaps   xmm0, xmm7
0000000142ce55c1  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000142ce55c5  0f59cb               mulps    xmm1, xmm3
0000000142ce55c8  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ce55cc  0f59c8               mulps    xmm1, xmm0
0000000142ce55cf  410f58cc             addps    xmm1, xmm12
0000000142ce55d3  0f5dce               minps    xmm1, xmm6
0000000142ce55d6  0f5fd1               maxps    xmm2, xmm1
0000000142ce55d9  410f28cc             movaps   xmm1, xmm12
0000000142ce55dd  0f5cca               subps    xmm1, xmm2
0000000142ce55e0  0f58f2               addps    xmm6, xmm2
0000000142ce55e3  0f28c1               movaps   xmm0, xmm1
0000000142ce55e6  0f59c1               mulps    xmm0, xmm1
0000000142ce55e9  0f59fe               mulps    xmm7, xmm6
0000000142ce55ec  0f58c3               addps    xmm0, xmm3
0000000142ce55ef  0f5805aa7a9000       addps    xmm0, xmmword ptr [rip + 0x907aaa]
0000000142ce55f6  0f52d8               rsqrtps  xmm3, xmm0
0000000142ce55f9  410f28c2             movaps   xmm0, xmm10
0000000142ce55fd  410fc6c200           shufps   xmm0, xmm10, 0
0000000142ce5602  0f58f8               addps    xmm7, xmm0
0000000142ce5605  0f28e3               movaps   xmm4, xmm3
0000000142ce5608  0f59e1               mulps    xmm4, xmm1
0000000142ce560b  0f28eb               movaps   xmm5, xmm3
0000000142ce560e  410f59eb             mulps    xmm5, xmm11
0000000142ce5612  410f59d9             mulps    xmm3, xmm9
0000000142ce5616  0f28d4               movaps   xmm2, xmm4
0000000142ce5619  0f59d1               mulps    xmm2, xmm1
0000000142ce561c  0f28c5               movaps   xmm0, xmm5
0000000142ce561f  410f59c3             mulps    xmm0, xmm11
0000000142ce5623  0f28cb               movaps   xmm1, xmm3
0000000142ce5626  410f59c9             mulps    xmm1, xmm9
0000000142ce562a  0f58d0               addps    xmm2, xmm0
0000000142ce562d  0f58d1               addps    xmm2, xmm1
0000000142ce5630  0f280dc9f32900       movaps   xmm1, xmmword ptr [rip + 0x29f3c9]
0000000142ce5637  0f28c1               movaps   xmm0, xmm1
0000000142ce563a  0f5cd7               subps    xmm2, xmm7
0000000142ce563d  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce5641  0f50c0               movmskps eax, xmm0
0000000142ce5644  83f80f               cmp      eax, 0xf
0000000142ce5647  0f84a6030000         je       0x142ce59f3
0000000142ce564d  410f10b0c0000000     movups   xmm6, xmmword ptr [r8 + 0xc0]
0000000142ce5655  450f108090000000     movups   xmm8, xmmword ptr [r8 + 0x90]
0000000142ce565d  0f28fe               movaps   xmm7, xmm6
0000000142ce5660  450f109080000000     movups   xmm10, xmmword ptr [r8 + 0x80]
0000000142ce5668  0f5dd1               minps    xmm2, xmm1
0000000142ce566b  0fc6fe00             shufps   xmm7, xmm6, 0
0000000142ce566f  410f28cf             movaps   xmm1, xmm15
0000000142ce5673  410fc6cf00           shufps   xmm1, xmm15, 0
0000000142ce5678  0f28c2               movaps   xmm0, xmm2
0000000142ce567b  0f59c4               mulps    xmm0, xmm4
0000000142ce567e  410f10a0f0000000     movups   xmm4, xmmword ptr [r8 + 0xf0]
0000000142ce5686  440f5ce0             subps    xmm12, xmm0
0000000142ce568a  0f28c2               movaps   xmm0, xmm2
0000000142ce568d  0f59c5               mulps    xmm0, xmm5
0000000142ce5690  0f28ee               movaps   xmm5, xmm6
0000000142ce5693  0f59d3               mulps    xmm2, xmm3
0000000142ce5696  410f1098e0000000     movups   xmm3, xmmword ptr [r8 + 0xe0]
0000000142ce569e  440f59e1             mulps    xmm12, xmm1
0000000142ce56a2  440f5cd8             subps    xmm11, xmm0
0000000142ce56a6  0fc6ee55             shufps   xmm5, xmm6, 0x55
0000000142ce56aa  440f5cca             subps    xmm9, xmm2
0000000142ce56ae  410f1090d0000000     movups   xmm2, xmmword ptr [r8 + 0xd0]
0000000142ce56b6  410f28cf             movaps   xmm1, xmm15
0000000142ce56ba  410fc6cf55           shufps   xmm1, xmm15, 0x55
0000000142ce56bf  0f28c2               movaps   xmm0, xmm2
0000000142ce56c2  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce56c6  440f59d9             mulps    xmm11, xmm1
0000000142ce56ca  0f28cb               movaps   xmm1, xmm3
0000000142ce56cd  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce56d1  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142ce56d5  450fc6ffaa           shufps   xmm15, xmm15, 0xaa
0000000142ce56da  410f59c3             mulps    xmm0, xmm11
0000000142ce56de  450f59cf             mulps    xmm9, xmm15
0000000142ce56e2  410f59fc             mulps    xmm7, xmm12
0000000142ce56e6  410f59ec             mulps    xmm5, xmm12
0000000142ce56ea  410f59c9             mulps    xmm1, xmm9
0000000142ce56ee  0f58f8               addps    xmm7, xmm0
0000000142ce56f1  410f59f4             mulps    xmm6, xmm12
0000000142ce56f5  0f28c4               movaps   xmm0, xmm4
0000000142ce56f8  440f292424           movaps   xmmword ptr [rsp], xmm12
0000000142ce56fd  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce5701  440f295c2410         movaps   xmmword ptr [rsp + 0x10], xmm11
0000000142ce5707  0f58f9               addps    xmm7, xmm1
0000000142ce570a  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142ce5710  0f28cb               movaps   xmm1, xmm3
0000000142ce5713  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce5717  410f59c9             mulps    xmm1, xmm9
0000000142ce571b  0f58f8               addps    xmm7, xmm0
0000000142ce571e  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce5722  0f28c2               movaps   xmm0, xmm2
0000000142ce5725  410f59d9             mulps    xmm3, xmm9
0000000142ce5729  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce572d  410f59c3             mulps    xmm0, xmm11
0000000142ce5731  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce5735  440f28ff             movaps   xmm15, xmm7
0000000142ce5739  410f59d3             mulps    xmm2, xmm11
0000000142ce573d  450f5cfd             subps    xmm15, xmm13
0000000142ce5741  0f58e8               addps    xmm5, xmm0
0000000142ce5744  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142ce5749  0f28c4               movaps   xmm0, xmm4
0000000142ce574c  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce5750  0f58f2               addps    xmm6, xmm2
0000000142ce5753  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce5757  0f58e9               addps    xmm5, xmm1
0000000142ce575a  0f58f3               addps    xmm6, xmm3
0000000142ce575d  0f58e8               addps    xmm5, xmm0
0000000142ce5760  410f28c7             movaps   xmm0, xmm15
0000000142ce5764  410f59c7             mulps    xmm0, xmm15
0000000142ce5768  0f58f4               addps    xmm6, xmm4
0000000142ce576b  440f28ed             movaps   xmm13, xmm5
0000000142ce576f  0f296c2440           movaps   xmmword ptr [rsp + 0x40], xmm5
0000000142ce5774  450f5cee             subps    xmm13, xmm14
0000000142ce5778  440f28f6             movaps   xmm14, xmm6
0000000142ce577c  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142ce5781  440f5c742430         subps    xmm14, xmmword ptr [rsp + 0x30]
0000000142ce5787  410f28d5             movaps   xmm2, xmm13
0000000142ce578b  410f59d5             mulps    xmm2, xmm13
0000000142ce578f  410f28ce             movaps   xmm1, xmm14
0000000142ce5793  410f59ce             mulps    xmm1, xmm14
0000000142ce5797  0f58d0               addps    xmm2, xmm0
0000000142ce579a  0f58d1               addps    xmm2, xmm1
0000000142ce579d  0f5815fc789000       addps    xmm2, xmmword ptr [rip + 0x9078fc]
0000000142ce57a4  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142ce57ab  410f28c0             movaps   xmm0, xmm8
0000000142ce57af  410fc6c000           shufps   xmm0, xmm8, 0
0000000142ce57b4  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce57b9  420f103cd8           movups   xmm7, xmmword ptr [rax + r11*8]
0000000142ce57be  420f1034c8           movups   xmm6, xmmword ptr [rax + r9*8]
0000000142ce57c3  0f28df               movaps   xmm3, xmm7
0000000142ce57c6  420f141cd0           unpcklps xmm3, xmmword ptr [rax + r10*8]
0000000142ce57cb  420f153cd0           unpckhps xmm7, xmmword ptr [rax + r10*8]
0000000142ce57d0  440f52da             rsqrtps  xmm11, xmm2
0000000142ce57d4  0f28d6               movaps   xmm2, xmm6
0000000142ce57d7  0f1414d0             unpcklps xmm2, xmmword ptr [rax + rdx*8]
0000000142ce57db  0f1534d0             unpckhps xmm6, xmmword ptr [rax + rdx*8]
0000000142ce57df  450f28cb             movaps   xmm9, xmm11
0000000142ce57e3  450fc6d200           shufps   xmm10, xmm10, 0
0000000142ce57e8  450f28e3             movaps   xmm12, xmm11
0000000142ce57ec  440f591424           mulps    xmm10, xmmword ptr [rsp]
0000000142ce57f1  450f59cf             mulps    xmm9, xmm15
0000000142ce57f5  450f59e5             mulps    xmm12, xmm13
0000000142ce57f9  440f58d0             addps    xmm10, xmm0
0000000142ce57fd  0f14fe               unpcklps xmm7, xmm6
0000000142ce5800  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce5808  0f28c8               movaps   xmm1, xmm0
0000000142ce580b  450f59de             mulps    xmm11, xmm14
0000000142ce580f  0fc6c800             shufps   xmm1, xmm0, 0
0000000142ce5813  0f594c2420           mulps    xmm1, xmmword ptr [rsp + 0x20]
0000000142ce5818  440f58d1             addps    xmm10, xmm1
0000000142ce581c  410f1088b0000000     movups   xmm1, xmmword ptr [r8 + 0xb0]
0000000142ce5824  0f28c1               movaps   xmm0, xmm1
0000000142ce5827  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce582b  0f28cb               movaps   xmm1, xmm3
0000000142ce582e  0f14ca               unpcklps xmm1, xmm2
0000000142ce5831  0f15da               unpckhps xmm3, xmm2
0000000142ce5834  440f58d0             addps    xmm10, xmm0
0000000142ce5838  410f108080000000     movups   xmm0, xmmword ptr [r8 + 0x80]
0000000142ce5840  440f28c0             movaps   xmm8, xmm0
0000000142ce5844  440fc6c055           shufps   xmm8, xmm0, 0x55
0000000142ce5849  440f590424           mulps    xmm8, xmmword ptr [rsp]
0000000142ce584e  440f5cd1             subps    xmm10, xmm1
0000000142ce5852  410f108890000000     movups   xmm1, xmmword ptr [r8 + 0x90]
0000000142ce585a  0f28c1               movaps   xmm0, xmm1
0000000142ce585d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce5861  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce5866  440f58c0             addps    xmm8, xmm0
0000000142ce586a  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce5872  0f28c8               movaps   xmm1, xmm0
0000000142ce5875  0fc6c855             shufps   xmm1, xmm0, 0x55
0000000142ce5879  0f594c2420           mulps    xmm1, xmmword ptr [rsp + 0x20]
0000000142ce587e  440f58c1             addps    xmm8, xmm1
0000000142ce5882  410f1088b0000000     movups   xmm1, xmmword ptr [r8 + 0xb0]
0000000142ce588a  0f28c1               movaps   xmm0, xmm1
0000000142ce588d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce5891  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce5895  440f58c0             addps    xmm8, xmm0
0000000142ce5899  410f108090000000     movups   xmm0, xmmword ptr [r8 + 0x90]
0000000142ce58a1  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce58a5  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce58aa  440f5cc3             subps    xmm8, xmm3
0000000142ce58ae  410f109880000000     movups   xmm3, xmmword ptr [r8 + 0x80]
0000000142ce58b6  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce58ba  0f591c24             mulps    xmm3, xmmword ptr [rsp]
0000000142ce58be  410f28d0             movaps   xmm2, xmm8
0000000142ce58c2  410f59d4             mulps    xmm2, xmm12
0000000142ce58c6  0f58d8               addps    xmm3, xmm0
0000000142ce58c9  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce58d1  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce58d5  0f59442420           mulps    xmm0, xmmword ptr [rsp + 0x20]
0000000142ce58da  0f58d8               addps    xmm3, xmm0
0000000142ce58dd  410f28c2             movaps   xmm0, xmm10
0000000142ce58e1  410f59c1             mulps    xmm0, xmm9
0000000142ce58e5  0f58d9               addps    xmm3, xmm1
0000000142ce58e8  0f58d0               addps    xmm2, xmm0
0000000142ce58eb  0f5cdf               subps    xmm3, xmm7
0000000142ce58ee  0f28cb               movaps   xmm1, xmm3
0000000142ce58f1  410f59cb             mulps    xmm1, xmm11
0000000142ce58f5  0f58d1               addps    xmm2, xmm1
0000000142ce58f8  0f28c2               movaps   xmm0, xmm2
0000000142ce58fb  410f59c1             mulps    xmm0, xmm9
0000000142ce58ff  440f5cd0             subps    xmm10, xmm0
0000000142ce5903  0f28c2               movaps   xmm0, xmm2
0000000142ce5906  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000142ce590b  410f59c4             mulps    xmm0, xmm12
0000000142ce590f  410f59d3             mulps    xmm2, xmm11
0000000142ce5913  450f59e5             mulps    xmm12, xmm13
0000000142ce5917  440f5cc0             subps    xmm8, xmm0
0000000142ce591b  450f59cf             mulps    xmm9, xmm15
0000000142ce591f  0f5cda               subps    xmm3, xmm2
0000000142ce5922  450f59de             mulps    xmm11, xmm14
0000000142ce5926  410f28c2             movaps   xmm0, xmm10
0000000142ce592a  410f59c2             mulps    xmm0, xmm10
0000000142ce592e  450f58e1             addps    xmm12, xmm9
0000000142ce5932  0f28cb               movaps   xmm1, xmm3
0000000142ce5935  0f295c2430           movaps   xmmword ptr [rsp + 0x30], xmm3
0000000142ce593a  0f59cb               mulps    xmm1, xmm3
0000000142ce593d  410f28d0             movaps   xmm2, xmm8
0000000142ce5941  410f59d0             mulps    xmm2, xmm8
0000000142ce5945  0f28dd               movaps   xmm3, xmm5
0000000142ce5948  0f286c2450           movaps   xmm5, xmmword ptr [rsp + 0x50]
0000000142ce594d  450f58e3             addps    xmm12, xmm11
0000000142ce5951  0f58d0               addps    xmm2, xmm0
0000000142ce5954  410f108080010000     movups   xmm0, xmmword ptr [r8 + 0x180]
0000000142ce595c  0fc6c0ff             shufps   xmm0, xmm0, 0xff
0000000142ce5960  0f5907               mulps    xmm0, xmmword ptr [rdi]
0000000142ce5963  0f58d1               addps    xmm2, xmm1
0000000142ce5966  440f59e0             mulps    xmm12, xmm0
0000000142ce596a  0f58152f779000       addps    xmm2, xmmword ptr [rip + 0x90772f]
0000000142ce5971  0f52ca               rsqrtps  xmm1, xmm2
0000000142ce5974  410f59cc             mulps    xmm1, xmm12
0000000142ce5978  0f5d0da1533800       minps    xmm1, xmmword ptr [rip + 0x3853a1]
0000000142ce597f  0f28c1               movaps   xmm0, xmm1
0000000142ce5982  410f59c0             mulps    xmm0, xmm8
0000000142ce5986  0f5cd8               subps    xmm3, xmm0
0000000142ce5989  0f28c1               movaps   xmm0, xmm1
0000000142ce598c  0f594c2430           mulps    xmm1, xmmword ptr [rsp + 0x30]
0000000142ce5991  410f59c2             mulps    xmm0, xmm10
0000000142ce5995  0f5ce1               subps    xmm4, xmm1
0000000142ce5998  0f5ce8               subps    xmm5, xmm0
0000000142ce599b  0f28cc               movaps   xmm1, xmm4
0000000142ce599e  0f15255bf02900       unpckhps xmm4, xmmword ptr [rip + 0x29f05b]
0000000142ce59a5  0f140d54f02900       unpcklps xmm1, xmmword ptr [rip + 0x29f054]
0000000142ce59ac  0f28d5               movaps   xmm2, xmm5
0000000142ce59af  0f15eb               unpckhps xmm5, xmm3
0000000142ce59b2  0f14d3               unpcklps xmm2, xmm3
0000000142ce59b5  0f28c2               movaps   xmm0, xmm2
0000000142ce59b8  0fc6d1ee             shufps   xmm2, xmm1, 0xee
0000000142ce59bc  0fc6c144             shufps   xmm0, xmm1, 0x44
0000000142ce59c0  420f1104d9           movups   xmmword ptr [rcx + r11*8], xmm0
0000000142ce59c5  0f28c5               movaps   xmm0, xmm5
0000000142ce59c8  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce59cf  0fc6c444             shufps   xmm0, xmm4, 0x44
0000000142ce59d3  0fc6ecee             shufps   xmm5, xmm4, 0xee
0000000142ce59d7  420f1114c8           movups   xmmword ptr [rax + r9*8], xmm2
0000000142ce59dc  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce59e3  420f1104d0           movups   xmmword ptr [rax + r10*8], xmm0
0000000142ce59e8  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce59ef  0f112cd0             movups   xmmword ptr [rax + rdx*8], xmm5
0000000142ce59f3  440f287c2470         movaps   xmm15, xmmword ptr [rsp + 0x70]
0000000142ce59f9  4c8d9c2410010000     lea      r11, [rsp + 0x110]
0000000142ce5a01  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000142ce5a05  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142ce5a0a  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142ce5a0f  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142ce5a14  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142ce5a19  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142ce5a1e  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142ce5a23  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142ce5a28  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142ce5a2d  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142ce5a35  498be3               mov      rsp, r11
0000000142ce5a38  5f                   pop      rdi
0000000142ce5a39  c3                   ret      
