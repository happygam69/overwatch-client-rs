; 0x142cdfe40..0x142ce0052 linear .pdata disassembly
0000000142cdfe40  4883ec48             sub      rsp, 0x48
0000000142cdfe44  f30f1091b4020000     movss    xmm2, dword ptr [rcx + 0x2b4]
0000000142cdfe4c  0f57c0               xorps    xmm0, xmm0
0000000142cdfe4f  0f2ed0               ucomiss  xmm2, xmm0
0000000142cdfe52  4c8bc1               mov      r8, rcx
0000000142cdfe55  0f84f2010000         je       0x142ce004d
0000000142cdfe5b  f30f104a30           movss    xmm1, dword ptr [rdx + 0x30]
0000000142cdfe60  f30f114c2450         movss    dword ptr [rsp + 0x50], xmm1
0000000142cdfe66  8b442450             mov      eax, dword ptr [rsp + 0x50]
0000000142cdfe6a  250000807f           and      eax, 0x7f800000
0000000142cdfe6f  3d0000807f           cmp      eax, 0x7f800000
0000000142cdfe74  0f84d3010000         je       0x142ce004d
0000000142cdfe7a  f30f11542450         movss    dword ptr [rsp + 0x50], xmm2
0000000142cdfe80  8b442450             mov      eax, dword ptr [rsp + 0x50]
0000000142cdfe84  250000807f           and      eax, 0x7f800000
0000000142cdfe89  3d0000807f           cmp      eax, 0x7f800000
0000000142cdfe8e  0f84b9010000         je       0x142ce004d
0000000142cdfe94  4883790800           cmp      qword ptr [rcx + 8], 0
0000000142cdfe99  0f102a               movups   xmm5, xmmword ptr [rdx]
0000000142cdfe9c  0f28055d4b2a00       movaps   xmm0, xmmword ptr [rip + 0x2a4b5d]
0000000142cdfea3  448b5248             mov      r10d, dword ptr [rdx + 0x48]
0000000142cdfea7  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cdfeab  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142cdfeb0  f30f10e8             movss    xmm5, xmm0
0000000142cdfeb4  440f29442410         movaps   xmmword ptr [rsp + 0x10], xmm8
0000000142cdfeba  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cdfebe  440f290c24           movaps   xmmword ptr [rsp], xmm9
0000000142cdfec3  7508                 jne      0x142cdfecd
0000000142cdfec5  f30f5e89e0000000     divss    xmm1, dword ptr [rcx + 0xe0]
0000000142cdfecd  0f106210             movups   xmm4, xmmword ptr [rdx + 0x10]
0000000142cdfed1  0f5ca1e0010000       subps    xmm4, xmmword ptr [rcx + 0x1e0]
0000000142cdfed8  f3440f104a34         movss    xmm9, dword ptr [rdx + 0x34]
0000000142cdfede  480fbf91ea000000     movsx    rdx, word ptr [rcx + 0xea]
0000000142cdfee6  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142cdfeed  f30f59d1             mulss    xmm2, xmm1
0000000142cdfef1  450fc6c900           shufps   xmm9, xmm9, 0
0000000142cdfef6  0f28c4               movaps   xmm0, xmm4
0000000142cdfef9  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cdfefd  0f28cc               movaps   xmm1, xmm4
0000000142cdff00  440f28c2             movaps   xmm8, xmm2
0000000142cdff04  0f1091f0010000       movups   xmm2, xmmword ptr [rcx + 0x1f0]
0000000142cdff0b  0f59c2               mulps    xmm0, xmm2
0000000142cdff0e  0f28da               movaps   xmm3, xmm2
0000000142cdff11  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cdff15  0f28fa               movaps   xmm7, xmm2
0000000142cdff18  0fc6faff             shufps   xmm7, xmm2, 0xff
0000000142cdff1c  0f59fc               mulps    xmm7, xmm4
0000000142cdff1f  0f59cb               mulps    xmm1, xmm3
0000000142cdff22  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cdff27  0f5cc8               subps    xmm1, xmm0
0000000142cdff2a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdff2e  0f58f9               addps    xmm7, xmm1
0000000142cdff31  0f108900020000       movups   xmm1, xmmword ptr [rcx + 0x200]
0000000142cdff38  440f5ec9             divps    xmm9, xmm1
0000000142cdff3c  0f28c7               movaps   xmm0, xmm7
0000000142cdff3f  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
0000000142cdff43  0f59fb               mulps    xmm7, xmm3
0000000142cdff46  0f59c2               mulps    xmm0, xmm2
0000000142cdff49  450f59c9             mulps    xmm9, xmm9
0000000142cdff4d  0f5cf8               subps    xmm7, xmm0
0000000142cdff50  660f6f0598632c00     movdqa   xmm0, xmmword ptr [rip + 0x2c6398]
0000000142cdff58  0f5ec1               divps    xmm0, xmm1
0000000142cdff5b  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cdff5f  0f58ff               addps    xmm7, xmm7
0000000142cdff62  0f58fc               addps    xmm7, xmm4
0000000142cdff65  0f59f8               mulps    xmm7, xmm0
0000000142cdff68  3bd0                 cmp      edx, eax
0000000142cdff6a  0f8dcd000000         jge      0x142ce003d
0000000142cdff70  f30f10256cab2900     movss    xmm4, dword ptr [rip + 0x29ab6c]
0000000142cdff78  4c8d0c9500000000     lea      r9, [rdx*4]
0000000142cdff80  488bca               mov      rcx, rdx
0000000142cdff83  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142cdff88  0f283511d19000       movaps   xmm6, xmmword ptr [rip + 0x90d111]
0000000142cdff8f  48c1e104             shl      rcx, 4
0000000142cdff93  0f1f4000             nop      dword ptr [rax]
0000000142cdff97  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cdffa0  498b8010010000       mov      rax, qword ptr [r8 + 0x110]
0000000142cdffa7  0f101401             movups   xmm2, xmmword ptr [rcx + rax]
0000000142cdffab  0f5cd7               subps    xmm2, xmm7
0000000142cdffae  0f28da               movaps   xmm3, xmm2
0000000142cdffb1  0f59da               mulps    xmm3, xmm2
0000000142cdffb4  0f28cb               movaps   xmm1, xmm3
0000000142cdffb7  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cdffbb  f30f58d9             addss    xmm3, xmm1
0000000142cdffbf  0f28c1               movaps   xmm0, xmm1
0000000142cdffc2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdffc6  f30f58d8             addss    xmm3, xmm0
0000000142cdffca  410f28c1             movaps   xmm0, xmm9
0000000142cdffce  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cdffd2  0fc2c301             cmpltps  xmm0, xmm3
0000000142cdffd6  0f50c0               movmskps eax, xmm0
0000000142cdffd9  83f80f               cmp      eax, 0xf
0000000142cdffdc  7440                 je       0x142ce001e
0000000142cdffde  4183fa02             cmp      r10d, 2
0000000142cdffe2  750b                 jne      0x142cdffef
0000000142cdffe4  0f58de               addps    xmm3, xmm6
0000000142cdffe7  0f52c3               rsqrtps  xmm0, xmm3
0000000142cdffea  0f59d0               mulps    xmm2, xmm0
0000000142cdffed  eb03                 jmp      0x142cdfff2
0000000142cdffef  0f28d5               movaps   xmm2, xmm5
0000000142cdfff2  498b4008             mov      rax, qword ptr [r8 + 8]
0000000142cdfff6  4885c0               test     rax, rax
0000000142cdfff9  7410                 je       0x142ce000b
0000000142cdfffb  0f28cc               movaps   xmm1, xmm4
0000000142cdfffe  f3410f5e0c01         divss    xmm1, dword ptr [r9 + rax]
0000000142ce0004  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ce0008  0f59d1               mulps    xmm2, xmm1
0000000142ce000b  498b8028010000       mov      rax, qword ptr [r8 + 0x128]
0000000142ce0012  410f59d0             mulps    xmm2, xmm8
0000000142ce0016  0f581408             addps    xmm2, xmmword ptr [rax + rcx]
0000000142ce001a  0f111408             movups   xmmword ptr [rax + rcx], xmm2
0000000142ce001e  410fbf80e4000000     movsx    eax, word ptr [r8 + 0xe4]
0000000142ce0026  ffc2                 inc      edx
0000000142ce0028  4983c104             add      r9, 4
0000000142ce002c  4883c110             add      rcx, 0x10
0000000142ce0030  3bd0                 cmp      edx, eax
0000000142ce0032  0f8c68ffffff         jl       0x142cdffa0
0000000142ce0038  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142ce003d  440f28442410         movaps   xmm8, xmmword ptr [rsp + 0x10]
0000000142ce0043  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000142ce0048  440f280c24           movaps   xmm9, xmmword ptr [rsp]
0000000142ce004d  4883c448             add      rsp, 0x48
0000000142ce0051  c3                   ret      
