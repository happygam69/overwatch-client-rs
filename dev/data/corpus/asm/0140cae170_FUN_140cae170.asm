; 0x140cae170..0x140cae2e9 linear .pdata disassembly
0000000140cae170  4883ec38             sub      rsp, 0x38
0000000140cae174  f30f1009             movss    xmm1, dword ptr [rcx]
0000000140cae178  4c8bc1               mov      r8, rcx
0000000140cae17b  f30f1025f5254602     movss    xmm4, dword ptr [rip + 0x24625f5]
0000000140cae183  f30f101df1254602     movss    xmm3, dword ptr [rip + 0x24625f1]
0000000140cae18b  f30f102d51c92c02     movss    xmm5, dword ptr [rip + 0x22cc951]
0000000140cae193  f30f1015c9254602     movss    xmm2, dword ptr [rip + 0x24625c9]
0000000140cae19b  f30f59cc             mulss    xmm1, xmm4
0000000140cae19f  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140cae1a4  0f297c2410           movaps   xmmword ptr [rsp + 0x10], xmm7
0000000140cae1a9  f30f58cb             addss    xmm1, xmm3
0000000140cae1ad  440f290424           movaps   xmmword ptr [rsp], xmm8
0000000140cae1b2  440f28c5             movaps   xmm8, xmm5
0000000140cae1b6  f30f2cd1             cvttss2si edx, xmm1
0000000140cae1ba  8d42ff               lea      eax, [rdx - 1]
0000000140cae1bd  660f6ec2             movd     xmm0, edx
0000000140cae1c1  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cae1c4  0f2fc1               comiss   xmm0, xmm1
0000000140cae1c7  660f46c2             cmovbe   ax, dx
0000000140cae1cb  0fb7c0               movzx    eax, ax
0000000140cae1ce  660f6ef0             movd     xmm6, eax
0000000140cae1d2  0f5bf6               cvtdq2ps xmm6, xmm6
0000000140cae1d5  f30f59f2             mulss    xmm6, xmm2
0000000140cae1d9  f30f5cf5             subss    xmm6, xmm5
0000000140cae1dd  f30f1131             movss    dword ptr [rcx], xmm6
0000000140cae1e1  f30f104904           movss    xmm1, dword ptr [rcx + 4]
0000000140cae1e6  f30f59cc             mulss    xmm1, xmm4
0000000140cae1ea  f30f58cb             addss    xmm1, xmm3
0000000140cae1ee  f30f2cc9             cvttss2si ecx, xmm1
0000000140cae1f2  8d41ff               lea      eax, [rcx - 1]
0000000140cae1f5  660f6ec1             movd     xmm0, ecx
0000000140cae1f9  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cae1fc  0f2fc1               comiss   xmm0, xmm1
0000000140cae1ff  660f46c1             cmovbe   ax, cx
0000000140cae203  0fb7c0               movzx    eax, ax
0000000140cae206  660f6ef8             movd     xmm7, eax
0000000140cae20a  0f5bff               cvtdq2ps xmm7, xmm7
0000000140cae20d  f30f59fa             mulss    xmm7, xmm2
0000000140cae211  f30f5cfd             subss    xmm7, xmm5
0000000140cae215  f3410f117804         movss    dword ptr [r8 + 4], xmm7
0000000140cae21b  f3410f104808         movss    xmm1, dword ptr [r8 + 8]
0000000140cae221  f30f59cc             mulss    xmm1, xmm4
0000000140cae225  0f57e4               xorps    xmm4, xmm4
0000000140cae228  f30f58cb             addss    xmm1, xmm3
0000000140cae22c  f30f2cc9             cvttss2si ecx, xmm1
0000000140cae230  8d41ff               lea      eax, [rcx - 1]
0000000140cae233  660f6ec1             movd     xmm0, ecx
0000000140cae237  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cae23a  0f2fc1               comiss   xmm0, xmm1
0000000140cae23d  660f46c1             cmovbe   ax, cx
0000000140cae241  0fb7c0               movzx    eax, ax
0000000140cae244  660f6ec0             movd     xmm0, eax
0000000140cae248  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cae24b  f30f59c2             mulss    xmm0, xmm2
0000000140cae24f  f30f5cc5             subss    xmm0, xmm5
0000000140cae253  f3410f114008         movss    dword ptr [r8 + 8], xmm0
0000000140cae259  410f2f600c           comiss   xmm4, dword ptr [r8 + 0xc]
0000000140cae25e  7609                 jbe      0x140cae269
0000000140cae260  f3440f1005cf6e2d02   movss    xmm8, dword ptr [rip + 0x22d6ecf]
0000000140cae269  f30f59c0             mulss    xmm0, xmm0
0000000140cae26d  f30f59f6             mulss    xmm6, xmm6
0000000140cae271  f30f59ff             mulss    xmm7, xmm7
0000000140cae275  f30f5cee             subss    xmm5, xmm6
0000000140cae279  f30f5cef             subss    xmm5, xmm7
0000000140cae27d  f30f5ce8             subss    xmm5, xmm0
0000000140cae281  0f57c0               xorps    xmm0, xmm0
0000000140cae284  0f28d0               movaps   xmm2, xmm0
0000000140cae287  f30f5fd5             maxss    xmm2, xmm5
0000000140cae28b  0f2f153ec82c02       comiss   xmm2, dword ptr [rip + 0x22cc83e]
0000000140cae292  7636                 jbe      0x140cae2ca
0000000140cae294  0f28c2               movaps   xmm0, xmm2
0000000140cae297  0f2815a2204602       movaps   xmm2, xmmword ptr [rip + 0x24620a2]
0000000140cae29e  0f28e0               movaps   xmm4, xmm0
0000000140cae2a1  0f28d8               movaps   xmm3, xmm0
0000000140cae2a4  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cae2a8  0f28cc               movaps   xmm1, xmm4
0000000140cae2ab  0f28c3               movaps   xmm0, xmm3
0000000140cae2ae  f30f59c3             mulss    xmm0, xmm3
0000000140cae2b2  f30f591d96204602     mulss    xmm3, dword ptr [rip + 0x2462096]
0000000140cae2ba  f30f59c8             mulss    xmm1, xmm0
0000000140cae2be  f30f5cd1             subss    xmm2, xmm1
0000000140cae2c2  f30f59d3             mulss    xmm2, xmm3
0000000140cae2c6  f30f59e2             mulss    xmm4, xmm2
0000000140cae2ca  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140cae2cf  0f287c2410           movaps   xmm7, xmmword ptr [rsp + 0x10]
0000000140cae2d4  f3410f59e0           mulss    xmm4, xmm8
0000000140cae2d9  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000140cae2de  f3410f11600c         movss    dword ptr [r8 + 0xc], xmm4
0000000140cae2e4  4883c438             add      rsp, 0x38
0000000140cae2e8  c3                   ret      
