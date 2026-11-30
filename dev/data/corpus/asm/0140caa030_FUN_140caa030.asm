; 0x140caa030..0x140caa0f4 linear .pdata disassembly
0000000140caa030  4883ec38             sub      rsp, 0x38
0000000140caa034  f30f10a9ec100000     movss    xmm5, dword ptr [rcx + 0x10ec]
0000000140caa03c  4584c0               test     r8b, r8b
0000000140caa03f  f30f10059d0a2d02     movss    xmm0, dword ptr [rip + 0x22d0a9d]
0000000140caa047  b8b4050000           mov      eax, 0x5b4
0000000140caa04c  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140caa051  f30f5de8             minss    xmm5, xmm0
0000000140caa055  0f297c2410           movaps   xmmword ptr [rsp + 0x10], xmm7
0000000140caa05a  41baa8050000         mov      r10d, 0x5a8
0000000140caa060  f30f107a1c           movss    xmm7, dword ptr [rdx + 0x1c]
0000000140caa065  410f44c2             cmove    eax, r10d
0000000140caa069  440f290424           movaps   xmmword ptr [rsp], xmm8
0000000140caa06e  baa0050000           mov      edx, 0x5a0
0000000140caa073  f30f592c08           mulss    xmm5, dword ptr [rax + rcx]
0000000140caa078  b8ac050000           mov      eax, 0x5ac
0000000140caa07d  4584c9               test     r9b, r9b
0000000140caa080  7421                 je       0x140caa0a3
0000000140caa082  0f28c7               movaps   xmm0, xmm7
0000000140caa085  0f28f0               movaps   xmm6, xmm0
0000000140caa088  f30f10051cef3a02     movss    xmm0, dword ptr [rip + 0x23aef1c]
0000000140caa090  0f28c8               movaps   xmm1, xmm0
0000000140caa093  f30f5ff0             maxss    xmm6, xmm0
0000000140caa097  0f28c7               movaps   xmm0, xmm7
0000000140caa09a  0f28e0               movaps   xmm4, xmm0
0000000140caa09d  f30f5fe1             maxss    xmm4, xmm1
0000000140caa0a1  eb06                 jmp      0x140caa0a9
0000000140caa0a3  0f28e7               movaps   xmm4, xmm7
0000000140caa0a6  0f28f7               movaps   xmm6, xmm7
0000000140caa0a9  0f287c2410           movaps   xmm7, xmmword ptr [rsp + 0x10]
0000000140caa0ae  f30f58e4             addss    xmm4, xmm4
0000000140caa0b2  4584c0               test     r8b, r8b
0000000140caa0b5  480f44c2             cmove    rax, rdx
0000000140caa0b9  baa4050000           mov      edx, 0x5a4
0000000140caa0be  f30f101c08           movss    xmm3, dword ptr [rax + rcx]
0000000140caa0c3  b8b0050000           mov      eax, 0x5b0
0000000140caa0c8  f30f59de             mulss    xmm3, xmm6
0000000140caa0cc  0f44c2               cmove    eax, edx
0000000140caa0cf  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140caa0d4  f3440f100408         movss    xmm8, dword ptr [rax + rcx]
0000000140caa0da  f30f5cdd             subss    xmm3, xmm5
0000000140caa0de  f3410f59e0           mulss    xmm4, xmm8
0000000140caa0e3  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000140caa0e8  f30f5cdc             subss    xmm3, xmm4
0000000140caa0ec  0f28c3               movaps   xmm0, xmm3
0000000140caa0ef  4883c438             add      rsp, 0x38
0000000140caa0f3  c3                   ret      
