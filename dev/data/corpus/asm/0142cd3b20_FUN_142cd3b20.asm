; 0x142cd3b20..0x142cd3c70 linear .pdata disassembly
0000000142cd3b20  4c8bdc               mov      r11, rsp
0000000142cd3b23  4881eca8000000       sub      rsp, 0xa8
0000000142cd3b2a  48634130             movsxd   rax, dword ptr [rcx + 0x30]
0000000142cd3b2e  410f2973e8           movaps   xmmword ptr [r11 - 0x18], xmm6
0000000142cd3b33  0f2835d6939100       movaps   xmm6, xmmword ptr [rip + 0x9193d6]
0000000142cd3b3a  410f297bd8           movaps   xmmword ptr [r11 - 0x28], xmm7
0000000142cd3b3f  660f6f3d59dc2a00     movdqa   xmm7, xmmword ptr [rip + 0x2adc59]
0000000142cd3b47  0f57fe               xorps    xmm7, xmm6
0000000142cd3b4a  4885c0               test     rax, rax
0000000142cd3b4d  0f8eed000000         jle      0x142cd3c40
0000000142cd3b53  450f2943c8           movaps   xmmword ptr [r11 - 0x38], xmm8
0000000142cd3b58  450f104020           movups   xmm8, xmmword ptr [r8 + 0x20]
0000000142cd3b5d  450f294bb8           movaps   xmmword ptr [r11 - 0x48], xmm9
0000000142cd3b62  450f104810           movups   xmm9, xmmword ptr [r8 + 0x10]
0000000142cd3b67  450f2953a8           movaps   xmmword ptr [r11 - 0x58], xmm10
0000000142cd3b6c  450f105030           movups   xmm10, xmmword ptr [r8 + 0x30]
0000000142cd3b71  450f295b98           movaps   xmmword ptr [r11 - 0x68], xmm11
0000000142cd3b76  450f1018             movups   xmm11, xmmword ptr [r8]
0000000142cd3b7a  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
0000000142cd3b7e  450f296388           movaps   xmmword ptr [r11 - 0x78], xmm12
0000000142cd3b83  450f106120           movups   xmm12, xmmword ptr [r9 + 0x20]
0000000142cd3b88  440f296c2420         movaps   xmmword ptr [rsp + 0x20], xmm13
0000000142cd3b8e  450f106910           movups   xmm13, xmmword ptr [r9 + 0x10]
0000000142cd3b93  440f29742410         movaps   xmmword ptr [rsp + 0x10], xmm14
0000000142cd3b99  450f107130           movups   xmm14, xmmword ptr [r9 + 0x30]
0000000142cd3b9e  440f293c24           movaps   xmmword ptr [rsp], xmm15
0000000142cd3ba3  450f1039             movups   xmm15, xmmword ptr [r9]
0000000142cd3ba7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd3bb0  410f1028             movups   xmm5, xmmword ptr [r8]
0000000142cd3bb4  4983c010             add      r8, 0x10
0000000142cd3bb8  0f28e5               movaps   xmm4, xmm5
0000000142cd3bbb  0f28d5               movaps   xmm2, xmm5
0000000142cd3bbe  0fc6e5aa             shufps   xmm4, xmm5, 0xaa
0000000142cd3bc2  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142cd3bc6  0f28cc               movaps   xmm1, xmm4
0000000142cd3bc9  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cd3bcd  0f28c2               movaps   xmm0, xmm2
0000000142cd3bd0  410f59c1             mulps    xmm0, xmm9
0000000142cd3bd4  0f28dd               movaps   xmm3, xmm5
0000000142cd3bd7  410f59db             mulps    xmm3, xmm11
0000000142cd3bdb  410f59ef             mulps    xmm5, xmm15
0000000142cd3bdf  410f59c8             mulps    xmm1, xmm8
0000000142cd3be3  410f59d5             mulps    xmm2, xmm13
0000000142cd3be7  410f58da             addps    xmm3, xmm10
0000000142cd3beb  410f59e4             mulps    xmm4, xmm12
0000000142cd3bef  410f58ee             addps    xmm5, xmm14
0000000142cd3bf3  0f58d8               addps    xmm3, xmm0
0000000142cd3bf6  0f58ea               addps    xmm5, xmm2
0000000142cd3bf9  0f58d9               addps    xmm3, xmm1
0000000142cd3bfc  0f58ec               addps    xmm5, xmm4
0000000142cd3bff  0f5df3               minps    xmm6, xmm3
0000000142cd3c02  0f5ffb               maxps    xmm7, xmm3
0000000142cd3c05  0f5df5               minps    xmm6, xmm5
0000000142cd3c08  0f5ffd               maxps    xmm7, xmm5
0000000142cd3c0b  4883e801             sub      rax, 1
0000000142cd3c0f  759f                 jne      0x142cd3bb0
0000000142cd3c11  440f283c24           movaps   xmm15, xmmword ptr [rsp]
0000000142cd3c16  440f28742410         movaps   xmm14, xmmword ptr [rsp + 0x10]
0000000142cd3c1c  440f286c2420         movaps   xmm13, xmmword ptr [rsp + 0x20]
0000000142cd3c22  440f28642430         movaps   xmm12, xmmword ptr [rsp + 0x30]
0000000142cd3c28  440f285c2440         movaps   xmm11, xmmword ptr [rsp + 0x40]
0000000142cd3c2e  440f28542450         movaps   xmm10, xmmword ptr [rsp + 0x50]
0000000142cd3c34  440f284c2460         movaps   xmm9, xmmword ptr [rsp + 0x60]
0000000142cd3c3a  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142cd3c40  660f6f0578a44400     movdqa   xmm0, xmmword ptr [rip + 0x44a478]
0000000142cd3c48  488bc2               mov      rax, rdx
0000000142cd3c4b  0f5cf0               subps    xmm6, xmm0
0000000142cd3c4e  0f58c7               addps    xmm0, xmm7
0000000142cd3c51  0f28bc2480000000     movaps   xmm7, xmmword ptr [rsp + 0x80]
0000000142cd3c59  0f1132               movups   xmmword ptr [rdx], xmm6
0000000142cd3c5c  0f28b42490000000     movaps   xmm6, xmmword ptr [rsp + 0x90]
0000000142cd3c64  0f114210             movups   xmmword ptr [rdx + 0x10], xmm0
0000000142cd3c68  4881c4a8000000       add      rsp, 0xa8
0000000142cd3c6f  c3                   ret      
