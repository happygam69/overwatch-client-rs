; 0x142cd5c80..0x142cd5e1a linear .pdata disassembly
0000000142cd5c80  4883ec58             sub      rsp, 0x58
0000000142cd5c84  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cd5c89  410f107010           movups   xmm6, xmmword ptr [r8 + 0x10]
0000000142cd5c8e  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142cd5c94  440f104210           movups   xmm8, xmmword ptr [rdx + 0x10]
0000000142cd5c99  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142cd5c9f  410f28d8             movaps   xmm3, xmm8
0000000142cd5ca3  410f58d8             addps    xmm3, xmm8
0000000142cd5ca7  440f29542410         movaps   xmmword ptr [rsp + 0x10], xmm10
0000000142cd5cad  440f291c24           movaps   xmmword ptr [rsp], xmm11
0000000142cd5cb2  410f28e0             movaps   xmm4, xmm8
0000000142cd5cb6  66440f6f1d31ef3c00   movdqa   xmm11, xmmword ptr [rip + 0x3cef31]
0000000142cd5cbf  410fc6e0ff           shufps   xmm4, xmm8, 0xff
0000000142cd5cc4  0f28d3               movaps   xmm2, xmm3
0000000142cd5cc7  0f28cb               movaps   xmm1, xmm3
0000000142cd5cca  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cd5cce  410f59d0             mulps    xmm2, xmm8
0000000142cd5cd2  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd5cd6  0f59dc               mulps    xmm3, xmm4
0000000142cd5cd9  0f28c2               movaps   xmm0, xmm2
0000000142cd5cdc  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cd5ce0  0f540559ee3c00       andps    xmm0, xmmword ptr [rip + 0x3cee59]
0000000142cd5ce7  440f5cd8             subps    xmm11, xmm0
0000000142cd5ceb  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cd5cef  0f54154aee3c00       andps    xmm2, xmmword ptr [rip + 0x3cee4a]
0000000142cd5cf6  440f28d3             movaps   xmm10, xmm3
0000000142cd5cfa  410f28c0             movaps   xmm0, xmm8
0000000142cd5cfe  410fc6c0d0           shufps   xmm0, xmm8, 0xd0
0000000142cd5d03  0f59c8               mulps    xmm1, xmm0
0000000142cd5d06  440f5cda             subps    xmm11, xmm2
0000000142cd5d0a  410f28d0             movaps   xmm2, xmm8
0000000142cd5d0e  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142cd5d13  440f58d1             addps    xmm10, xmm1
0000000142cd5d17  0f5ccb               subps    xmm1, xmm3
0000000142cd5d1a  0f28de               movaps   xmm3, xmm6
0000000142cd5d1d  410f5818             addps    xmm3, xmmword ptr [r8]
0000000142cd5d21  410f5c30             subps    xmm6, xmmword ptr [r8]
0000000142cd5d25  410f28eb             movaps   xmm5, xmm11
0000000142cd5d29  450f28cb             movaps   xmm9, xmm11
0000000142cd5d2d  410f28c2             movaps   xmm0, xmm10
0000000142cd5d31  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cd5d35  0f591d84729100       mulps    xmm3, xmmword ptr [rip + 0x917284]
0000000142cd5d3c  0f59357d729100       mulps    xmm6, xmmword ptr [rip + 0x91727d]
0000000142cd5d43  440fc6d1a0           shufps   xmm10, xmm1, 0xa0
0000000142cd5d48  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cd5d4c  0f28cb               movaps   xmm1, xmm3
0000000142cd5d4f  440fc6c8ed           shufps   xmm9, xmm0, 0xed
0000000142cd5d54  0fc6e84c             shufps   xmm5, xmm0, 0x4c
0000000142cd5d58  0f28c2               movaps   xmm0, xmm2
0000000142cd5d5b  0f59c3               mulps    xmm0, xmm3
0000000142cd5d5e  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cd5d62  410f59c8             mulps    xmm1, xmm8
0000000142cd5d66  450fc6c972           shufps   xmm9, xmm9, 0x72
0000000142cd5d6b  440f540d7d4d2a00     andps    xmm9, xmmword ptr [rip + 0x2a4d7d]
0000000142cd5d73  450fc6d288           shufps   xmm10, xmm10, 0x88
0000000142cd5d78  0f5cc8               subps    xmm1, xmm0
0000000142cd5d7b  0fc6ed78             shufps   xmm5, xmm5, 0x78
0000000142cd5d7f  0f542d6a4d2a00       andps    xmm5, xmmword ptr [rip + 0x2a4d6a]
0000000142cd5d86  0f28c3               movaps   xmm0, xmm3
0000000142cd5d89  0f59c4               mulps    xmm0, xmm4
0000000142cd5d8c  450fc6d3e4           shufps   xmm10, xmm11, 0xe4
0000000142cd5d91  440f5415574d2a00     andps    xmm10, xmmword ptr [rip + 0x2a4d57]
0000000142cd5d99  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd5d9d  0f58c8               addps    xmm1, xmm0
0000000142cd5da0  0f28c6               movaps   xmm0, xmm6
0000000142cd5da3  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cd5da7  440f59c8             mulps    xmm9, xmm0
0000000142cd5dab  0f28c6               movaps   xmm0, xmm6
0000000142cd5dae  0fc6c600             shufps   xmm0, xmm6, 0
0000000142cd5db2  0f28e1               movaps   xmm4, xmm1
0000000142cd5db5  0f59e8               mulps    xmm5, xmm0
0000000142cd5db8  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cd5dbc  410f59e0             mulps    xmm4, xmm8
0000000142cd5dc0  0f59ca               mulps    xmm1, xmm2
0000000142cd5dc3  440f58cd             addps    xmm9, xmm5
0000000142cd5dc7  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142cd5dcb  440f59d6             mulps    xmm10, xmm6
0000000142cd5dcf  0f5ce1               subps    xmm4, xmm1
0000000142cd5dd2  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd5dd6  0f58e4               addps    xmm4, xmm4
0000000142cd5dd9  0f58e3               addps    xmm4, xmm3
0000000142cd5ddc  0f5822               addps    xmm4, xmmword ptr [rdx]
0000000142cd5ddf  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000142cd5de4  450f58ca             addps    xmm9, xmm10
0000000142cd5de8  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000142cd5dee  0f28c4               movaps   xmm0, xmm4
0000000142cd5df1  440f28542410         movaps   xmm10, xmmword ptr [rsp + 0x10]
0000000142cd5df7  488bc1               mov      rax, rcx
0000000142cd5dfa  440f281c24           movaps   xmm11, xmmword ptr [rsp]
0000000142cd5dff  410f5cc1             subps    xmm0, xmm9
0000000142cd5e03  440f58cc             addps    xmm9, xmm4
0000000142cd5e07  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cd5e0a  440f114910           movups   xmmword ptr [rcx + 0x10], xmm9
0000000142cd5e0f  440f284c2420         movaps   xmm9, xmmword ptr [rsp + 0x20]
0000000142cd5e15  4883c458             add      rsp, 0x58
0000000142cd5e19  c3                   ret      
