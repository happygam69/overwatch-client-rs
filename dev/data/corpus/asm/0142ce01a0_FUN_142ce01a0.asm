; 0x142ce01a0..0x142ce0533 linear .pdata disassembly
0000000142ce01a0  488bc4               mov      rax, rsp
0000000142ce01a3  4881ecc8000000       sub      rsp, 0xc8
0000000142ce01aa  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142ce01ae  0f28354b482a00       movaps   xmm6, xmmword ptr [rip + 0x2a484b]
0000000142ce01b5  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142ce01b9  0f57ff               xorps    xmm7, xmm7
0000000142ce01bc  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142ce01c1  f3440f1081bc020000   movss    xmm8, dword ptr [rcx + 0x2bc]
0000000142ce01ca  440f2fc7             comiss   xmm8, xmm7
0000000142ce01ce  773a                 ja       0x142ce020a
0000000142ce01d0  0f2fb9c0020000       comiss   xmm7, dword ptr [rcx + 0x2c0]
0000000142ce01d7  7231                 jb       0x142ce020a
0000000142ce01d9  410f1010             movups   xmm2, xmmword ptr [r8]
0000000142ce01dd  0f59d2               mulps    xmm2, xmm2
0000000142ce01e0  0f28ca               movaps   xmm1, xmm2
0000000142ce01e3  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce01e7  f30f58d1             addss    xmm2, xmm1
0000000142ce01eb  0f28c1               movaps   xmm0, xmm1
0000000142ce01ee  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce01f2  f30f58d0             addss    xmm2, xmm0
0000000142ce01f6  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce01fa  0fc2d600             cmpeqps  xmm2, xmm6
0000000142ce01fe  0f50c2               movmskps eax, xmm2
0000000142ce0201  83f80f               cmp      eax, 0xf
0000000142ce0204  0f840e030000         je       0x142ce0518
0000000142ce020a  4883790800           cmp      qword ptr [rcx + 8], 0
0000000142ce020f  f30f102d99c69000     movss    xmm5, dword ptr [rip + 0x90c699]
0000000142ce0217  440f29542470         movaps   xmmword ptr [rsp + 0x70], xmm10
0000000142ce021d  440f29742430         movaps   xmmword ptr [rsp + 0x30], xmm14
0000000142ce0223  7508                 jne      0x142ce022d
0000000142ce0225  f30f5ea9e0000000     divss    xmm5, dword ptr [rcx + 0xe0]
0000000142ce022d  0f1091f0010000       movups   xmm2, xmmword ptr [rcx + 0x1f0]
0000000142ce0234  440f28f5             movaps   xmm14, xmm5
0000000142ce0238  0f10a130030000       movups   xmm4, xmmword ptr [rcx + 0x330]
0000000142ce023f  0f28da               movaps   xmm3, xmm2
0000000142ce0242  f30f1081c4020000     movss    xmm0, dword ptr [rcx + 0x2c4]
0000000142ce024a  440f28d2             movaps   xmm10, xmm2
0000000142ce024e  4c0fbf89ea000000     movsx    r9, word ptr [rcx + 0xea]
0000000142ce0256  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ce025d  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce0261  440fc6d2ff           shufps   xmm10, xmm2, 0xff
0000000142ce0266  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142ce026b  0f28c4               movaps   xmm0, xmm4
0000000142ce026e  440f59d4             mulps    xmm10, xmm4
0000000142ce0272  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142ce0276  0f59c2               mulps    xmm0, xmm2
0000000142ce0279  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce027d  450fc6f600           shufps   xmm14, xmm14, 0
0000000142ce0282  0f28cb               movaps   xmm1, xmm3
0000000142ce0285  440f5932             mulps    xmm14, xmmword ptr [rdx]
0000000142ce0289  0f59cc               mulps    xmm1, xmm4
0000000142ce028c  0f5cc8               subps    xmm1, xmm0
0000000142ce028f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce0293  440f58d1             addps    xmm10, xmm1
0000000142ce0297  410f28c2             movaps   xmm0, xmm10
0000000142ce029b  410fc6c2c9           shufps   xmm0, xmm10, 0xc9
0000000142ce02a0  440f59d3             mulps    xmm10, xmm3
0000000142ce02a4  f30f1099c0020000     movss    xmm3, dword ptr [rcx + 0x2c0]
0000000142ce02ac  0f59c2               mulps    xmm0, xmm2
0000000142ce02af  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ce02b3  0f291c24             movaps   xmmword ptr [rsp], xmm3
0000000142ce02b7  440f5cd0             subps    xmm10, xmm0
0000000142ce02bb  410f28c0             movaps   xmm0, xmm8
0000000142ce02bf  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce02c3  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142ce02c8  450f58d2             addps    xmm10, xmm10
0000000142ce02cc  440f58d4             addps    xmm10, xmm4
0000000142ce02d0  440f59d0             mulps    xmm10, xmm0
0000000142ce02d4  450f5810             addps    xmm10, xmmword ptr [r8]
0000000142ce02d8  443bc8               cmp      r9d, eax
0000000142ce02db  0f8d2b020000         jge      0x142ce050c
0000000142ce02e1  440f298c2480000000   movaps   xmmword ptr [rsp + 0x80], xmm9
0000000142ce02ea  4a8d148d00000000     lea      rdx, [r9*4]
0000000142ce02f2  f3440f100de9a72900   movss    xmm9, dword ptr [rip + 0x29a7e9]
0000000142ce02fb  4d8bc1               mov      r8, r9
0000000142ce02fe  440f295c2460         movaps   xmmword ptr [rsp + 0x60], xmm11
0000000142ce0304  440f281d84cd9000     movaps   xmm11, xmmword ptr [rip + 0x90cd84]
0000000142ce030c  440f296c2440         movaps   xmmword ptr [rsp + 0x40], xmm13
0000000142ce0312  66440f6f2dd5a72900   movdqa   xmm13, xmmword ptr [rip + 0x29a7d5]
0000000142ce031b  440f297c2420         movaps   xmmword ptr [rsp + 0x20], xmm15
0000000142ce0321  66440f6f3d76142a00   movdqa   xmm15, xmmword ptr [rip + 0x2a1476]
0000000142ce032a  440f29642450         movaps   xmmword ptr [rsp + 0x50], xmm12
0000000142ce0330  49c1e004             shl      r8, 4
0000000142ce0334  0f1f4000             nop      dword ptr [rax]
0000000142ce0338  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ce0340  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000142ce0344  0f2e3c02             ucomiss  xmm7, dword ptr [rdx + rax]
0000000142ce0348  0f8482010000         je       0x142ce04d0
0000000142ce034e  4c8b9128010000       mov      r10, qword ptr [rcx + 0x128]
0000000142ce0355  0f57e4               xorps    xmm4, xmm4
0000000142ce0358  f3410f10e1           movss    xmm4, xmm9
0000000142ce035d  470f102402           movups   xmm12, xmmword ptr [r10 + r8]
0000000142ce0362  410f28d4             movaps   xmm2, xmm12
0000000142ce0366  410f59d4             mulps    xmm2, xmm12
0000000142ce036a  0f28ca               movaps   xmm1, xmm2
0000000142ce036d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce0371  f30f58d1             addss    xmm2, xmm1
0000000142ce0375  0f28c1               movaps   xmm0, xmm1
0000000142ce0378  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce037c  f30f58d0             addss    xmm2, xmm0
0000000142ce0380  660f6f05d8ce6300     movdqa   xmm0, xmmword ptr [rip + 0x63ced8]
0000000142ce0388  f30f51ca             sqrtss   xmm1, xmm2
0000000142ce038c  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce0390  f30f5ee1             divss    xmm4, xmm1
0000000142ce0394  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce0398  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ce039c  410f59e4             mulps    xmm4, xmm12
0000000142ce03a0  0f5925c9472a00       mulps    xmm4, xmmword ptr [rip + 0x2a47c9]
0000000142ce03a7  0f54e0               andps    xmm4, xmm0
0000000142ce03aa  410f55c4             andnps   xmm0, xmm12
0000000142ce03ae  0f56e0               orps     xmm4, xmm0
0000000142ce03b1  0f59e3               mulps    xmm4, xmm3
0000000142ce03b4  410f5ce2             subps    xmm4, xmm10
0000000142ce03b8  0f28dc               movaps   xmm3, xmm4
0000000142ce03bb  0f59dc               mulps    xmm3, xmm4
0000000142ce03be  0f28cb               movaps   xmm1, xmm3
0000000142ce03c1  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142ce03c5  f30f58d9             addss    xmm3, xmm1
0000000142ce03c9  0f28c1               movaps   xmm0, xmm1
0000000142ce03cc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce03d0  f30f58d8             addss    xmm3, xmm0
0000000142ce03d4  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ce03d8  0f28c3               movaps   xmm0, xmm3
0000000142ce03db  0fc205ddcc900001     cmpltps  xmm0, xmmword ptr [rip + 0x90ccdd]
0000000142ce03e3  0f50c0               movmskps eax, xmm0
0000000142ce03e6  83f80f               cmp      eax, 0xf
0000000142ce03e9  0f84dd000000         je       0x142ce04cc
0000000142ce03ef  488b8138010000       mov      rax, qword ptr [rcx + 0x138]
0000000142ce03f6  410f28c3             movaps   xmm0, xmm11
0000000142ce03fa  0f52d3               rsqrtps  xmm2, xmm3
0000000142ce03fd  410f28eb             movaps   xmm5, xmm11
0000000142ce0401  450f100400           movups   xmm8, xmmword ptr [r8 + rax]
0000000142ce0406  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142ce040a  0f28ca               movaps   xmm1, xmm2
0000000142ce040d  0f59ca               mulps    xmm1, xmm2
0000000142ce0410  0f59c3               mulps    xmm0, xmm3
0000000142ce0413  410f59de             mulps    xmm3, xmm14
0000000142ce0417  0f59c8               mulps    xmm1, xmm0
0000000142ce041a  0f5ce9               subps    xmm5, xmm1
0000000142ce041d  0f59ea               mulps    xmm5, xmm2
0000000142ce0420  0f58ea               addps    xmm5, xmm2
0000000142ce0423  410f28d0             movaps   xmm2, xmm8
0000000142ce0427  0f59ec               mulps    xmm5, xmm4
0000000142ce042a  410f28e5             movaps   xmm4, xmm13
0000000142ce042e  0f59d5               mulps    xmm2, xmm5
0000000142ce0431  0f28ca               movaps   xmm1, xmm2
0000000142ce0434  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce0438  f30f58d1             addss    xmm2, xmm1
0000000142ce043c  0f28c1               movaps   xmm0, xmm1
0000000142ce043f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce0443  f30f58d0             addss    xmm2, xmm0
0000000142ce0447  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce044b  0f54e2               andps    xmm4, xmm2
0000000142ce044e  0f59e3               mulps    xmm4, xmm3
0000000142ce0451  4885c0               test     rax, rax
0000000142ce0454  7410                 je       0x142ce0466
0000000142ce0456  410f28c9             movaps   xmm1, xmm9
0000000142ce045a  f30f5e0c10           divss    xmm1, dword ptr [rax + rdx]
0000000142ce045f  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ce0463  0f59e1               mulps    xmm4, xmm1
0000000142ce0466  0fc2f201             cmpltps  xmm6, xmm2
0000000142ce046a  0f28ce               movaps   xmm1, xmm6
0000000142ce046d  410f28c7             movaps   xmm0, xmm15
0000000142ce0471  410f57c0             xorps    xmm0, xmm8
0000000142ce0475  410f54f0             andps    xmm6, xmm8
0000000142ce0479  0f55c8               andnps   xmm1, xmm0
0000000142ce047c  0f28d5               movaps   xmm2, xmm5
0000000142ce047f  0f56ce               orps     xmm1, xmm6
0000000142ce0482  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142ce0486  0f28c1               movaps   xmm0, xmm1
0000000142ce0489  0f28da               movaps   xmm3, xmm2
0000000142ce048c  0f59d9               mulps    xmm3, xmm1
0000000142ce048f  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ce0493  0f59c5               mulps    xmm0, xmm5
0000000142ce0496  0f5cd8               subps    xmm3, xmm0
0000000142ce0499  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce049d  0f28c3               movaps   xmm0, xmm3
0000000142ce04a0  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142ce04a4  0f59da               mulps    xmm3, xmm2
0000000142ce04a7  0f59c5               mulps    xmm0, xmm5
0000000142ce04aa  0f5cd8               subps    xmm3, xmm0
0000000142ce04ad  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce04b1  0f595c2410           mulps    xmm3, xmmword ptr [rsp + 0x10]
0000000142ce04b6  0f5cdd               subps    xmm3, xmm5
0000000142ce04b9  0f59dc               mulps    xmm3, xmm4
0000000142ce04bc  410f58dc             addps    xmm3, xmm12
0000000142ce04c0  430f111c02           movups   xmmword ptr [r10 + r8], xmm3
0000000142ce04c5  0f283534452a00       movaps   xmm6, xmmword ptr [rip + 0x2a4534]
0000000142ce04cc  0f281c24             movaps   xmm3, xmmword ptr [rsp]
0000000142ce04d0  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ce04d7  41ffc1               inc      r9d
0000000142ce04da  4883c204             add      rdx, 4
0000000142ce04de  4983c010             add      r8, 0x10
0000000142ce04e2  443bc8               cmp      r9d, eax
0000000142ce04e5  0f8c55feffff         jl       0x142ce0340
0000000142ce04eb  440f287c2420         movaps   xmm15, xmmword ptr [rsp + 0x20]
0000000142ce04f1  440f286c2440         movaps   xmm13, xmmword ptr [rsp + 0x40]
0000000142ce04f7  440f28642450         movaps   xmm12, xmmword ptr [rsp + 0x50]
0000000142ce04fd  440f285c2460         movaps   xmm11, xmmword ptr [rsp + 0x60]
0000000142ce0503  440f288c2480000000   movaps   xmm9, xmmword ptr [rsp + 0x80]
0000000142ce050c  440f28542470         movaps   xmm10, xmmword ptr [rsp + 0x70]
0000000142ce0512  440f28742430         movaps   xmm14, xmmword ptr [rsp + 0x30]
0000000142ce0518  4c8d9c24c8000000     lea      r11, [rsp + 0xc8]
0000000142ce0520  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142ce0525  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142ce052a  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142ce052f  498be3               mov      rsp, r11
0000000142ce0532  c3                   ret      
