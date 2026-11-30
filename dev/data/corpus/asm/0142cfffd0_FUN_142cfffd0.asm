; 0x142cfffd0..0x142d00175 linear .pdata disassembly
0000000142cfffd0  4883ec68             sub      rsp, 0x68
0000000142cfffd4  488b5148             mov      rdx, qword ptr [rcx + 0x48]
0000000142cfffd8  4c8bd1               mov      r10, rcx
0000000142cfffdb  440f29542410         movaps   xmmword ptr [rsp + 0x10], xmm10
0000000142cfffe1  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142cfffe7  440f280d114a2800     movaps   xmm9, xmmword ptr [rip + 0x284a11]
0000000142cfffef  c781a40c000000000000 mov      dword ptr [rcx + 0xca4], 0
0000000142cffff9  450f28d1             movaps   xmm10, xmm9
0000000142cffffd  4885d2               test     rdx, rdx
0000000142d00000  0f84eb000000         je       0x142d000f1
0000000142d00006  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142d0000b  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142d00010  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142d00016  450f57c0             xorps    xmm8, xmm8
0000000142d0001a  440f291c24           movaps   xmmword ptr [rsp], xmm11
0000000142d0001f  90                   nop      
0000000142d00020  4c8b4208             mov      r8, qword ptr [rdx + 8]
0000000142d00024  498b4008             mov      rax, qword ptr [r8 + 8]
0000000142d00028  498b4820             mov      rcx, qword ptr [r8 + 0x20]
0000000142d0002c  0f107030             movups   xmm6, xmmword ptr [rax + 0x30]
0000000142d00030  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142d00034  0f28fe               movaps   xmm7, xmm6
0000000142d00037  4c8b4920             mov      r9, qword ptr [rcx + 0x20]
0000000142d0003b  0f59fe               mulps    xmm7, xmm6
0000000142d0003e  440f105830           movups   xmm11, xmmword ptr [rax + 0x30]
0000000142d00043  0f1f4000             nop      dword ptr [rax]
0000000142d00047  660f1f840000000000   nop      word ptr [rax + rax]
0000000142d00050  498b4108             mov      rax, qword ptr [r9 + 8]
0000000142d00054  410f28cb             movaps   xmm1, xmm11
0000000142d00058  4d8b4920             mov      r9, qword ptr [r9 + 0x20]
0000000142d0005c  0f5cce               subps    xmm1, xmm6
0000000142d0005f  410f28db             movaps   xmm3, xmm11
0000000142d00063  0f58de               addps    xmm3, xmm6
0000000142d00066  0f106830             movups   xmm5, xmmword ptr [rax + 0x30]
0000000142d0006a  0f28c5               movaps   xmm0, xmm5
0000000142d0006d  0f5cc6               subps    xmm0, xmm6
0000000142d00070  0f28d3               movaps   xmm2, xmm3
0000000142d00073  410f59db             mulps    xmm3, xmm11
0000000142d00077  0f58d5               addps    xmm2, xmm5
0000000142d0007a  440f28dd             movaps   xmm11, xmm5
0000000142d0007e  0f28e0               movaps   xmm4, xmm0
0000000142d00081  0fc6e0c9             shufps   xmm4, xmm0, 0xc9
0000000142d00085  0f59e1               mulps    xmm4, xmm1
0000000142d00088  0f58df               addps    xmm3, xmm7
0000000142d0008b  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142d0008f  0f59c8               mulps    xmm1, xmm0
0000000142d00092  0f5ce1               subps    xmm4, xmm1
0000000142d00095  0f28ca               movaps   xmm1, xmm2
0000000142d00098  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142d0009c  0f59d5               mulps    xmm2, xmm5
0000000142d0009f  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142d000a3  0f28c4               movaps   xmm0, xmm4
0000000142d000a6  0fc6c400             shufps   xmm0, xmm4, 0
0000000142d000aa  0f58da               addps    xmm3, xmm2
0000000142d000ad  0f59c8               mulps    xmm1, xmm0
0000000142d000b0  0f59dc               mulps    xmm3, xmm4
0000000142d000b3  440f58c9             addps    xmm9, xmm1
0000000142d000b7  440f58d3             addps    xmm10, xmm3
0000000142d000bb  4d3bc8               cmp      r9, r8
0000000142d000be  7590                 jne      0x142d00050
0000000142d000c0  f3440f584250         addss    xmm8, dword ptr [rdx + 0x50]
0000000142d000c6  f3450f1182a40c0000   movss    dword ptr [r10 + 0xca4], xmm8
0000000142d000cf  488b5220             mov      rdx, qword ptr [rdx + 0x20]
0000000142d000d3  4885d2               test     rdx, rdx
0000000142d000d6  0f8544ffffff         jne      0x142d00020
0000000142d000dc  440f281c24           movaps   xmm11, xmmword ptr [rsp]
0000000142d000e1  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000142d000e7  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142d000ec  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142d000f1  660f6f25a7ce8e00     movdqa   xmm4, xmmword ptr [rip + 0x8ecea7]
0000000142d000f9  0f28dc               movaps   xmm3, xmm4
0000000142d000fc  410f59d9             mulps    xmm3, xmm9
0000000142d00100  440f284c2420         movaps   xmm9, xmmword ptr [rsp + 0x20]
0000000142d00106  0f28d3               movaps   xmm2, xmm3
0000000142d00109  f3410f119aa80c0000   movss    dword ptr [r10 + 0xca8], xmm3
0000000142d00112  0f59d3               mulps    xmm2, xmm3
0000000142d00115  0f28ca               movaps   xmm1, xmm2
0000000142d00118  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142d0011c  f30f58d1             addss    xmm2, xmm1
0000000142d00120  0f28c1               movaps   xmm0, xmm1
0000000142d00123  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142d00127  f30f58d0             addss    xmm2, xmm0
0000000142d0012b  0f2f15e6064100       comiss   xmm2, dword ptr [rip + 0x4106e6]
0000000142d00132  7627                 jbe      0x142d0015b
0000000142d00134  0f280575d28e00       movaps   xmm0, xmmword ptr [rip + 0x8ed275]
0000000142d0013b  0f59c0               mulps    xmm0, xmm0
0000000142d0013e  410f59c2             mulps    xmm0, xmm10
0000000142d00142  0f59c4               mulps    xmm0, xmm4
0000000142d00145  0f5ec3               divps    xmm0, xmm3
0000000142d00148  410f1182800c0000     movups   xmmword ptr [r10 + 0xc80], xmm0
0000000142d00150  440f28542410         movaps   xmm10, xmmword ptr [rsp + 0x10]
0000000142d00156  4883c468             add      rsp, 0x68
0000000142d0015a  c3                   ret      
0000000142d0015b  0f28059e482800       movaps   xmm0, xmmword ptr [rip + 0x28489e]
0000000142d00162  440f28542410         movaps   xmm10, xmmword ptr [rsp + 0x10]
0000000142d00168  410f1182800c0000     movups   xmmword ptr [r10 + 0xc80], xmm0
0000000142d00170  4883c468             add      rsp, 0x68
0000000142d00174  c3                   ret      
