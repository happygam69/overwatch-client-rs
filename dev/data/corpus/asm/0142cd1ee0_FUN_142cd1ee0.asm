; 0x142cd1ee0..0x142cd25a5 linear .pdata disassembly
0000000142cd1ee0  488bc4               mov      rax, rsp
0000000142cd1ee3  48897010             mov      qword ptr [rax + 0x10], rsi
0000000142cd1ee7  f30f115018           movss    dword ptr [rax + 0x18], xmm2
0000000142cd1eec  57                   push     rdi
0000000142cd1eed  4881ec60010000       sub      rsp, 0x160
0000000142cd1ef4  0f2825052b2b00       movaps   xmm4, xmmword ptr [rip + 0x2b2b05]
0000000142cd1efb  498bf1               mov      rsi, r9
0000000142cd1efe  4c8b5110             mov      r10, qword ptr [rcx + 0x10]
0000000142cd1f02  488bfa               mov      rdi, rdx
0000000142cd1f05  4c635934             movsxd   r11, dword ptr [rcx + 0x34]
0000000142cd1f09  0f28cc               movaps   xmm1, xmm4
0000000142cd1f0c  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cd1f10  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cd1f14  0f28fa               movaps   xmm7, xmm2
0000000142cd1f17  410f101a             movups   xmm3, xmmword ptr [r10]
0000000142cd1f1b  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cd1f20  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cd1f25  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cd1f2a  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cd1f2f  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cd1f34  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142cd1f3c  440f28ec             movaps   xmm13, xmm4
0000000142cd1f40  440f29b068ffffff     movaps   xmmword ptr [rax - 0x98], xmm14
0000000142cd1f48  440f28f4             movaps   xmm14, xmm4
0000000142cd1f4c  440f29b858ffffff     movaps   xmmword ptr [rax - 0xa8], xmm15
0000000142cd1f54  440f28fc             movaps   xmm15, xmm4
0000000142cd1f58  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000142cd1f5d  0f29642450           movaps   xmmword ptr [rsp + 0x50], xmm4
0000000142cd1f62  4d85db               test     r11, r11
0000000142cd1f65  0f8e46020000         jle      0x142cd21b1
0000000142cd1f6b  488b5128             mov      rdx, qword ptr [rcx + 0x28]
0000000142cd1f6f  4533c9               xor      r9d, r9d
0000000142cd1f72  48895808             mov      qword ptr [rax + 8], rbx
0000000142cd1f76  488b5920             mov      rbx, qword ptr [rcx + 0x20]
0000000142cd1f7a  44894c241c           mov      dword ptr [rsp + 0x1c], r9d
0000000142cd1f7f  44894c242c           mov      dword ptr [rsp + 0x2c], r9d
0000000142cd1f84  44894c240c           mov      dword ptr [rsp + 0xc], r9d
0000000142cd1f89  0f29642430           movaps   xmmword ptr [rsp + 0x30], xmm4
0000000142cd1f8e  6690                 nop      
0000000142cd1f90  450fb60419           movzx    r8d, byte ptr [r9 + rbx]
0000000142cd1f95  420fb64c8203         movzx    ecx, byte ptr [rdx + r8*4 + 3]
0000000142cd1f9b  420fb6448201         movzx    eax, byte ptr [rdx + r8*4 + 1]
0000000142cd1fa1  4803c0               add      rax, rax
0000000142cd1fa4  450f1024c2           movups   xmm12, xmmword ptr [r10 + rax*8]
0000000142cd1fa9  0fb6448a01           movzx    eax, byte ptr [rdx + rcx*4 + 1]
0000000142cd1fae  440f5ce3             subps    xmm12, xmm3
0000000142cd1fb2  4803c0               add      rax, rax
0000000142cd1fb5  450f101cc2           movups   xmm11, xmmword ptr [r10 + rax*8]
0000000142cd1fba  410f28d4             movaps   xmm2, xmm12
0000000142cd1fbe  0fb6448a03           movzx    eax, byte ptr [rdx + rcx*4 + 3]
0000000142cd1fc3  440f5cdb             subps    xmm11, xmm3
0000000142cd1fc7  410f59d4             mulps    xmm2, xmm12
0000000142cd1fcb  410f28c4             movaps   xmm0, xmm12
0000000142cd1fcf  410fc6c455           shufps   xmm0, xmm12, 0x55
0000000142cd1fd4  410f28cc             movaps   xmm1, xmm12
0000000142cd1fd8  f30f11442410         movss    dword ptr [rsp + 0x10], xmm0
0000000142cd1fde  410fc6ccaa           shufps   xmm1, xmm12, 0xaa
0000000142cd1fe3  0f28c2               movaps   xmm0, xmm2
0000000142cd1fe6  f30f114c2414         movss    dword ptr [rsp + 0x14], xmm1
0000000142cd1fec  410f59c4             mulps    xmm0, xmm12
0000000142cd1ff0  f3440f11642418       movss    dword ptr [rsp + 0x18], xmm12
0000000142cd1ff7  0f299424b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm2
0000000142cd1fff  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000142cd2007  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd2010  8bc8                 mov      ecx, eax
0000000142cd2012  410f28cb             movaps   xmm1, xmm11
0000000142cd2016  0fb6448201           movzx    eax, byte ptr [rdx + rax*4 + 1]
0000000142cd201b  410f5ccc             subps    xmm1, xmm12
0000000142cd201f  4803c0               add      rax, rax
0000000142cd2022  410f28e3             movaps   xmm4, xmm11
0000000142cd2026  410f58e4             addps    xmm4, xmm12
0000000142cd202a  450f1014c2           movups   xmm10, xmmword ptr [r10 + rax*8]
0000000142cd202f  440f5cd3             subps    xmm10, xmm3
0000000142cd2033  410f28db             movaps   xmm3, xmm11
0000000142cd2037  410fc6dbaa           shufps   xmm3, xmm11, 0xaa
0000000142cd203c  410f28c2             movaps   xmm0, xmm10
0000000142cd2040  450f28c2             movaps   xmm8, xmm10
0000000142cd2044  410f5cc4             subps    xmm0, xmm12
0000000142cd2048  410f28fa             movaps   xmm7, xmm10
0000000142cd204c  440f58c4             addps    xmm8, xmm4
0000000142cd2050  410f28ea             movaps   xmm5, xmm10
0000000142cd2054  410f59e3             mulps    xmm4, xmm11
0000000142cd2058  410f28f2             movaps   xmm6, xmm10
0000000142cd205c  410fc6ea55           shufps   xmm5, xmm10, 0x55
0000000142cd2061  440f28c8             movaps   xmm9, xmm0
0000000142cd2065  410fc6f2aa           shufps   xmm6, xmm10, 0xaa
0000000142cd206a  440fc6c8c9           shufps   xmm9, xmm0, 0xc9
0000000142cd206f  440f59c9             mulps    xmm9, xmm1
0000000142cd2073  0f58e2               addps    xmm4, xmm2
0000000142cd2076  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd207a  410f28d3             movaps   xmm2, xmm11
0000000142cd207e  0f59c8               mulps    xmm1, xmm0
0000000142cd2081  410f59f8             mulps    xmm7, xmm8
0000000142cd2085  410fc6d355           shufps   xmm2, xmm11, 0x55
0000000142cd208a  440f5cc9             subps    xmm9, xmm1
0000000142cd208e  410f28c8             movaps   xmm1, xmm8
0000000142cd2092  410fc6c800           shufps   xmm1, xmm8, 0
0000000142cd2097  0f58fc               addps    xmm7, xmm4
0000000142cd209a  410f59e3             mulps    xmm4, xmm11
0000000142cd209e  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cd20a3  410f28c1             movaps   xmm0, xmm9
0000000142cd20a7  0f58a424a0000000     addps    xmm4, xmmword ptr [rsp + 0xa0]
0000000142cd20af  410fc6c100           shufps   xmm0, xmm9, 0
0000000142cd20b4  0f59c8               mulps    xmm1, xmm0
0000000142cd20b7  0f28c7               movaps   xmm0, xmm7
0000000142cd20ba  410f59c1             mulps    xmm0, xmm9
0000000142cd20be  440f58e9             addps    xmm13, xmm1
0000000142cd20c2  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000142cd20c7  0f58c8               addps    xmm1, xmm0
0000000142cd20ca  410f28c2             movaps   xmm0, xmm10
0000000142cd20ce  0f59c7               mulps    xmm0, xmm7
0000000142cd20d1  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cd20d6  410f28ca             movaps   xmm1, xmm10
0000000142cd20da  0f58e0               addps    xmm4, xmm0
0000000142cd20dd  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cd20e2  f30f10c2             movss    xmm0, xmm2
0000000142cd20e6  410f58c8             addps    xmm1, xmm8
0000000142cd20ea  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd20ee  f30f10c3             movss    xmm0, xmm3
0000000142cd20f2  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd20f6  f3410f10c3           movss    xmm0, xmm11
0000000142cd20fb  410f59e1             mulps    xmm4, xmm9
0000000142cd20ff  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd2103  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cd2108  410f59ca             mulps    xmm1, xmm10
0000000142cd210c  440f58fc             addps    xmm15, xmm4
0000000142cd2110  410f28e0             movaps   xmm4, xmm8
0000000142cd2114  410f58e3             addps    xmm4, xmm11
0000000142cd2118  0f58cf               addps    xmm1, xmm7
0000000142cd211b  410f59e3             mulps    xmm4, xmm11
0000000142cd211f  0f58e7               addps    xmm4, xmm7
0000000142cd2122  0f59e0               mulps    xmm4, xmm0
0000000142cd2125  410f28c0             movaps   xmm0, xmm8
0000000142cd2129  410f58c4             addps    xmm0, xmm12
0000000142cd212d  410f59c4             mulps    xmm0, xmm12
0000000142cd2131  0f58c7               addps    xmm0, xmm7
0000000142cd2134  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142cd2139  0f58e0               addps    xmm4, xmm0
0000000142cd213c  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142cd2140  f30f10c5             movss    xmm0, xmm5
0000000142cd2144  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd2148  f30f10c6             movss    xmm0, xmm6
0000000142cd214c  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd2150  f3410f10c2           movss    xmm0, xmm10
0000000142cd2155  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd2159  0fb6448a03           movzx    eax, byte ptr [rdx + rcx*4 + 3]
0000000142cd215e  450f28da             movaps   xmm11, xmm10
0000000142cd2162  0f289424b0000000     movaps   xmm2, xmmword ptr [rsp + 0xb0]
0000000142cd216a  0f285c2440           movaps   xmm3, xmmword ptr [rsp + 0x40]
0000000142cd216f  0f59c8               mulps    xmm1, xmm0
0000000142cd2172  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142cd2176  0f58e1               addps    xmm4, xmm1
0000000142cd2179  410f59e1             mulps    xmm4, xmm9
0000000142cd217d  440f58f4             addps    xmm14, xmm4
0000000142cd2181  413bc0               cmp      eax, r8d
0000000142cd2184  0f8586feffff         jne      0x142cd2010
0000000142cd218a  49ffc1               inc      r9
0000000142cd218d  4d3bcb               cmp      r9, r11
0000000142cd2190  0f8cfafdffff         jl       0x142cd1f90
0000000142cd2196  488b9c2470010000     mov      rbx, qword ptr [rsp + 0x170]
0000000142cd219e  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000142cd21a3  0f28642450           movaps   xmm4, xmmword ptr [rsp + 0x50]
0000000142cd21a8  f30f10bc2480010000   movss    xmm7, dword ptr [rsp + 0x180]
0000000142cd21b1  660f6f15e7ad9100     movdqa   xmm2, xmmword ptr [rip + 0x91ade7]
0000000142cd21b9  440f593dbfad9100     mulps    xmm15, xmmword ptr [rip + 0x91adbf]
0000000142cd21c1  440f5935a7ad9100     mulps    xmm14, xmmword ptr [rip + 0x91ada7]
0000000142cd21c9  410f59d5             mulps    xmm2, xmm13
0000000142cd21cd  0f28c2               movaps   xmm0, xmm2
0000000142cd21d0  f30f59c7             mulss    xmm0, xmm7
0000000142cd21d4  f30f11842480010000   movss    dword ptr [rsp + 0x180], xmm0
0000000142cd21dd  0f28c4               movaps   xmm0, xmm4
0000000142cd21e0  0fc2c201             cmpltps  xmm0, xmm2
0000000142cd21e4  0f50c0               movmskps eax, xmm0
0000000142cd21e7  83f80f               cmp      eax, 0xf
0000000142cd21ea  7513                 jne      0x142cd21ff
0000000142cd21ec  66440f6f2d9bad9100   movdqa   xmm13, xmmword ptr [rip + 0x91ad9b]
0000000142cd21f5  440f59e9             mulps    xmm13, xmm1
0000000142cd21f9  440f5eea             divps    xmm13, xmm2
0000000142cd21fd  eb04                 jmp      0x142cd2203
0000000142cd21ff  440f28ec             movaps   xmm13, xmm4
0000000142cd2203  f30f102595f52a00     movss    xmm4, dword ptr [rip + 0x2af595]
0000000142cd220b  440f28d7             movaps   xmm10, xmm7
0000000142cd220f  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cd2214  410f28ee             movaps   xmm5, xmm14
0000000142cd2218  410fc6ee55           shufps   xmm5, xmm14, 0x55
0000000142cd221d  410f28de             movaps   xmm3, xmm14
0000000142cd2221  0f57ec               xorps    xmm5, xmm4
0000000142cd2224  410fc6deaa           shufps   xmm3, xmm14, 0xaa
0000000142cd2229  0f57dc               xorps    xmm3, xmm4
0000000142cd222c  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142cd2234  0f280c24             movaps   xmm1, xmmword ptr [rsp]
0000000142cd2238  440f57f4             xorps    xmm14, xmm4
0000000142cd223c  450f28e2             movaps   xmm12, xmm10
0000000142cd2240  450f28c2             movaps   xmm8, xmm10
0000000142cd2244  410f28d7             movaps   xmm2, xmm15
0000000142cd2248  410f28f7             movaps   xmm6, xmm15
0000000142cd224c  410fc6d7aa           shufps   xmm2, xmm15, 0xaa
0000000142cd2251  0f28c2               movaps   xmm0, xmm2
0000000142cd2254  410fc6f755           shufps   xmm6, xmm15, 0x55
0000000142cd2259  f30f58c6             addss    xmm0, xmm6
0000000142cd225d  f3410f58d7           addss    xmm2, xmm15
0000000142cd2262  f3410f58f7           addss    xmm6, xmm15
0000000142cd2267  f30f10c8             movss    xmm1, xmm0
0000000142cd226b  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142cd226f  f3410f10ce           movss    xmm1, xmm14
0000000142cd2274  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142cd2278  f30f10cb             movss    xmm1, xmm3
0000000142cd227c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd2280  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142cd2284  440f59c1             mulps    xmm8, xmm1
0000000142cd2288  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142cd2290  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142cd2294  f3410f10c6           movss    xmm0, xmm14
0000000142cd2299  f3440f10b42480010000 movss    xmm14, dword ptr [rsp + 0x180]
0000000142cd22a3  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd22a7  f30f10c2             movss    xmm0, xmm2
0000000142cd22ab  410f28f8             movaps   xmm7, xmm8
0000000142cd22af  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd22b3  410f28d5             movaps   xmm2, xmm13
0000000142cd22b7  f30f10c5             movss    xmm0, xmm5
0000000142cd22bb  410fc6f855           shufps   xmm7, xmm8, 0x55
0000000142cd22c0  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd22c4  450f28c8             movaps   xmm9, xmm8
0000000142cd22c8  440f59e0             mulps    xmm12, xmm0
0000000142cd22cc  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142cd22d0  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142cd22d8  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142cd22dc  f30f10c3             movss    xmm0, xmm3
0000000142cd22e0  450fc6c8aa           shufps   xmm9, xmm8, 0xaa
0000000142cd22e5  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd22e9  410f28dd             movaps   xmm3, xmm13
0000000142cd22ed  f30f10c5             movss    xmm0, xmm5
0000000142cd22f1  410fc6ddaa           shufps   xmm3, xmm13, 0xaa
0000000142cd22f6  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd22fa  410f28ec             movaps   xmm5, xmm12
0000000142cd22fe  f30f10c6             movss    xmm0, xmm6
0000000142cd2302  410fc6ec55           shufps   xmm5, xmm12, 0x55
0000000142cd2307  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd230b  0f28cb               movaps   xmm1, xmm3
0000000142cd230e  440f59d0             mulps    xmm10, xmm0
0000000142cd2312  410f28f6             movaps   xmm6, xmm14
0000000142cd2316  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142cd231a  0f57f4               xorps    xmm6, xmm4
0000000142cd231d  f30f59d6             mulss    xmm2, xmm6
0000000142cd2321  410f28e5             movaps   xmm4, xmm13
0000000142cd2325  410fc6e555           shufps   xmm4, xmm13, 0x55
0000000142cd232a  0f28c4               movaps   xmm0, xmm4
0000000142cd232d  450fc6e4aa           shufps   xmm12, xmm12, 0xaa
0000000142cd2332  f30f59c2             mulss    xmm0, xmm2
0000000142cd2336  f30f59ca             mulss    xmm1, xmm2
0000000142cd233a  f30f5cf8             subss    xmm7, xmm0
0000000142cd233e  450fc6d2aa           shufps   xmm10, xmm10, 0xaa
0000000142cd2343  0f28c4               movaps   xmm0, xmm4
0000000142cd2346  f30f59e4             mulss    xmm4, xmm4
0000000142cd234a  f30f59c6             mulss    xmm0, xmm6
0000000142cd234e  f3440f5cc9           subss    xmm9, xmm1
0000000142cd2353  f30f59c3             mulss    xmm0, xmm3
0000000142cd2357  f30f59db             mulss    xmm3, xmm3
0000000142cd235b  f3440f5ce0           subss    xmm12, xmm0
0000000142cd2360  0f28c3               movaps   xmm0, xmm3
0000000142cd2363  f30f58c4             addss    xmm0, xmm4
0000000142cd2367  f30f59c6             mulss    xmm0, xmm6
0000000142cd236b  410f28d5             movaps   xmm2, xmm13
0000000142cd236f  c744246c00000000     mov      dword ptr [rsp + 0x6c], 0
0000000142cd2377  f3410f59d5           mulss    xmm2, xmm13
0000000142cd237c  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142cd2384  450f582a             addps    xmm13, xmmword ptr [r10]
0000000142cd2388  f3410f58c0           addss    xmm0, xmm8
0000000142cd238d  c744241c00000000     mov      dword ptr [rsp + 0x1c], 0
0000000142cd2395  440f28442460         movaps   xmm8, xmmword ptr [rsp + 0x60]
0000000142cd239b  0f28ca               movaps   xmm1, xmm2
0000000142cd239e  f30f58cb             addss    xmm1, xmm3
0000000142cd23a2  f30f58d4             addss    xmm2, xmm4
0000000142cd23a6  450f28dd             movaps   xmm11, xmm13
0000000142cd23aa  440f5c1e             subps    xmm11, xmmword ptr [rsi]
0000000142cd23ae  f3440f10c0           movss    xmm8, xmm0
0000000142cd23b3  f30f59ce             mulss    xmm1, xmm6
0000000142cd23b7  f30f59d6             mulss    xmm2, xmm6
0000000142cd23bb  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cd23c0  f30f58cd             addss    xmm1, xmm5
0000000142cd23c4  450fc6c0e1           shufps   xmm8, xmm8, 0xe1
0000000142cd23c9  410f28e3             movaps   xmm4, xmm11
0000000142cd23cd  f3410f58d2           addss    xmm2, xmm10
0000000142cd23d2  410fc6e355           shufps   xmm4, xmm11, 0x55
0000000142cd23d7  440f281424           movaps   xmm10, xmmword ptr [rsp]
0000000142cd23dc  f3410f10f1           movss    xmm6, xmm9
0000000142cd23e1  f3440f10d7           movss    xmm10, xmm7
0000000142cd23e6  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
0000000142cd23ea  f3440f10c7           movss    xmm8, xmm7
0000000142cd23ef  450fc6d2e1           shufps   xmm10, xmm10, 0xe1
0000000142cd23f4  f3440f10d1           movss    xmm10, xmm1
0000000142cd23f9  450fc6c0c6           shufps   xmm8, xmm8, 0xc6
0000000142cd23fe  f3450f10c1           movss    xmm8, xmm9
0000000142cd2403  450fc6d2c6           shufps   xmm10, xmm10, 0xc6
0000000142cd2408  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142cd240d  0f28c4               movaps   xmm0, xmm4
0000000142cd2410  f3450f10d4           movss    xmm10, xmm12
0000000142cd2415  440f29442460         movaps   xmmword ptr [rsp + 0x60], xmm8
0000000142cd241b  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cd2420  f3410f10f4           movss    xmm6, xmm12
0000000142cd2425  440f291424           movaps   xmmword ptr [rsp], xmm10
0000000142cd242a  410f28ea             movaps   xmm5, xmm10
0000000142cd242e  410fc6ea55           shufps   xmm5, xmm10, 0x55
0000000142cd2433  410f28db             movaps   xmm3, xmm11
0000000142cd2437  410fc6dbaa           shufps   xmm3, xmm11, 0xaa
0000000142cd243c  410f28f8             movaps   xmm7, xmm8
0000000142cd2440  0f28cb               movaps   xmm1, xmm3
0000000142cd2443  0fc6f6c6             shufps   xmm6, xmm6, 0xc6
0000000142cd2447  f30f10f2             movss    xmm6, xmm2
0000000142cd244b  410fc6f855           shufps   xmm7, xmm8, 0x55
0000000142cd2450  410f28d3             movaps   xmm2, xmm11
0000000142cd2454  450fc6d2aa           shufps   xmm10, xmm10, 0xaa
0000000142cd2459  f3410f59d6           mulss    xmm2, xmm14
0000000142cd245e  450f28c8             movaps   xmm9, xmm8
0000000142cd2462  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142cd246a  f3450f59db           mulss    xmm11, xmm11
0000000142cd246f  c744246c00000000     mov      dword ptr [rsp + 0x6c], 0
0000000142cd2477  f30f59c2             mulss    xmm0, xmm2
0000000142cd247b  f30f59ca             mulss    xmm1, xmm2
0000000142cd247f  f30f5cf8             subss    xmm7, xmm0
0000000142cd2483  450fc6c8aa           shufps   xmm9, xmm8, 0xaa
0000000142cd2488  0f28c4               movaps   xmm0, xmm4
0000000142cd248b  f30f59e4             mulss    xmm4, xmm4
0000000142cd248f  f3410f59c6           mulss    xmm0, xmm14
0000000142cd2494  f3440f5cc9           subss    xmm9, xmm1
0000000142cd2499  f30f59c3             mulss    xmm0, xmm3
0000000142cd249d  f30f59db             mulss    xmm3, xmm3
0000000142cd24a1  f3440f5cd0           subss    xmm10, xmm0
0000000142cd24a6  410f28c3             movaps   xmm0, xmm11
0000000142cd24aa  f30f58c3             addss    xmm0, xmm3
0000000142cd24ae  0f28d3               movaps   xmm2, xmm3
0000000142cd24b1  0f281c24             movaps   xmm3, xmmword ptr [rsp]
0000000142cd24b5  f30f58d4             addss    xmm2, xmm4
0000000142cd24b9  f30f10df             movss    xmm3, xmm7
0000000142cd24bd  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142cd24c1  f3410f59c6           mulss    xmm0, xmm14
0000000142cd24c6  f3410f59d6           mulss    xmm2, xmm14
0000000142cd24cb  f30f58c5             addss    xmm0, xmm5
0000000142cd24cf  f3410f58d0           addss    xmm2, xmm8
0000000142cd24d4  f30f10d8             movss    xmm3, xmm0
0000000142cd24d8  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142cd24dc  f3410f10da           movss    xmm3, xmm10
0000000142cd24e1  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000142cd24e6  4c8d9c2460010000     lea      r11, [rsp + 0x160]
0000000142cd24ee  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000142cd24f2  f3440f58dc           addss    xmm11, xmm4
0000000142cd24f7  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cd24fc  f30f10c2             movss    xmm0, xmm2
0000000142cd2500  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cd2505  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142cd250d  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd2511  f30f10c7             movss    xmm0, xmm7
0000000142cd2515  f3450f59de           mulss    xmm11, xmm14
0000000142cd251a  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cd251f  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd2523  f3440f58de           addss    xmm11, xmm6
0000000142cd2528  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd252c  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cd2531  f3410f10c1           movss    xmm0, xmm9
0000000142cd2536  0f291c24             movaps   xmmword ptr [rsp], xmm3
0000000142cd253a  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd253e  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cd2541  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142cd2549  0f280c24             movaps   xmm1, xmmword ptr [rsp]
0000000142cd254d  0f28442450           movaps   xmm0, xmmword ptr [rsp + 0x50]
0000000142cd2552  f3410f10c9           movss    xmm1, xmm9
0000000142cd2557  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cd255c  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142cd2560  f3410f10ca           movss    xmm1, xmm10
0000000142cd2565  f3440f117750         movss    dword ptr [rdi + 0x50], xmm14
0000000142cd256b  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cd2570  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cd2578  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142cd257c  f3410f10cb           movss    xmm1, xmm11
0000000142cd2581  440f116f40           movups   xmmword ptr [rdi + 0x40], xmm13
0000000142cd2586  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cd258b  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cd2590  0f115f10             movups   xmmword ptr [rdi + 0x10], xmm3
0000000142cd2594  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd2598  0f114f20             movups   xmmword ptr [rdi + 0x20], xmm1
0000000142cd259c  0f114730             movups   xmmword ptr [rdi + 0x30], xmm0
0000000142cd25a0  498be3               mov      rsp, r11
0000000142cd25a3  5f                   pop      rdi
0000000142cd25a4  c3                   ret      
