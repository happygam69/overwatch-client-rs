; 0x140cb2010..0x140cb221a linear .pdata disassembly
0000000140cb2010  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cb2015  57                   push     rdi
0000000140cb2016  4881ec80000000       sub      rsp, 0x80
0000000140cb201d  f781d01000000c008000 test     dword ptr [rcx + 0x10d0], 0x80000c
0000000140cb2027  488bf2               mov      rsi, rdx
0000000140cb202a  488bf9               mov      rdi, rcx
0000000140cb202d  0f84d6010000         je       0x140cb2209
0000000140cb2033  f30f108108060000     movss    xmm0, dword ptr [rcx + 0x608]
0000000140cb203b  f30f109904060000     movss    xmm3, dword ptr [rcx + 0x604]
0000000140cb2043  f30f109100060000     movss    xmm2, dword ptr [rcx + 0x600]
0000000140cb204b  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000140cb2050  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140cb2056  440f29442450         movaps   xmmword ptr [rsp + 0x50], xmm8
0000000140cb205c  e88f1c0000           call     0x140cb3cf0
0000000140cb2061  0f57ff               xorps    xmm7, xmm7
0000000140cb2064  b814060000           mov      eax, 0x614
0000000140cb2069  0f2fbe88000000       comiss   xmm7, dword ptr [rsi + 0x88]
0000000140cb2070  b918060000           mov      ecx, 0x618
0000000140cb2075  0f42c1               cmovb    eax, ecx
0000000140cb2078  f3440f100438         movss    xmm8, dword ptr [rax + rdi]
0000000140cb207e  440f2f054e8a2c02     comiss   xmm8, dword ptr [rip + 0x22c8a4e]
0000000140cb2086  0f8672010000         jbe      0x140cb21fe
0000000140cb208c  0f108740110000       movups   xmm0, xmmword ptr [rdi + 0x1140]
0000000140cb2093  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cb2098  48899c2490000000     mov      qword ptr [rsp + 0x90], rbx
0000000140cb20a0  488d542440           lea      rdx, [rsp + 0x40]
0000000140cb20a5  488b9f40020000       mov      rbx, qword ptr [rdi + 0x240]
0000000140cb20ac  488bcf               mov      rcx, rdi
0000000140cb20af  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cb20b4  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000140cb20b9  e84256ffff           call     0x140ca7700
0000000140cb20be  f30f10b710060000     movss    xmm6, dword ptr [rdi + 0x610]
0000000140cb20c6  488bd0               mov      rdx, rax
0000000140cb20c9  488bcb               mov      rcx, rbx
0000000140cb20cc  e82fda3701           call     0x14202fb00
0000000140cb20d1  f30f59c6             mulss    xmm0, xmm6
0000000140cb20d5  488bcf               mov      rcx, rdi
0000000140cb20d8  f3450f59c0           mulss    xmm8, xmm8
0000000140cb20dd  f3410f5ec0           divss    xmm0, xmm8
0000000140cb20e2  f30f598688000000     mulss    xmm0, dword ptr [rsi + 0x88]
0000000140cb20ea  0f5405ff892c02       andps    xmm0, xmmword ptr [rip + 0x22c89ff]
0000000140cb20f1  0f5705a8f62c02       xorps    xmm0, xmmword ptr [rip + 0x22cf6a8]
0000000140cb20f8  0f28f0               movaps   xmm6, xmm0
0000000140cb20fb  0fc6f600             shufps   xmm6, xmm6, 0
0000000140cb20ff  0f597620             mulps    xmm6, xmmword ptr [rsi + 0x20]
0000000140cb2103  e8a851ffff           call     0x140ca72b0
0000000140cb2108  0f282dd1e64502       movaps   xmm5, xmmword ptr [rip + 0x245e6d1]
0000000140cb210f  440f28c0             movaps   xmm8, xmm0
0000000140cb2113  488b9c2490000000     mov      rbx, qword ptr [rsp + 0x90]
0000000140cb211b  0f57e4               xorps    xmm4, xmm4
0000000140cb211e  450fc6c000           shufps   xmm8, xmm8, 0
0000000140cb2123  440f59c6             mulps    xmm8, xmm6
0000000140cb2127  0f2835d2e64502       movaps   xmm6, xmmword ptr [rip + 0x245e6d2]
0000000140cb212e  410f28c8             movaps   xmm1, xmm8
0000000140cb2132  410f59c8             mulps    xmm1, xmm8
0000000140cb2136  0f28d1               movaps   xmm2, xmm1
0000000140cb2139  0f28c1               movaps   xmm0, xmm1
0000000140cb213c  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb2140  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2144  0f58d0               addps    xmm2, xmm0
0000000140cb2147  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb214b  0f58d1               addps    xmm2, xmm1
0000000140cb214e  0f2f157b892c02       comiss   xmm2, dword ptr [rip + 0x22c897b]
0000000140cb2155  762c                 jbe      0x140cb2183
0000000140cb2157  f30f10e2             movss    xmm4, xmm2
0000000140cb215b  0f28d5               movaps   xmm2, xmm5
0000000140cb215e  0f28dc               movaps   xmm3, xmm4
0000000140cb2161  0f28cc               movaps   xmm1, xmm4
0000000140cb2164  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cb2168  0f28c3               movaps   xmm0, xmm3
0000000140cb216b  f30f59c3             mulss    xmm0, xmm3
0000000140cb216f  f30f59de             mulss    xmm3, xmm6
0000000140cb2173  f30f59c8             mulss    xmm1, xmm0
0000000140cb2177  f30f5cd1             subss    xmm2, xmm1
0000000140cb217b  f30f59d3             mulss    xmm2, xmm3
0000000140cb217f  f30f59e2             mulss    xmm4, xmm2
0000000140cb2183  0f109f50110000       movups   xmm3, xmmword ptr [rdi + 0x1150]
0000000140cb218a  0f28cb               movaps   xmm1, xmm3
0000000140cb218d  0f59cb               mulps    xmm1, xmm3
0000000140cb2190  0f28d1               movaps   xmm2, xmm1
0000000140cb2193  0f28c1               movaps   xmm0, xmm1
0000000140cb2196  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb219a  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb219e  0f58d0               addps    xmm2, xmm0
0000000140cb21a1  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb21a5  0f58d1               addps    xmm2, xmm1
0000000140cb21a8  0f2f1521892c02       comiss   xmm2, dword ptr [rip + 0x22c8921]
0000000140cb21af  7629                 jbe      0x140cb21da
0000000140cb21b1  f30f10fa             movss    xmm7, xmm2
0000000140cb21b5  0f28d7               movaps   xmm2, xmm7
0000000140cb21b8  0f28cf               movaps   xmm1, xmm7
0000000140cb21bb  f30f52d7             rsqrtss  xmm2, xmm7
0000000140cb21bf  0f28c2               movaps   xmm0, xmm2
0000000140cb21c2  f30f59c2             mulss    xmm0, xmm2
0000000140cb21c6  f30f59d6             mulss    xmm2, xmm6
0000000140cb21ca  f30f59c8             mulss    xmm1, xmm0
0000000140cb21ce  f30f5ce9             subss    xmm5, xmm1
0000000140cb21d2  f30f59ea             mulss    xmm5, xmm2
0000000140cb21d6  f30f59fd             mulss    xmm7, xmm5
0000000140cb21da  0f2fe7               comiss   xmm4, xmm7
0000000140cb21dd  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000140cb21e2  760f                 jbe      0x140cb21f3
0000000140cb21e4  f30f5efc             divss    xmm7, xmm4
0000000140cb21e8  0f28c7               movaps   xmm0, xmm7
0000000140cb21eb  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb21ef  440f59c0             mulps    xmm8, xmm0
0000000140cb21f3  410f58d8             addps    xmm3, xmm8
0000000140cb21f7  0f119f50110000       movups   xmmword ptr [rdi + 0x1150], xmm3
0000000140cb21fe  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000140cb2203  440f28442450         movaps   xmm8, xmmword ptr [rsp + 0x50]
0000000140cb2209  488bb42498000000     mov      rsi, qword ptr [rsp + 0x98]
0000000140cb2211  4881c480000000       add      rsp, 0x80
0000000140cb2218  5f                   pop      rdi
0000000140cb2219  c3                   ret      
