; 0x142ccce40..0x142ccd219 linear .pdata disassembly
0000000142ccce40  488bc4               mov      rax, rsp
0000000142ccce43  4881ecb8000000       sub      rsp, 0xb8
0000000142ccce4a  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142ccce4d  410f106810           movups   xmm5, xmmword ptr [r8 + 0x10]
0000000142ccce52  0f28c4               movaps   xmm0, xmm4
0000000142ccce55  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142ccce59  0f28dc               movaps   xmm3, xmm4
0000000142ccce5c  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142ccce60  0f28cc               movaps   xmm1, xmm4
0000000142ccce63  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000142ccce67  0f28d4               movaps   xmm2, xmm4
0000000142ccce6a  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142ccce6e  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142ccce73  f3440f104120         movss    xmm8, dword ptr [rcx + 0x20]
0000000142ccce79  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142ccce7e  410f28f0             movaps   xmm6, xmm8
0000000142ccce82  f30f593576412b00     mulss    xmm6, dword ptr [rip + 0x2b4176]
0000000142ccce8a  450f28c8             movaps   xmm9, xmm8
0000000142ccce8e  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142ccce93  f3450f58c8           addss    xmm9, xmm8
0000000142ccce98  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142ccce9d  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cccea2  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000142cccea8  440f29742420         movaps   xmmword ptr [rsp + 0x20], xmm14
0000000142ccceae  440f297c2410         movaps   xmmword ptr [rsp + 0x10], xmm15
0000000142ccceb4  450f57db             xorps    xmm11, xmm11
0000000142ccceb8  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142cccebc  440f28e5             movaps   xmm12, xmm5
0000000142cccec0  450f1031             movups   xmm14, xmmword ptr [r9]
0000000142cccec4  f30f10d8             movss    xmm3, xmm0
0000000142cccec8  440f283d307b2b00     movaps   xmm15, xmmword ptr [rip + 0x2b7b30]
0000000142ccced0  440f28ed             movaps   xmm13, xmm5
0000000142ccced4  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142ccced8  f30f10d9             movss    xmm3, xmm1
0000000142cccedc  440fc6e5c9           shufps   xmm12, xmm5, 0xc9
0000000142cccee1  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cccee5  0fc6d4ff             shufps   xmm2, xmm4, 0xff
0000000142cccee9  f30f10da             movss    xmm3, xmm2
0000000142ccceed  440fc6edff           shufps   xmm13, xmm5, 0xff
0000000142cccef2  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142cccef6  0f28cb               movaps   xmm1, xmm3
0000000142cccef9  0f28c3               movaps   xmm0, xmm3
0000000142cccefc  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cccf00  0f59cd               mulps    xmm1, xmm5
0000000142cccf03  410f59c4             mulps    xmm0, xmm12
0000000142cccf07  0f5cc8               subps    xmm1, xmm0
0000000142cccf0a  0f28c3               movaps   xmm0, xmm3
0000000142cccf0d  410f59c5             mulps    xmm0, xmm13
0000000142cccf11  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cccf15  0f58c8               addps    xmm1, xmm0
0000000142cccf18  440f28d1             movaps   xmm10, xmm1
0000000142cccf1c  440fc6d1c9           shufps   xmm10, xmm1, 0xc9
0000000142cccf21  440f59d5             mulps    xmm10, xmm5
0000000142cccf25  410f59cc             mulps    xmm1, xmm12
0000000142cccf29  440f5cd1             subps    xmm10, xmm1
0000000142cccf2d  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cccf32  450f58d2             addps    xmm10, xmm10
0000000142cccf36  440f58d3             addps    xmm10, xmm3
0000000142cccf3a  450f5810             addps    xmm10, xmmword ptr [r8]
0000000142cccf3e  410f28ca             movaps   xmm1, xmm10
0000000142cccf42  410f59ce             mulps    xmm1, xmm14
0000000142cccf46  0f28d9               movaps   xmm3, xmm1
0000000142cccf49  0f28c1               movaps   xmm0, xmm1
0000000142cccf4c  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142cccf50  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cccf54  0f58d8               addps    xmm3, xmm0
0000000142cccf57  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cccf5b  0f58d9               addps    xmm3, xmm1
0000000142cccf5e  f30f5c9c24e0000000   subss    xmm3, dword ptr [rsp + 0xe0]
0000000142cccf67  410f2fd8             comiss   xmm3, xmm8
0000000142cccf6b  7350                 jae      0x142cccfbd
0000000142cccf6d  410f28c1             movaps   xmm0, xmm9
0000000142cccf71  410f28d0             movaps   xmm2, xmm8
0000000142cccf75  f30f5cd3             subss    xmm2, xmm3
0000000142cccf79  0f28fe               movaps   xmm7, xmm6
0000000142cccf7c  f3410f5dd1           minss    xmm2, xmm9
0000000142cccf81  f30f5cc2             subss    xmm0, xmm2
0000000142cccf85  f30f5cfa             subss    xmm7, xmm2
0000000142cccf89  0f28c8               movaps   xmm1, xmm0
0000000142cccf8c  f30f590d8c7b2b00     mulss    xmm1, dword ptr [rip + 0x2b7b8c]
0000000142cccf94  f30f59c8             mulss    xmm1, xmm0
0000000142cccf98  f30f5ecf             divss    xmm1, xmm7
0000000142cccf9c  f30f59fa             mulss    xmm7, xmm2
0000000142cccfa0  f30f591578104500     mulss    xmm2, dword ptr [rip + 0x451078]
0000000142cccfa8  0f28c1               movaps   xmm0, xmm1
0000000142cccfab  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cccfaf  410f59c6             mulps    xmm0, xmm14
0000000142cccfb3  f30f59fa             mulss    xmm7, xmm2
0000000142cccfb7  440f5cd0             subps    xmm10, xmm0
0000000142cccfbb  eb07                 jmp      0x142cccfc4
0000000142cccfbd  450f28d7             movaps   xmm10, xmm15
0000000142cccfc1  0f57ff               xorps    xmm7, xmm7
0000000142cccfc4  440f107110           movups   xmm14, xmmword ptr [rcx + 0x10]
0000000142cccfc9  410f28c6             movaps   xmm0, xmm14
0000000142cccfcd  410f28de             movaps   xmm3, xmm14
0000000142cccfd1  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142cccfd5  410f28ce             movaps   xmm1, xmm14
0000000142cccfd9  410fc6ceaa           shufps   xmm1, xmm14, 0xaa
0000000142cccfde  410f28d6             movaps   xmm2, xmm14
0000000142cccfe2  410fc6c655           shufps   xmm0, xmm14, 0x55
0000000142cccfe7  f30f10d8             movss    xmm3, xmm0
0000000142cccfeb  410fc6d6ff           shufps   xmm2, xmm14, 0xff
0000000142cccff0  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142cccff4  410f28c4             movaps   xmm0, xmm12
0000000142cccff8  f30f10d9             movss    xmm3, xmm1
0000000142cccffc  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142ccd000  f30f10da             movss    xmm3, xmm2
0000000142ccd004  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142ccd008  0f59c3               mulps    xmm0, xmm3
0000000142ccd00b  0f28cb               movaps   xmm1, xmm3
0000000142ccd00e  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ccd012  0f59cd               mulps    xmm1, xmm5
0000000142ccd015  0f5cc8               subps    xmm1, xmm0
0000000142ccd018  410f28c5             movaps   xmm0, xmm13
0000000142ccd01c  0f59c3               mulps    xmm0, xmm3
0000000142ccd01f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccd023  0f58c8               addps    xmm1, xmm0
0000000142ccd026  410f28c4             movaps   xmm0, xmm12
0000000142ccd02a  0f59c1               mulps    xmm0, xmm1
0000000142ccd02d  0f28e9               movaps   xmm5, xmm1
0000000142ccd030  0fc6e9c9             shufps   xmm5, xmm1, 0xc9
0000000142ccd034  410f596810           mulps    xmm5, xmmword ptr [r8 + 0x10]
0000000142ccd039  410f1009             movups   xmm1, xmmword ptr [r9]
0000000142ccd03d  0f5ce8               subps    xmm5, xmm0
0000000142ccd040  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ccd044  0f58ed               addps    xmm5, xmm5
0000000142ccd047  0f58eb               addps    xmm5, xmm3
0000000142ccd04a  410f5828             addps    xmm5, xmmword ptr [r8]
0000000142ccd04e  0f59cd               mulps    xmm1, xmm5
0000000142ccd051  0f28d9               movaps   xmm3, xmm1
0000000142ccd054  0f28c1               movaps   xmm0, xmm1
0000000142ccd057  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142ccd05b  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ccd05f  0f58d8               addps    xmm3, xmm0
0000000142ccd062  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccd066  0f58d9               addps    xmm3, xmm1
0000000142ccd069  f30f5c9c24e0000000   subss    xmm3, dword ptr [rsp + 0xe0]
0000000142ccd072  410f2fd8             comiss   xmm3, xmm8
0000000142ccd076  7348                 jae      0x142ccd0c0
0000000142ccd078  410f28d0             movaps   xmm2, xmm8
0000000142ccd07c  f30f5cd3             subss    xmm2, xmm3
0000000142ccd080  f3410f5dd1           minss    xmm2, xmm9
0000000142ccd085  f30f5cf2             subss    xmm6, xmm2
0000000142ccd089  f3440f5cca           subss    xmm9, xmm2
0000000142ccd08e  410f28c9             movaps   xmm1, xmm9
0000000142ccd092  f30f590d867a2b00     mulss    xmm1, dword ptr [rip + 0x2b7a86]
0000000142ccd09a  f3410f59c9           mulss    xmm1, xmm9
0000000142ccd09f  f30f5ece             divss    xmm1, xmm6
0000000142ccd0a3  f30f59f2             mulss    xmm6, xmm2
0000000142ccd0a7  f30f5915710f4500     mulss    xmm2, dword ptr [rip + 0x450f71]
0000000142ccd0af  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ccd0b3  410f5909             mulps    xmm1, xmmword ptr [r9]
0000000142ccd0b7  f30f59f2             mulss    xmm6, xmm2
0000000142ccd0bb  0f5ce9               subps    xmm5, xmm1
0000000142ccd0be  eb07                 jmp      0x142ccd0c7
0000000142ccd0c0  410f28ef             movaps   xmm5, xmm15
0000000142ccd0c4  0f57f6               xorps    xmm6, xmm6
0000000142ccd0c7  0f28d6               movaps   xmm2, xmm6
0000000142ccd0ca  f30f58d7             addss    xmm2, xmm7
0000000142ccd0ce  410f2fd3             comiss   xmm2, xmm11
0000000142ccd0d2  0f86ab000000         jbe      0x142ccd183
0000000142ccd0d8  0f28c7               movaps   xmm0, xmm7
0000000142ccd0db  0f28ce               movaps   xmm1, xmm6
0000000142ccd0de  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ccd0e2  f30f58fe             addss    xmm7, xmm6
0000000142ccd0e6  410f59c2             mulps    xmm0, xmm10
0000000142ccd0ea  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ccd0ee  0f59cd               mulps    xmm1, xmm5
0000000142ccd0f1  f30f593dff3e2b00     mulss    xmm7, dword ptr [rip + 0x2b3eff]
0000000142ccd0f9  0f58c8               addps    xmm1, xmm0
0000000142ccd0fc  0f28c2               movaps   xmm0, xmm2
0000000142ccd0ff  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ccd103  0f5ec8               divps    xmm1, xmm0
0000000142ccd106  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142ccd109  f30f105120           movss    xmm2, dword ptr [rcx + 0x20]
0000000142ccd10e  0f106910             movups   xmm5, xmmword ptr [rcx + 0x10]
0000000142ccd112  0f28e2               movaps   xmm4, xmm2
0000000142ccd115  0f5c29               subps    xmm5, xmmword ptr [rcx]
0000000142ccd118  f30f59e2             mulss    xmm4, xmm2
0000000142ccd11c  0f59ed               mulps    xmm5, xmm5
0000000142ccd11f  0f28cd               movaps   xmm1, xmm5
0000000142ccd122  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142ccd126  f30f58e9             addss    xmm5, xmm1
0000000142ccd12a  0f28c1               movaps   xmm0, xmm1
0000000142ccd12d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccd131  0f28ca               movaps   xmm1, xmm2
0000000142ccd134  f30f58e8             addss    xmm5, xmm0
0000000142ccd138  0f28c2               movaps   xmm0, xmm2
0000000142ccd13b  f30f59053d035c00     mulss    xmm0, dword ptr [rip + 0x5c033d]
0000000142ccd143  f30f5915e9792b00     mulss    xmm2, dword ptr [rip + 0x2b79e9]
0000000142ccd14b  f30f59e0             mulss    xmm4, xmm0
0000000142ccd14f  410f28c0             movaps   xmm0, xmm8
0000000142ccd153  f3410f59c0           mulss    xmm0, xmm8
0000000142ccd158  f3440f59051f035c00   mulss    xmm8, dword ptr [rip + 0x5c031f]
0000000142ccd161  f30f51ed             sqrtss   xmm5, xmm5
0000000142ccd165  f3410f59c0           mulss    xmm0, xmm8
0000000142ccd16a  f30f59cd             mulss    xmm1, xmm5
0000000142ccd16e  f30f5ef8             divss    xmm7, xmm0
0000000142ccd172  f30f59ca             mulss    xmm1, xmm2
0000000142ccd176  f30f58e1             addss    xmm4, xmm1
0000000142ccd17a  f30f59e7             mulss    xmm4, xmm7
0000000142ccd17e  0f28c4               movaps   xmm0, xmm4
0000000142ccd181  eb55                 jmp      0x142ccd1d8
0000000142ccd183  410f28c4             movaps   xmm0, xmm12
0000000142ccd187  410f58e6             addps    xmm4, xmm14
0000000142ccd18b  0f5925defb9100       mulps    xmm4, xmmword ptr [rip + 0x91fbde]
0000000142ccd192  0f59c4               mulps    xmm0, xmm4
0000000142ccd195  0f28d4               movaps   xmm2, xmm4
0000000142ccd198  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ccd19c  410f595010           mulps    xmm2, xmmword ptr [r8 + 0x10]
0000000142ccd1a1  440f59ec             mulps    xmm13, xmm4
0000000142ccd1a5  0f5cd0               subps    xmm2, xmm0
0000000142ccd1a8  0f57c0               xorps    xmm0, xmm0
0000000142ccd1ab  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142ccd1af  410f58d5             addps    xmm2, xmm13
0000000142ccd1b3  0f28ca               movaps   xmm1, xmm2
0000000142ccd1b6  440f59e2             mulps    xmm12, xmm2
0000000142ccd1ba  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ccd1be  410f594810           mulps    xmm1, xmmword ptr [r8 + 0x10]
0000000142ccd1c3  410f5ccc             subps    xmm1, xmm12
0000000142ccd1c7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccd1cb  0f58c9               addps    xmm1, xmm1
0000000142ccd1ce  0f58cc               addps    xmm1, xmm4
0000000142ccd1d1  410f5808             addps    xmm1, xmmword ptr [r8]
0000000142ccd1d5  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142ccd1d8  440f286c2430         movaps   xmm13, xmmword ptr [rsp + 0x30]
0000000142ccd1de  4c8d9c24b8000000     lea      r11, [rsp + 0xb8]
0000000142ccd1e6  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142ccd1eb  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142ccd1f0  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142ccd1f5  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142ccd1fa  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142ccd1ff  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142ccd204  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142ccd209  440f28742420         movaps   xmm14, xmmword ptr [rsp + 0x20]
0000000142ccd20f  440f287c2410         movaps   xmm15, xmmword ptr [rsp + 0x10]
0000000142ccd215  498be3               mov      rsp, r11
0000000142ccd218  c3                   ret      
