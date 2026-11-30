; 0x142ce1f20..0x142ce216e linear .pdata disassembly
0000000142ce1f20  4883ec58             sub      rsp, 0x58
0000000142ce1f24  f30f100554f82900     movss    xmm0, dword ptr [rip + 0x29f854]
0000000142ce1f2c  0f28e2               movaps   xmm4, xmm2
0000000142ce1f2f  0f2fc8               comiss   xmm1, xmm0
0000000142ce1f32  4c8bc1               mov      r8, rcx
0000000142ce1f35  7309                 jae      0x142ce1f40
0000000142ce1f37  0f2fe0               comiss   xmm4, xmm0
0000000142ce1f3a  0f8229020000         jb       0x142ce2169
0000000142ce1f40  f30f108140030000     movss    xmm0, dword ptr [rcx + 0x340]
0000000142ce1f48  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142ce1f4d  0f57f6               xorps    xmm6, xmm6
0000000142ce1f50  0f2ec6               ucomiss  xmm0, xmm6
0000000142ce1f53  0f840b020000         je       0x142ce2164
0000000142ce1f59  6683b9fa00000000     cmp      word ptr [rcx + 0xfa], 0
0000000142ce1f61  f30f58db             addss    xmm3, xmm3
0000000142ce1f65  f30f109144030000     movss    xmm2, dword ptr [rcx + 0x344]
0000000142ce1f6d  f30f591563632a00     mulss    xmm2, dword ptr [rip + 0x2a6363]
0000000142ce1f75  480fbf91ea000000     movsx    rdx, word ptr [rcx + 0xea]
0000000142ce1f7d  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ce1f84  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142ce1f89  0f28f8               movaps   xmm7, xmm0
0000000142ce1f8c  440f29442420         movaps   xmmword ptr [rsp + 0x20], xmm8
0000000142ce1f92  440f28c2             movaps   xmm8, xmm2
0000000142ce1f96  440f294c2410         movaps   xmmword ptr [rsp + 0x10], xmm9
0000000142ce1f9c  f30f5dd4             minss    xmm2, xmm4
0000000142ce1fa0  f3440f5dc1           minss    xmm8, xmm1
0000000142ce1fa5  440f291424           movaps   xmmword ptr [rsp], xmm10
0000000142ce1faa  440f28d3             movaps   xmm10, xmm3
0000000142ce1fae  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ce1fb2  450fc6d200           shufps   xmm10, xmm10, 0
0000000142ce1fb7  f30f5915596c2a00     mulss    xmm2, dword ptr [rip + 0x2a6c59]
0000000142ce1fbf  f3440f5905506c2a00   mulss    xmm8, dword ptr [rip + 0x2a6c50]
0000000142ce1fc8  440f28ca             movaps   xmm9, xmm2
0000000142ce1fcc  450fc6c900           shufps   xmm9, xmm9, 0
0000000142ce1fd1  450fc6c000           shufps   xmm8, xmm8, 0
0000000142ce1fd6  0f8eba000000         jle      0x142ce2096
0000000142ce1fdc  3bd0                 cmp      edx, eax
0000000142ce1fde  0f8d6a010000         jge      0x142ce214e
0000000142ce1fe4  4c8bd2               mov      r10, rdx
0000000142ce1fe7  4c8d0c9500000000     lea      r9, [rdx*4]
0000000142ce1fef  49c1e204             shl      r10, 4
0000000142ce1ff3  498b4010             mov      rax, qword ptr [r8 + 0x10]
0000000142ce1ff7  410f2e3401           ucomiss  xmm6, dword ptr [r9 + rax]
0000000142ce1ffc  7479                 je       0x142ce2077
0000000142ce1ffe  498b8028010000       mov      rax, qword ptr [r8 + 0x128]
0000000142ce2005  498b8810010000       mov      rcx, qword ptr [r8 + 0x110]
0000000142ce200c  410f102402           movups   xmm4, xmmword ptr [r10 + rax]
0000000142ce2011  498b4018             mov      rax, qword ptr [r8 + 0x18]
0000000142ce2015  420f101411           movups   xmm2, xmmword ptr [rcx + r10]
0000000142ce201a  f3420f100408         movss    xmm0, dword ptr [rax + r9]
0000000142ce2020  498b8048010000       mov      rax, qword ptr [r8 + 0x148]
0000000142ce2027  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce202b  410f59c1             mulps    xmm0, xmm9
0000000142ce202f  420f5c1410           subps    xmm2, xmmword ptr [rax + r10]
0000000142ce2034  410f58c0             addps    xmm0, xmm8
0000000142ce2038  0f28d8               movaps   xmm3, xmm0
0000000142ce203b  0f59d8               mulps    xmm3, xmm0
0000000142ce203e  410f59c2             mulps    xmm0, xmm10
0000000142ce2042  0f59df               mulps    xmm3, xmm7
0000000142ce2045  0f58c3               addps    xmm0, xmm3
0000000142ce2048  0f59c7               mulps    xmm0, xmm7
0000000142ce204b  0f5805ce8c3800       addps    xmm0, xmmword ptr [rip + 0x388cce]
0000000142ce2052  0f53c8               rcpps    xmm1, xmm0
0000000142ce2055  0f28c1               movaps   xmm0, xmm1
0000000142ce2058  0f59c3               mulps    xmm0, xmm3
0000000142ce205b  0f28dc               movaps   xmm3, xmm4
0000000142ce205e  0f59d9               mulps    xmm3, xmm1
0000000142ce2061  0f59d0               mulps    xmm2, xmm0
0000000142ce2064  0f5cda               subps    xmm3, xmm2
0000000142ce2067  0f5cdc               subps    xmm3, xmm4
0000000142ce206a  0f59df               mulps    xmm3, xmm7
0000000142ce206d  420f581c11           addps    xmm3, xmmword ptr [rcx + r10]
0000000142ce2072  420f111c11           movups   xmmword ptr [rcx + r10], xmm3
0000000142ce2077  410fbf80e4000000     movsx    eax, word ptr [r8 + 0xe4]
0000000142ce207f  ffc2                 inc      edx
0000000142ce2081  4983c104             add      r9, 4
0000000142ce2085  4983c210             add      r10, 0x10
0000000142ce2089  3bd0                 cmp      edx, eax
0000000142ce208b  0f8c62ffffff         jl       0x142ce1ff3
0000000142ce2091  e9b8000000           jmp      0x142ce214e
0000000142ce2096  3bd0                 cmp      edx, eax
0000000142ce2098  0f8db0000000         jge      0x142ce214e
0000000142ce209e  4c8bd2               mov      r10, rdx
0000000142ce20a1  4c8d0c9500000000     lea      r9, [rdx*4]
0000000142ce20a9  49c1e204             shl      r10, 4
0000000142ce20ad  0f1f00               nop      dword ptr [rax]
0000000142ce20b0  498b4010             mov      rax, qword ptr [r8 + 0x10]
0000000142ce20b4  410f2e3401           ucomiss  xmm6, dword ptr [r9 + rax]
0000000142ce20b9  7479                 je       0x142ce2134
0000000142ce20bb  498b8028010000       mov      rax, qword ptr [r8 + 0x128]
0000000142ce20c2  498b8810010000       mov      rcx, qword ptr [r8 + 0x110]
0000000142ce20c9  410f102402           movups   xmm4, xmmword ptr [r10 + rax]
0000000142ce20ce  498b4018             mov      rax, qword ptr [r8 + 0x18]
0000000142ce20d2  420f101411           movups   xmm2, xmmword ptr [rcx + r10]
0000000142ce20d7  f3420f100408         movss    xmm0, dword ptr [rax + r9]
0000000142ce20dd  498b8048010000       mov      rax, qword ptr [r8 + 0x148]
0000000142ce20e4  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce20e8  410f59c1             mulps    xmm0, xmm9
0000000142ce20ec  420f5c1410           subps    xmm2, xmmword ptr [rax + r10]
0000000142ce20f1  410f58c0             addps    xmm0, xmm8
0000000142ce20f5  0f28d8               movaps   xmm3, xmm0
0000000142ce20f8  0f59d8               mulps    xmm3, xmm0
0000000142ce20fb  410f59c2             mulps    xmm0, xmm10
0000000142ce20ff  0f59df               mulps    xmm3, xmm7
0000000142ce2102  0f58c3               addps    xmm0, xmm3
0000000142ce2105  0f59c7               mulps    xmm0, xmm7
0000000142ce2108  0f5805118c3800       addps    xmm0, xmmword ptr [rip + 0x388c11]
0000000142ce210f  0f53c8               rcpps    xmm1, xmm0
0000000142ce2112  0f28c1               movaps   xmm0, xmm1
0000000142ce2115  0f59c3               mulps    xmm0, xmm3
0000000142ce2118  0f28dc               movaps   xmm3, xmm4
0000000142ce211b  0f59d9               mulps    xmm3, xmm1
0000000142ce211e  0f59d0               mulps    xmm2, xmm0
0000000142ce2121  0f5cda               subps    xmm3, xmm2
0000000142ce2124  0f5cdc               subps    xmm3, xmm4
0000000142ce2127  0f59df               mulps    xmm3, xmm7
0000000142ce212a  420f581c11           addps    xmm3, xmmword ptr [rcx + r10]
0000000142ce212f  420f111c11           movups   xmmword ptr [rcx + r10], xmm3
0000000142ce2134  410fbf80e4000000     movsx    eax, word ptr [r8 + 0xe4]
0000000142ce213c  ffc2                 inc      edx
0000000142ce213e  4983c104             add      r9, 4
0000000142ce2142  4983c210             add      r10, 0x10
0000000142ce2146  3bd0                 cmp      edx, eax
0000000142ce2148  0f8c62ffffff         jl       0x142ce20b0
0000000142ce214e  440f284c2410         movaps   xmm9, xmmword ptr [rsp + 0x10]
0000000142ce2154  440f28442420         movaps   xmm8, xmmword ptr [rsp + 0x20]
0000000142ce215a  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
0000000142ce215f  440f281424           movaps   xmm10, xmmword ptr [rsp]
0000000142ce2164  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000142ce2169  4883c458             add      rsp, 0x58
0000000142ce216d  c3                   ret      
