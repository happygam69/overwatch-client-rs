; 0x140cae3c0..0x140cae53a linear .pdata disassembly
0000000140cae3c0  4883ec28             sub      rsp, 0x28
0000000140cae3c4  f30f106104           movss    xmm4, dword ptr [rcx + 4]
0000000140cae3c9  488bd1               mov      rdx, rcx
0000000140cae3cc  f30f1011             movss    xmm2, dword ptr [rcx]
0000000140cae3d0  0f28cc               movaps   xmm1, xmm4
0000000140cae3d3  f30f102d9d234602     movss    xmm5, dword ptr [rip + 0x246239d]
0000000140cae3db  41ba00400000         mov      r10d, 0x4000
0000000140cae3e1  f30f101dfbc62c02     movss    xmm3, dword ptr [rip + 0x22cc6fb]
0000000140cae3e9  f30f59cd             mulss    xmm1, xmm5
0000000140cae3ed  f30f58d3             addss    xmm2, xmm3
0000000140cae3f1  0f297c2410           movaps   xmmword ptr [rsp + 0x10], xmm7
0000000140cae3f6  f30f107a08           movss    xmm7, dword ptr [rdx + 8]
0000000140cae3fb  f30f580d79234602     addss    xmm1, dword ptr [rip + 0x2462379]
0000000140cae403  f30f5915ed2b2d02     mulss    xmm2, dword ptr [rip + 0x22d2bed]
0000000140cae40b  440f290424           movaps   xmmword ptr [rsp], xmm8
0000000140cae410  f30f591568234602     mulss    xmm2, dword ptr [rip + 0x2462368]
0000000140cae418  f30f2cc1             cvttss2si eax, xmm1
0000000140cae41c  f30f5815d42b2d02     addss    xmm2, dword ptr [rip + 0x22d2bd4]
0000000140cae424  660f6ec0             movd     xmm0, eax
0000000140cae428  8d48ff               lea      ecx, [rax - 1]
0000000140cae42b  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cae42e  f3440f2cca           cvttss2si r9d, xmm2
0000000140cae433  0f2fc1               comiss   xmm0, xmm1
0000000140cae436  0f28c7               movaps   xmm0, xmm7
0000000140cae439  66450f6ec1           movd     xmm8, r9d
0000000140cae43e  f30f59c5             mulss    xmm0, xmm5
0000000140cae442  660f46c8             cmovbe   cx, ax
0000000140cae446  418d41ff             lea      eax, [r9 - 1]
0000000140cae44a  450f5bc0             cvtdq2ps xmm8, xmm8
0000000140cae44e  f30f580526234602     addss    xmm0, dword ptr [rip + 0x2462326]
0000000140cae456  440f2fc2             comiss   xmm8, xmm2
0000000140cae45a  f3440f2cc0           cvttss2si r8d, xmm0
0000000140cae45f  66410f46c1           cmovbe   ax, r9w
0000000140cae464  66410f6ec8           movd     xmm1, r8d
0000000140cae469  0f5bc9               cvtdq2ps xmm1, xmm1
0000000140cae46c  66413bc2             cmp      ax, r10w
0000000140cae470  751c                 jne      0x140cae48e
0000000140cae472  66413bca             cmp      cx, r10w
0000000140cae476  7516                 jne      0x140cae48e
0000000140cae478  0f2fc8               comiss   xmm1, xmm0
0000000140cae47b  418d40ff             lea      eax, [r8 - 1]
0000000140cae47f  66410f46c0           cmovbe   ax, r8w
0000000140cae484  66413bc2             cmp      ax, r10w
0000000140cae488  0f849d000000         je       0x140cae52b
0000000140cae48e  440f2fc2             comiss   xmm8, xmm2
0000000140cae492  418d41ff             lea      eax, [r9 - 1]
0000000140cae496  0f57c0               xorps    xmm0, xmm0
0000000140cae499  f30f59e5             mulss    xmm4, xmm5
0000000140cae49d  66410f46c1           cmovbe   ax, r9w
0000000140cae4a2  0f57d2               xorps    xmm2, xmm2
0000000140cae4a5  0fb7c0               movzx    eax, ax
0000000140cae4a8  f30f5825cc224602     addss    xmm4, dword ptr [rip + 0x24622cc]
0000000140cae4b0  f30f2ad0             cvtsi2ss xmm2, eax
0000000140cae4b4  f30f2ccc             cvttss2si ecx, xmm4
0000000140cae4b8  f30f5915a4224602     mulss    xmm2, dword ptr [rip + 0x24622a4]
0000000140cae4c0  f30f2ac1             cvtsi2ss xmm0, ecx
0000000140cae4c4  8d41ff               lea      eax, [rcx - 1]
0000000140cae4c7  f30f5cd3             subss    xmm2, xmm3
0000000140cae4cb  0f2fc4               comiss   xmm0, xmm4
0000000140cae4ce  0f57c0               xorps    xmm0, xmm0
0000000140cae4d1  f30f1112             movss    dword ptr [rdx], xmm2
0000000140cae4d5  f30f59d2             mulss    xmm2, xmm2
0000000140cae4d9  660f46c1             cmovbe   ax, cx
0000000140cae4dd  0fb7c0               movzx    eax, ax
0000000140cae4e0  f30f2ac0             cvtsi2ss xmm0, eax
0000000140cae4e4  f30f590578224602     mulss    xmm0, dword ptr [rip + 0x2462278]
0000000140cae4ec  f30f5cc3             subss    xmm0, xmm3
0000000140cae4f0  f30f5cda             subss    xmm3, xmm2
0000000140cae4f4  f30f114204           movss    dword ptr [rdx + 4], xmm0
0000000140cae4f9  f30f59c0             mulss    xmm0, xmm0
0000000140cae4fd  f30f5cd8             subss    xmm3, xmm0
0000000140cae501  0f57c0               xorps    xmm0, xmm0
0000000140cae504  0f28c8               movaps   xmm1, xmm0
0000000140cae507  0f28d3               movaps   xmm2, xmm3
0000000140cae50a  0f57db               xorps    xmm3, xmm3
0000000140cae50d  0f2ffb               comiss   xmm7, xmm3
0000000140cae510  f30f5fca             maxss    xmm1, xmm2
0000000140cae514  f30f51c1             sqrtss   xmm0, xmm1
0000000140cae518  f30f114208           movss    dword ptr [rdx + 8], xmm0
0000000140cae51d  730c                 jae      0x140cae52b
0000000140cae51f  0f57057a322d02       xorps    xmm0, xmmword ptr [rip + 0x22d327a]
0000000140cae526  f30f114208           movss    dword ptr [rdx + 8], xmm0
0000000140cae52b  0f287c2410           movaps   xmm7, xmmword ptr [rsp + 0x10]
0000000140cae530  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000140cae535  4883c428             add      rsp, 0x28
0000000140cae539  c3                   ret      
