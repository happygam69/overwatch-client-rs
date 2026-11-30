; 0x142cea7a0..0x142ceb9be linear .pdata disassembly
0000000142cea7a0  488bc4               mov      rax, rsp
0000000142cea7a3  48895010             mov      qword ptr [rax + 0x10], rdx
0000000142cea7a7  53                   push     rbx
0000000142cea7a8  55                   push     rbp
0000000142cea7a9  56                   push     rsi
0000000142cea7aa  4154                 push     r12
0000000142cea7ac  4157                 push     r15
0000000142cea7ae  4881ec50010000       sub      rsp, 0x150
0000000142cea7b5  440f294088           movaps   xmmword ptr [rax - 0x78], xmm8
0000000142cea7ba  33f6                 xor      esi, esi
0000000142cea7bc  448bce               mov      r9d, esi
0000000142cea7bf  4c8968c8             mov      qword ptr [rax - 0x38], r13
0000000142cea7c3  4c8bea               mov      r13, rdx
0000000142cea7c6  4c8970c0             mov      qword ptr [rax - 0x40], r14
0000000142cea7ca  4c8db138010000       lea      r14, [rcx + 0x138]
0000000142cea7d1  663bb1e4000000       cmp      si, word ptr [rcx + 0xe4]
0000000142cea7d8  7d29                 jge      0x142cea803
0000000142cea7da  448bc6               mov      r8d, esi
0000000142cea7dd  0f1f00               nop      dword ptr [rax]
0000000142cea7e0  498b06               mov      rax, qword ptr [r14]
0000000142cea7e3  4d8d4010             lea      r8, [r8 + 0x10]
0000000142cea7e7  0f280512a22900       movaps   xmm0, xmmword ptr [rip + 0x29a212]
0000000142cea7ee  41ffc1               inc      r9d
0000000142cea7f1  410f114400f0         movups   xmmword ptr [r8 + rax - 0x10], xmm0
0000000142cea7f7  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142cea7fe  443bc8               cmp      r9d, eax
0000000142cea801  7cdd                 jl       0x142cea7e0
0000000142cea803  8bde                 mov      ebx, esi
0000000142cea805  663bb1e8000000       cmp      si, word ptr [rcx + 0xe8]
0000000142cea80c  0f8da8000000         jge      0x142cea8ba
0000000142cea812  4c8bde               mov      r11, rsi
0000000142cea815  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cea820  488b4170             mov      rax, qword ptr [rcx + 0x70]
0000000142cea824  ffc3                 inc      ebx
0000000142cea826  488b9110010000       mov      rdx, qword ptr [rcx + 0x110]
0000000142cea82d  4e0fbf4c1804         movsx    r9, word ptr [rax + r11 + 4]
0000000142cea833  4e0fbf0418           movsx    r8, word ptr [rax + r11]
0000000142cea838  4d03c9               add      r9, r9
0000000142cea83b  4e0fbf541802         movsx    r10, word ptr [rax + r11 + 2]
0000000142cea841  4d03c0               add      r8, r8
0000000142cea844  498b06               mov      rax, qword ptr [r14]
0000000142cea847  4d03d2               add      r10, r10
0000000142cea84a  4983c306             add      r11, 6
0000000142cea84e  420f100cca           movups   xmm1, xmmword ptr [rdx + r9*8]
0000000142cea853  420f5c0cc2           subps    xmm1, xmmword ptr [rdx + r8*8]
0000000142cea858  420f1014d2           movups   xmm2, xmmword ptr [rdx + r10*8]
0000000142cea85d  420f5c14c2           subps    xmm2, xmmword ptr [rdx + r8*8]
0000000142cea862  0f28d9               movaps   xmm3, xmm1
0000000142cea865  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cea869  0f59da               mulps    xmm3, xmm2
0000000142cea86c  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cea870  0f59d1               mulps    xmm2, xmm1
0000000142cea873  0f5cda               subps    xmm3, xmm2
0000000142cea876  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cea87a  0f28c3               movaps   xmm0, xmm3
0000000142cea87d  420f5804c0           addps    xmm0, xmmword ptr [rax + r8*8]
0000000142cea882  420f1104c0           movups   xmmword ptr [rax + r8*8], xmm0
0000000142cea887  0f28c3               movaps   xmm0, xmm3
0000000142cea88a  498b06               mov      rax, qword ptr [r14]
0000000142cea88d  420f5804d0           addps    xmm0, xmmword ptr [rax + r10*8]
0000000142cea892  420f1104d0           movups   xmmword ptr [rax + r10*8], xmm0
0000000142cea897  498b06               mov      rax, qword ptr [r14]
0000000142cea89a  420f581cc8           addps    xmm3, xmmword ptr [rax + r9*8]
0000000142cea89f  420f111cc8           movups   xmmword ptr [rax + r9*8], xmm3
0000000142cea8a4  0fbf81e8000000       movsx    eax, word ptr [rcx + 0xe8]
0000000142cea8ab  3bd8                 cmp      ebx, eax
0000000142cea8ad  0f8c6dffffff         jl       0x142cea820
0000000142cea8b3  4c8db138010000       lea      r14, [rcx + 0x138]
0000000142cea8ba  480fbfa9e6000000     movsx    rbp, word ptr [rcx + 0xe6]
0000000142cea8c2  41bf20000000         mov      r15d, 0x20
0000000142cea8c8  440f2805c0279000     movaps   xmm8, xmmword ptr [rip + 0x9027c0]
0000000142cea8d0  41bc04000000         mov      r12d, 4
0000000142cea8d6  4889bc2448010000     mov      qword ptr [rsp + 0x148], rdi
0000000142cea8de  0f29b42420010000     movaps   xmmword ptr [rsp + 0x120], xmm6
0000000142cea8e6  0f29bc2410010000     movaps   xmmword ptr [rsp + 0x110], xmm7
0000000142cea8ee  440f298c24f0000000   movaps   xmmword ptr [rsp + 0xf0], xmm9
0000000142cea8f7  440f299424e0000000   movaps   xmmword ptr [rsp + 0xe0], xmm10
0000000142cea900  440f299c24d0000000   movaps   xmmword ptr [rsp + 0xd0], xmm11
0000000142cea909  440f29a424c0000000   movaps   xmmword ptr [rsp + 0xc0], xmm12
0000000142cea912  440f29ac24b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm13
0000000142cea91b  440f29b424a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm14
0000000142cea924  440f29bc2490000000   movaps   xmmword ptr [rsp + 0x90], xmm15
0000000142cea92d  4885ed               test     rbp, rbp
0000000142cea930  0f8efd060000         jle      0x142ceb033
0000000142cea936  ba30000000           mov      edx, 0x30
0000000142cea93b  4889b42480010000     mov      qword ptr [rsp + 0x180], rsi
0000000142cea943  458bec               mov      r13d, r12d
0000000142cea946  4889942490010000     mov      qword ptr [rsp + 0x190], rdx
0000000142cea94e  4c8bce               mov      r9, rsi
0000000142cea951  4889b42498010000     mov      qword ptr [rsp + 0x198], rsi
0000000142cea959  48c7442410c0000000   mov      qword ptr [rsp + 0x10], 0xc0
0000000142cea962  458be7               mov      r12d, r15d
0000000142cea965  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cea970  4c8b8110010000       mov      r8, qword ptr [rcx + 0x110]
0000000142cea977  450f28e8             movaps   xmm13, xmm8
0000000142cea97b  498b06               mov      rax, qword ptr [r14]
0000000142cea97e  410f107404e0         movups   xmm6, xmmword ptr [r12 + rax - 0x20]
0000000142cea984  498d3c04             lea      rdi, [r12 + rax]
0000000142cea988  4c8b5128             mov      r10, qword ptr [rcx + 0x28]
0000000142cea98c  498d1c04             lea      rbx, [r12 + rax]
0000000142cea990  450f100c10           movups   xmm9, xmmword ptr [r8 + rdx]
0000000142cea995  4d8d1c04             lea      r11, [r12 + rax]
0000000142cea999  410f105c04f0         movups   xmm3, xmmword ptr [r12 + rax - 0x10]
0000000142cea99f  0f28ee               movaps   xmm5, xmm6
0000000142cea9a2  0f142f               unpcklps xmm5, xmmword ptr [rdi]
0000000142cea9a5  0f28c3               movaps   xmm0, xmm3
0000000142cea9a8  0f144310             unpcklps xmm0, xmmword ptr [rbx + 0x10]
0000000142cea9ac  0f28e5               movaps   xmm4, xmm5
0000000142cea9af  0f1537               unpckhps xmm6, xmmword ptr [rdi]
0000000142cea9b2  0f155b10             unpckhps xmm3, xmmword ptr [rbx + 0x10]
0000000142cea9b6  488b5150             mov      rdx, qword ptr [rcx + 0x50]
0000000142cea9ba  470f103408           movups   xmm14, xmmword ptr [r8 + r9]
0000000142cea9bf  430f103c20           movups   xmm7, xmmword ptr [r8 + r12]
0000000142cea9c4  470f107c20f0         movups   xmm15, xmmword ptr [r8 + r12 - 0x10]
0000000142cea9ca  4a0fbf042a           movsx    rax, word ptr [rdx + r13]
0000000142cea9cf  4c8b8940010000       mov      r9, qword ptr [rcx + 0x140]
0000000142cea9d6  4803c0               add      rax, rax
0000000142cea9d9  0f15e8               unpckhps xmm5, xmm0
0000000142cea9dc  0f14e0               unpcklps xmm4, xmm0
0000000142cea9df  440f28e5             movaps   xmm12, xmm5
0000000142cea9e3  0f14f3               unpcklps xmm6, xmm3
0000000142cea9e6  0f28c4               movaps   xmm0, xmm4
0000000142cea9e9  0f59c4               mulps    xmm0, xmm4
0000000142cea9ec  0f28ce               movaps   xmm1, xmm6
0000000142cea9ef  0f59ce               mulps    xmm1, xmm6
0000000142cea9f2  410f28df             movaps   xmm3, xmm15
0000000142cea9f6  440f59e5             mulps    xmm12, xmm5
0000000142cea9fa  410f14d9             unpcklps xmm3, xmm9
0000000142cea9fe  440f294c2430         movaps   xmmword ptr [rsp + 0x30], xmm9
0000000142ceaa04  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142ceaa09  440f58e0             addps    xmm12, xmm0
0000000142ceaa0d  440f297c2460         movaps   xmmword ptr [rsp + 0x60], xmm15
0000000142ceaa13  440f29742440         movaps   xmmword ptr [rsp + 0x40], xmm14
0000000142ceaa19  440f58e1             addps    xmm12, xmm1
0000000142ceaa1d  410f52d4             rsqrtps  xmm2, xmm12
0000000142ceaa21  410f28c4             movaps   xmm0, xmm12
0000000142ceaa25  410f59c0             mulps    xmm0, xmm8
0000000142ceaa29  0f28ca               movaps   xmm1, xmm2
0000000142ceaa2c  0f59ca               mulps    xmm1, xmm2
0000000142ceaa2f  0f59c8               mulps    xmm1, xmm0
0000000142ceaa32  440f5ce9             subps    xmm13, xmm1
0000000142ceaa36  440f59ea             mulps    xmm13, xmm2
0000000142ceaa3a  440f58ea             addps    xmm13, xmm2
0000000142ceaa3e  450f28c5             movaps   xmm8, xmm13
0000000142ceaa42  450f28d5             movaps   xmm10, xmm13
0000000142ceaa46  440f59ee             mulps    xmm13, xmm6
0000000142ceaa4a  410f28f6             movaps   xmm6, xmm14
0000000142ceaa4e  0f14f7               unpcklps xmm6, xmm7
0000000142ceaa51  440f59d5             mulps    xmm10, xmm5
0000000142ceaa55  0f28c6               movaps   xmm0, xmm6
0000000142ceaa58  440f59c4             mulps    xmm8, xmm4
0000000142ceaa5c  410f1024c0           movups   xmm4, xmmword ptr [r8 + rax*8]
0000000142ceaa61  4a0fbf442afe         movsx    rax, word ptr [rdx + r13 - 2]
0000000142ceaa67  4803c0               add      rax, rax
0000000142ceaa6a  0f14c3               unpcklps xmm0, xmm3
0000000142ceaa6d  0f15f3               unpckhps xmm6, xmm3
0000000142ceaa70  410f102cc0           movups   xmm5, xmmword ptr [r8 + rax*8]
0000000142ceaa75  4a0fbf442afc         movsx    rax, word ptr [rdx + r13 - 4]
0000000142ceaa7b  0f28cd               movaps   xmm1, xmm5
0000000142ceaa7e  4803c0               add      rax, rax
0000000142ceaa81  450f101cc0           movups   xmm11, xmmword ptr [r8 + rax*8]
0000000142ceaa86  4a0fbf442a02         movsx    rax, word ptr [rdx + r13 + 2]
0000000142ceaa8c  450f28cb             movaps   xmm9, xmm11
0000000142ceaa90  440f14cc             unpcklps xmm9, xmm4
0000000142ceaa94  4803c0               add      rax, rax
0000000142ceaa97  410f28f9             movaps   xmm7, xmm9
0000000142ceaa9b  440f15dc             unpckhps xmm11, xmm4
0000000142ceaa9f  410f140cc0           unpcklps xmm1, xmmword ptr [r8 + rax*8]
0000000142ceaaa4  410f152cc0           unpckhps xmm5, xmmword ptr [r8 + rax*8]
0000000142ceaaa9  0f14f9               unpcklps xmm7, xmm1
0000000142ceaaac  440f15c9             unpckhps xmm9, xmm1
0000000142ceaab0  0f5cf8               subps    xmm7, xmm0
0000000142ceaab3  440f5cce             subps    xmm9, xmm6
0000000142ceaab7  440f14dd             unpcklps xmm11, xmm5
0000000142ceaabb  410f28ce             movaps   xmm1, xmm14
0000000142ceaabf  410f28d1             movaps   xmm2, xmm9
0000000142ceaac3  0f154c2420           unpckhps xmm1, xmmword ptr [rsp + 0x20]
0000000142ceaac8  410f28c7             movaps   xmm0, xmm15
0000000142ceaacc  0f15442430           unpckhps xmm0, xmmword ptr [rsp + 0x30]
0000000142ceaad1  440f2835b7259000     movaps   xmm14, xmmword ptr [rip + 0x9025b7]
0000000142ceaad9  0f14c8               unpcklps xmm1, xmm0
0000000142ceaadc  0f28c7               movaps   xmm0, xmm7
0000000142ceaadf  410f59c0             mulps    xmm0, xmm8
0000000142ceaae3  440f5cd9             subps    xmm11, xmm1
0000000142ceaae7  410f59d2             mulps    xmm2, xmm10
0000000142ceaaeb  410f28cb             movaps   xmm1, xmm11
0000000142ceaaef  410f59cd             mulps    xmm1, xmm13
0000000142ceaaf3  0f58d0               addps    xmm2, xmm0
0000000142ceaaf6  0f58d1               addps    xmm2, xmm1
0000000142ceaaf9  0f28c2               movaps   xmm0, xmm2
0000000142ceaafc  410f59c0             mulps    xmm0, xmm8
0000000142ceab00  0f5cf8               subps    xmm7, xmm0
0000000142ceab03  0f28c2               movaps   xmm0, xmm2
0000000142ceab06  410f59c2             mulps    xmm0, xmm10
0000000142ceab0a  410f59d5             mulps    xmm2, xmm13
0000000142ceab0e  440f5cc8             subps    xmm9, xmm0
0000000142ceab12  0f28c7               movaps   xmm0, xmm7
0000000142ceab15  0f59c7               mulps    xmm0, xmm7
0000000142ceab18  440f5cda             subps    xmm11, xmm2
0000000142ceab1c  410f28d9             movaps   xmm3, xmm9
0000000142ceab20  410f59d9             mulps    xmm3, xmm9
0000000142ceab24  410f28cb             movaps   xmm1, xmm11
0000000142ceab28  410f59cb             mulps    xmm1, xmm11
0000000142ceab2c  0f58d8               addps    xmm3, xmm0
0000000142ceab2f  0f58d9               addps    xmm3, xmm1
0000000142ceab32  0f52d3               rsqrtps  xmm2, xmm3
0000000142ceab35  0f28c3               movaps   xmm0, xmm3
0000000142ceab38  410f59c6             mulps    xmm0, xmm14
0000000142ceab3c  0f28ca               movaps   xmm1, xmm2
0000000142ceab3f  0f59ca               mulps    xmm1, xmm2
0000000142ceab42  0f59c8               mulps    xmm1, xmm0
0000000142ceab45  0f280574259000       movaps   xmm0, xmmword ptr [rip + 0x902574]
0000000142ceab4c  440f5cf1             subps    xmm14, xmm1
0000000142ceab50  440f59f2             mulps    xmm14, xmm2
0000000142ceab54  440f58f2             addps    xmm14, xmm2
0000000142ceab58  0f28d0               movaps   xmm2, xmm0
0000000142ceab5b  0fc2d301             cmpltps  xmm2, xmm3
0000000142ceab5f  410fc2c401           cmpltps  xmm0, xmm12
0000000142ceab64  0f54d0               andps    xmm2, xmm0
0000000142ceab67  0f28da               movaps   xmm3, xmm2
0000000142ceab6a  0f28f2               movaps   xmm6, xmm2
0000000142ceab6d  410f54dd             andps    xmm3, xmm13
0000000142ceab71  410f28e6             movaps   xmm4, xmm14
0000000142ceab75  450f28ee             movaps   xmm13, xmm14
0000000142ceab79  0f59e7               mulps    xmm4, xmm7
0000000142ceab7c  450f59e9             mulps    xmm13, xmm9
0000000142ceab80  0f28ca               movaps   xmm1, xmm2
0000000142ceab83  0f550d96013800       andnps   xmm1, xmmword ptr [rip + 0x380196]
0000000142ceab8a  0f28c2               movaps   xmm0, xmm2
0000000142ceab8d  0f28ea               movaps   xmm5, xmm2
0000000142ceab90  450f59f3             mulps    xmm14, xmm11
0000000142ceab94  0f54e2               andps    xmm4, xmm2
0000000142ceab97  410f54f0             andps    xmm6, xmm8
0000000142ceab9b  440f28055d9e2900     movaps   xmm8, xmmword ptr [rip + 0x299e5d]
0000000142ceaba3  0f56f1               orps     xmm6, xmm1
0000000142ceaba6  410f55c0             andnps   xmm0, xmm8
0000000142ceabaa  440f54ea             andps    xmm13, xmm2
0000000142ceabae  440f54f2             andps    xmm14, xmm2
0000000142ceabb2  0f56d8               orps     xmm3, xmm0
0000000142ceabb5  440f56f0             orps     xmm14, xmm0
0000000142ceabb9  0f56e0               orps     xmm4, xmm0
0000000142ceabbc  440f56e9             orps     xmm13, xmm1
0000000142ceabc0  440f293424           movaps   xmmword ptr [rsp], xmm14
0000000142ceabc5  410f54ea             andps    xmm5, xmm10
0000000142ceabc9  440f28ce             movaps   xmm9, xmm6
0000000142ceabcd  0f56e8               orps     xmm5, xmm0
0000000142ceabd0  0f28fe               movaps   xmm7, xmm6
0000000142ceabd3  0f28c3               movaps   xmm0, xmm3
0000000142ceabd6  440f14cd             unpcklps xmm9, xmm5
0000000142ceabda  410f14c0             unpcklps xmm0, xmm8
0000000142ceabde  0f28cb               movaps   xmm1, xmm3
0000000142ceabe1  410f28d1             movaps   xmm2, xmm9
0000000142ceabe5  0f15fd               unpckhps xmm7, xmm5
0000000142ceabe8  0fc6d044             shufps   xmm2, xmm0, 0x44
0000000142ceabec  410f15c8             unpckhps xmm1, xmm8
0000000142ceabf0  440f282424           movaps   xmm12, xmmword ptr [rsp]
0000000142ceabf5  440f28ff             movaps   xmm15, xmm7
0000000142ceabf9  440fc6c8ee           shufps   xmm9, xmm0, 0xee
0000000142ceabfe  440f28dc             movaps   xmm11, xmm4
0000000142ceac02  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ceac06  0fc6f9ee             shufps   xmm7, xmm1, 0xee
0000000142ceac0a  0f59c6               mulps    xmm0, xmm6
0000000142ceac0d  440fc6f944           shufps   xmm15, xmm1, 0x44
0000000142ceac12  0f28cc               movaps   xmm1, xmm4
0000000142ceac15  0f59cb               mulps    xmm1, xmm3
0000000142ceac18  420f11540e20         movups   xmmword ptr [rsi + r9 + 0x20], xmm2
0000000142ceac1e  0f29942480000000     movaps   xmmword ptr [rsp + 0x80], xmm2
0000000142ceac26  450f14dd             unpcklps xmm11, xmm13
0000000142ceac2a  0f5cc8               subps    xmm1, xmm0
0000000142ceac2d  440f294c2450         movaps   xmmword ptr [rsp + 0x50], xmm9
0000000142ceac33  410f28c5             movaps   xmm0, xmm13
0000000142ceac37  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000142ceac3c  0f59c3               mulps    xmm0, xmm3
0000000142ceac3f  450f28ce             movaps   xmm9, xmm14
0000000142ceac43  0f281c24             movaps   xmm3, xmmword ptr [rsp]
0000000142ceac47  440f28f4             movaps   xmm14, xmm4
0000000142ceac4b  0f59dd               mulps    xmm3, xmm5
0000000142ceac4e  0f59e5               mulps    xmm4, xmm5
0000000142ceac51  450f15f5             unpckhps xmm14, xmm13
0000000142ceac55  0f5cd8               subps    xmm3, xmm0
0000000142ceac58  440f59ee             mulps    xmm13, xmm6
0000000142ceac5c  450f14c8             unpcklps xmm9, xmm8
0000000142ceac60  410f28f3             movaps   xmm6, xmm11
0000000142ceac64  410fc6f144           shufps   xmm6, xmm9, 0x44
0000000142ceac69  420f11340e           movups   xmmword ptr [rsi + r9], xmm6
0000000142ceac6e  440f28d3             movaps   xmm10, xmm3
0000000142ceac72  450f15e0             unpckhps xmm12, xmm8
0000000142ceac76  0f15d9               unpckhps xmm3, xmm1
0000000142ceac79  440f5cec             subps    xmm13, xmm4
0000000142ceac7d  440f14d1             unpcklps xmm10, xmm1
0000000142ceac81  0f291c24             movaps   xmmword ptr [rsp], xmm3
0000000142ceac85  410f28e2             movaps   xmm4, xmm10
0000000142ceac89  410f28fd             movaps   xmm7, xmm13
0000000142ceac8d  450f15e8             unpckhps xmm13, xmm8
0000000142ceac91  410f14f8             unpcklps xmm7, xmm8
0000000142ceac95  440f28842480000000   movaps   xmm8, xmmword ptr [rsp + 0x80]
0000000142ceac9e  0fc6e744             shufps   xmm4, xmm7, 0x44
0000000142ceaca2  420f11640e10         movups   xmmword ptr [rsi + r9 + 0x10], xmm4
0000000142ceaca8  420f101416           movups   xmm2, xmmword ptr [rsi + r10]
0000000142ceacad  420f105c1610         movups   xmm3, xmmword ptr [rsi + r10 + 0x10]
0000000142ceacb3  0f28ca               movaps   xmm1, xmm2
0000000142ceacb6  420f106c1620         movups   xmm5, xmmword ptr [rsi + r10 + 0x20]
0000000142ceacbc  0f28c2               movaps   xmm0, xmm2
0000000142ceacbf  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ceacc3  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ceacc7  0f59c6               mulps    xmm0, xmm6
0000000142ceacca  0f59cc               mulps    xmm1, xmm4
0000000142ceaccd  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ceacd1  410f59d0             mulps    xmm2, xmm8
0000000142ceacd5  0f58c8               addps    xmm1, xmm0
0000000142ceacd8  0f28c3               movaps   xmm0, xmm3
0000000142ceacdb  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceacdf  0f59c6               mulps    xmm0, xmm6
0000000142ceace2  0f58ca               addps    xmm1, xmm2
0000000142ceace5  0f28d3               movaps   xmm2, xmm3
0000000142ceace8  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceacec  0f59d4               mulps    xmm2, xmm4
0000000142ceacef  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceacf3  420f110c0e           movups   xmmword ptr [rsi + r9], xmm1
0000000142ceacf8  0f28cd               movaps   xmm1, xmm5
0000000142ceacfb  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142ceacff  0f58d0               addps    xmm2, xmm0
0000000142cead02  0f59cc               mulps    xmm1, xmm4
0000000142cead05  0f28c5               movaps   xmm0, xmm5
0000000142cead08  410f59d8             mulps    xmm3, xmm8
0000000142cead0c  0fc6c500             shufps   xmm0, xmm5, 0
0000000142cead10  0f59c6               mulps    xmm0, xmm6
0000000142cead13  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142cead17  0f58d3               addps    xmm2, xmm3
0000000142cead1a  410f59e8             mulps    xmm5, xmm8
0000000142cead1e  0f58c8               addps    xmm1, xmm0
0000000142cead21  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142cead26  420f11540e10         movups   xmmword ptr [rsi + r9 + 0x10], xmm2
0000000142cead2c  0f58cd               addps    xmm1, xmm5
0000000142cead2f  420f114c0e20         movups   xmmword ptr [rsi + r9 + 0x20], xmm1
0000000142cead35  420f11440e30         movups   xmmword ptr [rsi + r9 + 0x30], xmm0
0000000142cead3b  4c8b442410           mov      r8, qword ptr [rsp + 0x10]
0000000142cead40  410f28f6             movaps   xmm6, xmm14
0000000142cead44  440fc6d7ee           shufps   xmm10, xmm7, 0xee
0000000142cead49  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000142cead4e  460f11540e50         movups   xmmword ptr [rsi + r9 + 0x50], xmm10
0000000142cead54  420f117c0e60         movups   xmmword ptr [rsi + r9 + 0x60], xmm7
0000000142cead5a  450fc6d9ee           shufps   xmm11, xmm9, 0xee
0000000142cead5f  460f115c0e40         movups   xmmword ptr [rsi + r9 + 0x40], xmm11
0000000142cead65  420f10541640         movups   xmm2, xmmword ptr [rsi + r10 + 0x40]
0000000142cead6b  420f105c1650         movups   xmm3, xmmword ptr [rsi + r10 + 0x50]
0000000142cead71  0f28ca               movaps   xmm1, xmm2
0000000142cead74  420f10641660         movups   xmm4, xmmword ptr [rsi + r10 + 0x60]
0000000142cead7a  0f28c2               movaps   xmm0, xmm2
0000000142cead7d  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cead81  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cead85  410f59ca             mulps    xmm1, xmm10
0000000142cead89  410f59c3             mulps    xmm0, xmm11
0000000142cead8d  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cead91  0f59d7               mulps    xmm2, xmm7
0000000142cead94  0f58c8               addps    xmm1, xmm0
0000000142cead97  410fc6f444           shufps   xmm6, xmm12, 0x44
0000000142cead9c  0f28c3               movaps   xmm0, xmm3
0000000142cead9f  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceada3  410f59c3             mulps    xmm0, xmm11
0000000142ceada7  0f58ca               addps    xmm1, xmm2
0000000142ceadaa  0f28d3               movaps   xmm2, xmm3
0000000142ceadad  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceadb1  410f59d2             mulps    xmm2, xmm10
0000000142ceadb5  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceadb9  420f114c0e40         movups   xmmword ptr [rsi + r9 + 0x40], xmm1
0000000142ceadbf  0f28cc               movaps   xmm1, xmm4
0000000142ceadc2  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142ceadc6  0f58d0               addps    xmm2, xmm0
0000000142ceadc9  410f59ca             mulps    xmm1, xmm10
0000000142ceadcd  440f281424           movaps   xmm10, xmmword ptr [rsp]
0000000142ceadd2  0f28c4               movaps   xmm0, xmm4
0000000142ceadd5  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ceadd9  410f59c3             mulps    xmm0, xmm11
0000000142ceaddd  0f59df               mulps    xmm3, xmm7
0000000142ceade0  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ceade4  0f58c8               addps    xmm1, xmm0
0000000142ceade7  0f59e7               mulps    xmm4, xmm7
0000000142ceadea  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000142ceadef  0f58d3               addps    xmm2, xmm3
0000000142ceadf2  0f58cc               addps    xmm1, xmm4
0000000142ceadf5  410f28e2             movaps   xmm4, xmm10
0000000142ceadf9  410fc6e544           shufps   xmm4, xmm13, 0x44
0000000142ceadfe  420f11540e50         movups   xmmword ptr [rsi + r9 + 0x50], xmm2
0000000142ceae04  420f114c0e60         movups   xmmword ptr [rsi + r9 + 0x60], xmm1
0000000142ceae0a  420f11440e70         movups   xmmword ptr [rsi + r9 + 0x70], xmm0
0000000142ceae10  430f117408c0         movups   xmmword ptr [r8 + r9 - 0x40], xmm6
0000000142ceae16  420f11a40e90000000   movups   xmmword ptr [rsi + r9 + 0x90], xmm4
0000000142ceae1f  460f11bc0ea0000000   movups   xmmword ptr [rsi + r9 + 0xa0], xmm15
0000000142ceae28  420f10941680000000   movups   xmm2, xmmword ptr [rsi + r10 + 0x80]
0000000142ceae31  420f109c1690000000   movups   xmm3, xmmword ptr [rsi + r10 + 0x90]
0000000142ceae3a  0f28ca               movaps   xmm1, xmm2
0000000142ceae3d  420f10ac16a0000000   movups   xmm5, xmmword ptr [rsi + r10 + 0xa0]
0000000142ceae46  0f28c2               movaps   xmm0, xmm2
0000000142ceae49  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ceae4d  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ceae51  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ceae55  410f59d7             mulps    xmm2, xmm15
0000000142ceae59  0f59cc               mulps    xmm1, xmm4
0000000142ceae5c  0f59c6               mulps    xmm0, xmm6
0000000142ceae5f  0f58c8               addps    xmm1, xmm0
0000000142ceae62  0f28c3               movaps   xmm0, xmm3
0000000142ceae65  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceae69  0f59c6               mulps    xmm0, xmm6
0000000142ceae6c  0f58ca               addps    xmm1, xmm2
0000000142ceae6f  0f28d3               movaps   xmm2, xmm3
0000000142ceae72  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceae76  0f59d4               mulps    xmm2, xmm4
0000000142ceae79  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceae7d  420f118c0e80000000   movups   xmmword ptr [rsi + r9 + 0x80], xmm1
0000000142ceae86  0f28cd               movaps   xmm1, xmm5
0000000142ceae89  410f59df             mulps    xmm3, xmm15
0000000142ceae8d  0f58d0               addps    xmm2, xmm0
0000000142ceae90  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142ceae94  0f59cc               mulps    xmm1, xmm4
0000000142ceae97  0f58d3               addps    xmm2, xmm3
0000000142ceae9a  420f11940e90000000   movups   xmmword ptr [rsi + r9 + 0x90], xmm2
0000000142ceaea3  488b842480010000     mov      rax, qword ptr [rsp + 0x180]
0000000142ceaeab  0f28c5               movaps   xmm0, xmm5
0000000142ceaeae  488b942490010000     mov      rdx, qword ptr [rsp + 0x190]
0000000142ceaeb6  4883c004             add      rax, 4
0000000142ceaeba  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ceaebe  4883c240             add      rdx, 0x40
0000000142ceaec2  0f59c6               mulps    xmm0, xmm6
0000000142ceaec5  4981c000010000       add      r8, 0x100
0000000142ceaecc  4983c508             add      r13, 8
0000000142ceaed0  4983c440             add      r12, 0x40
0000000142ceaed4  450fc6f4ee           shufps   xmm14, xmm12, 0xee
0000000142ceaed9  450fc6d5ee           shufps   xmm10, xmm13, 0xee
0000000142ceaede  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ceaee2  0f58c8               addps    xmm1, xmm0
0000000142ceaee5  410f59ef             mulps    xmm5, xmm15
0000000142ceaee9  4889842480010000     mov      qword ptr [rsp + 0x180], rax
0000000142ceaef1  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ceaef6  4889942490010000     mov      qword ptr [rsp + 0x190], rdx
0000000142ceaefe  4c89442410           mov      qword ptr [rsp + 0x10], r8
0000000142ceaf03  0f58cd               addps    xmm1, xmm5
0000000142ceaf06  0f286c2470           movaps   xmm5, xmmword ptr [rsp + 0x70]
0000000142ceaf0b  420f118c0ea0000000   movups   xmmword ptr [rsi + r9 + 0xa0], xmm1
0000000142ceaf14  420f11840eb0000000   movups   xmmword ptr [rsi + r9 + 0xb0], xmm0
0000000142ceaf1d  460f11b40ec0000000   movups   xmmword ptr [rsi + r9 + 0xc0], xmm14
0000000142ceaf26  460f11940ed0000000   movups   xmmword ptr [rsi + r9 + 0xd0], xmm10
0000000142ceaf2f  420f11ac0ee0000000   movups   xmmword ptr [rsi + r9 + 0xe0], xmm5
0000000142ceaf38  420f109416c0000000   movups   xmm2, xmmword ptr [rsi + r10 + 0xc0]
0000000142ceaf41  420f109c16d0000000   movups   xmm3, xmmword ptr [rsi + r10 + 0xd0]
0000000142ceaf4a  0f28ca               movaps   xmm1, xmm2
0000000142ceaf4d  420f10a416e0000000   movups   xmm4, xmmword ptr [rsi + r10 + 0xe0]
0000000142ceaf56  0f28c2               movaps   xmm0, xmm2
0000000142ceaf59  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ceaf5d  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ceaf61  410f59c6             mulps    xmm0, xmm14
0000000142ceaf65  410f59ca             mulps    xmm1, xmm10
0000000142ceaf69  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ceaf6d  0f59d5               mulps    xmm2, xmm5
0000000142ceaf70  0f58c8               addps    xmm1, xmm0
0000000142ceaf73  0f28c3               movaps   xmm0, xmm3
0000000142ceaf76  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceaf7a  410f59c6             mulps    xmm0, xmm14
0000000142ceaf7e  0f58ca               addps    xmm1, xmm2
0000000142ceaf81  0f28d3               movaps   xmm2, xmm3
0000000142ceaf84  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceaf88  410f59d2             mulps    xmm2, xmm10
0000000142ceaf8c  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceaf90  420f118c0ec0000000   movups   xmmword ptr [rsi + r9 + 0xc0], xmm1
0000000142ceaf99  0f28cc               movaps   xmm1, xmm4
0000000142ceaf9c  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142ceafa0  0f58d0               addps    xmm2, xmm0
0000000142ceafa3  410f59ca             mulps    xmm1, xmm10
0000000142ceafa7  0f28c4               movaps   xmm0, xmm4
0000000142ceafaa  0f59dd               mulps    xmm3, xmm5
0000000142ceafad  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ceafb1  410f59c6             mulps    xmm0, xmm14
0000000142ceafb5  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ceafb9  0f58d3               addps    xmm2, xmm3
0000000142ceafbc  0f59e5               mulps    xmm4, xmm5
0000000142ceafbf  0f58c8               addps    xmm1, xmm0
0000000142ceafc2  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142ceafc7  420f11940ed0000000   movups   xmmword ptr [rsi + r9 + 0xd0], xmm2
0000000142ceafd0  0f58cc               addps    xmm1, xmm4
0000000142ceafd3  420f118c0ee0000000   movups   xmmword ptr [rsi + r9 + 0xe0], xmm1
0000000142ceafdc  420f11840ef0000000   movups   xmmword ptr [rsi + r9 + 0xf0], xmm0
0000000142ceafe5  4881c600010000       add      rsi, 0x100
0000000142ceafec  4c8b8c2498010000     mov      r9, qword ptr [rsp + 0x198]
0000000142ceaff4  450f1143e0           movups   xmmword ptr [r11 - 0x20], xmm8
0000000142ceaff9  4983c140             add      r9, 0x40
0000000142ceaffd  440f28058b209000     movaps   xmm8, xmmword ptr [rip + 0x90208b]
0000000142ceb005  410f117bf0           movups   xmmword ptr [r11 - 0x10], xmm7
0000000142ceb00a  440f113f             movups   xmmword ptr [rdi], xmm15
0000000142ceb00e  0f116b10             movups   xmmword ptr [rbx + 0x10], xmm5
0000000142ceb012  4c898c2498010000     mov      qword ptr [rsp + 0x198], r9
0000000142ceb01a  483bc5               cmp      rax, rbp
0000000142ceb01d  0f8c4df9ffff         jl       0x142cea970
0000000142ceb023  4c8bac2488010000     mov      r13, qword ptr [rsp + 0x188]
0000000142ceb02b  33f6                 xor      esi, esi
0000000142ceb02d  41bc04000000         mov      r12d, 4
0000000142ceb033  0f280dc6992900       movaps   xmm1, xmmword ptr [rip + 0x2999c6]
0000000142ceb03a  410f105500           movups   xmm2, xmmword ptr [r13]
0000000142ceb03f  0f28c1               movaps   xmm0, xmm1
0000000142ceb042  4c8bb42438010000     mov      r14, qword ptr [rsp + 0x138]
0000000142ceb04a  4c8bac2440010000     mov      r13, qword ptr [rsp + 0x140]
0000000142ceb052  0fc2c201             cmpltps  xmm0, xmm2
0000000142ceb056  0f50c0               movmskps eax, xmm0
0000000142ceb059  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142ceb05d  83f80f               cmp      eax, 0xf
0000000142ceb060  0f8586080000         jne      0x142ceb8ec
0000000142ceb066  0fb791ea000000       movzx    edx, word ptr [rcx + 0xea]
0000000142ceb06d  448bd6               mov      r10d, esi
0000000142ceb070  663bf2               cmp      si, dx
0000000142ceb073  7d47                 jge      0x142ceb0bc
0000000142ceb075  4c8bc6               mov      r8, rsi
0000000142ceb078  4c8bce               mov      r9, rsi
0000000142ceb07b  0f1f440000           nop      dword ptr [rax + rax]
0000000142ceb080  488b8110010000       mov      rax, qword ptr [rcx + 0x110]
0000000142ceb087  4d8d4910             lea      r9, [r9 + 0x10]
0000000142ceb08b  488b9158010000       mov      rdx, qword ptr [rcx + 0x158]
0000000142ceb092  4d8d4040             lea      r8, [r8 + 0x40]
0000000142ceb096  41ffc2               inc      r10d
0000000142ceb099  410f104401f0         movups   xmm0, xmmword ptr [r9 + rax - 0x10]
0000000142ceb09f  420f114402f0         movups   xmmword ptr [rdx + r8 - 0x10], xmm0
0000000142ceb0a5  0fbf91ea000000       movsx    edx, word ptr [rcx + 0xea]
0000000142ceb0ac  443bd2               cmp      r10d, edx
0000000142ceb0af  7ccf                 jl       0x142ceb080
0000000142ceb0b1  0f280d48992900       movaps   xmm1, xmmword ptr [rip + 0x299948]
0000000142ceb0b8  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142ceb0bc  440fbf91e4000000     movsx    r10d, word ptr [rcx + 0xe4]
0000000142ceb0c4  4c0fbfc2             movsx    r8, dx
0000000142ceb0c8  453bc2               cmp      r8d, r10d
0000000142ceb0cb  7d69                 jge      0x142ceb136
0000000142ceb0cd  4d8bc8               mov      r9, r8
0000000142ceb0d0  498bd0               mov      rdx, r8
0000000142ceb0d3  49c1e106             shl      r9, 6
0000000142ceb0d7  48c1e204             shl      rdx, 4
0000000142ceb0db  0f1f440000           nop      dword ptr [rax + rax]
0000000142ceb0e0  488b8110010000       mov      rax, qword ptr [rcx + 0x110]
0000000142ceb0e7  0f28c2               movaps   xmm0, xmm2
0000000142ceb0ea  0f280d2ffc3700       movaps   xmm1, xmmword ptr [rip + 0x37fc2f]
0000000142ceb0f1  41ffc0               inc      r8d
0000000142ceb0f4  0f5cca               subps    xmm1, xmm2
0000000142ceb0f7  0f590c02             mulps    xmm1, xmmword ptr [rdx + rax]
0000000142ceb0fb  488b8148010000       mov      rax, qword ptr [rcx + 0x148]
0000000142ceb102  0f590402             mulps    xmm0, xmmword ptr [rdx + rax]
0000000142ceb106  4883c210             add      rdx, 0x10
0000000142ceb10a  488b8158010000       mov      rax, qword ptr [rcx + 0x158]
0000000142ceb111  0f58c8               addps    xmm1, xmm0
0000000142ceb114  420f114c0830         movups   xmmword ptr [rax + r9 + 0x30], xmm1
0000000142ceb11a  4983c140             add      r9, 0x40
0000000142ceb11e  440fbf91e4000000     movsx    r10d, word ptr [rcx + 0xe4]
0000000142ceb126  453bc2               cmp      r8d, r10d
0000000142ceb129  7cb5                 jl       0x142ceb0e0
0000000142ceb12b  0f280dce982900       movaps   xmm1, xmmword ptr [rip + 0x2998ce]
0000000142ceb132  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142ceb136  448bc6               mov      r8d, esi
0000000142ceb139  66413bf2             cmp      si, r10w
0000000142ceb13d  7d36                 jge      0x142ceb175
0000000142ceb13f  488bd6               mov      rdx, rsi
0000000142ceb142  488b8150010000       mov      rax, qword ptr [rcx + 0x150]
0000000142ceb149  488d5210             lea      rdx, [rdx + 0x10]
0000000142ceb14d  41ffc0               inc      r8d
0000000142ceb150  0f114c02f0           movups   xmmword ptr [rdx + rax - 0x10], xmm1
0000000142ceb155  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ceb15c  443bc0               cmp      r8d, eax
0000000142ceb15f  7d09                 jge      0x142ceb16a
0000000142ceb161  0f280d98982900       movaps   xmm1, xmmword ptr [rip + 0x299898]
0000000142ceb168  ebd8                 jmp      0x142ceb142
0000000142ceb16a  0f28058f982900       movaps   xmm0, xmmword ptr [rip + 0x29988f]
0000000142ceb171  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ceb175  8bde                 mov      ebx, esi
0000000142ceb177  663bb1e8000000       cmp      si, word ptr [rcx + 0xe8]
0000000142ceb17e  0f8dcf000000         jge      0x142ceb253
0000000142ceb184  488bfe               mov      rdi, rsi
0000000142ceb187  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ceb190  488b5170             mov      rdx, qword ptr [rcx + 0x70]
0000000142ceb194  ffc3                 inc      ebx
0000000142ceb196  4c8b8158010000       mov      r8, qword ptr [rcx + 0x158]
0000000142ceb19d  4c0fbf0c3a           movsx    r9, word ptr [rdx + rdi]
0000000142ceb1a2  4c0fbf543a02         movsx    r10, word ptr [rdx + rdi + 2]
0000000142ceb1a8  498bc1               mov      rax, r9
0000000142ceb1ab  4c0fbf5c3a04         movsx    r11, word ptr [rdx + rdi + 4]
0000000142ceb1b1  4d03c9               add      r9, r9
0000000142ceb1b4  48c1e006             shl      rax, 6
0000000142ceb1b8  4883c706             add      rdi, 6
0000000142ceb1bc  420f10440030         movups   xmm0, xmmword ptr [rax + r8 + 0x30]
0000000142ceb1c2  498bc2               mov      rax, r10
0000000142ceb1c5  48c1e006             shl      rax, 6
0000000142ceb1c9  4d03d2               add      r10, r10
0000000142ceb1cc  420f10540030         movups   xmm2, xmmword ptr [rax + r8 + 0x30]
0000000142ceb1d2  498bc3               mov      rax, r11
0000000142ceb1d5  0f5cd0               subps    xmm2, xmm0
0000000142ceb1d8  48c1e006             shl      rax, 6
0000000142ceb1dc  4d03db               add      r11, r11
0000000142ceb1df  420f104c0030         movups   xmm1, xmmword ptr [rax + r8 + 0x30]
0000000142ceb1e5  488b8150010000       mov      rax, qword ptr [rcx + 0x150]
0000000142ceb1ec  0f5cc8               subps    xmm1, xmm0
0000000142ceb1ef  0f28d9               movaps   xmm3, xmm1
0000000142ceb1f2  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142ceb1f6  0f59da               mulps    xmm3, xmm2
0000000142ceb1f9  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142ceb1fd  0f59d1               mulps    xmm2, xmm1
0000000142ceb200  0f5cda               subps    xmm3, xmm2
0000000142ceb203  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ceb207  0f28c3               movaps   xmm0, xmm3
0000000142ceb20a  420f5804c8           addps    xmm0, xmmword ptr [rax + r9*8]
0000000142ceb20f  420f1104c8           movups   xmmword ptr [rax + r9*8], xmm0
0000000142ceb214  0f28c3               movaps   xmm0, xmm3
0000000142ceb217  488b8150010000       mov      rax, qword ptr [rcx + 0x150]
0000000142ceb21e  420f5804d0           addps    xmm0, xmmword ptr [rax + r10*8]
0000000142ceb223  420f1104d0           movups   xmmword ptr [rax + r10*8], xmm0
0000000142ceb228  488b8150010000       mov      rax, qword ptr [rcx + 0x150]
0000000142ceb22f  420f581cd8           addps    xmm3, xmmword ptr [rax + r11*8]
0000000142ceb234  420f111cd8           movups   xmmword ptr [rax + r11*8], xmm3
0000000142ceb239  0fbf81e8000000       movsx    eax, word ptr [rcx + 0xe8]
0000000142ceb240  3bd8                 cmp      ebx, eax
0000000142ceb242  0f8c48ffffff         jl       0x142ceb190
0000000142ceb248  0f2805b1972900       movaps   xmm0, xmmword ptr [rip + 0x2997b1]
0000000142ceb24f  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ceb253  4885ed               test     rbp, rbp
0000000142ceb256  0f8ef3060000         jle      0x142ceb94f
0000000142ceb25c  4c8bde               mov      r11, rsi
0000000142ceb25f  bb80000000           mov      ebx, 0x80
0000000142ceb264  488bfe               mov      rdi, rsi
0000000142ceb267  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ceb270  4c8b9150010000       mov      r10, qword ptr [rcx + 0x150]
0000000142ceb277  450f28e8             movaps   xmm13, xmm8
0000000142ceb27b  4c8b8158010000       mov      r8, qword ptr [rcx + 0x158]
0000000142ceb282  488b5150             mov      rdx, qword ptr [rcx + 0x50]
0000000142ceb286  4c8b4928             mov      r9, qword ptr [rcx + 0x28]
0000000142ceb28a  410f10343a           movups   xmm6, xmmword ptr [r10 + rdi]
0000000142ceb28f  430f105c3af0         movups   xmm3, xmmword ptr [r10 + r15 - 0x10]
0000000142ceb295  0f28ee               movaps   xmm5, xmm6
0000000142ceb298  430f142c3a           unpcklps xmm5, xmmword ptr [r10 + r15]
0000000142ceb29d  0f28c3               movaps   xmm0, xmm3
0000000142ceb2a0  430f14443a10         unpcklps xmm0, xmmword ptr [r10 + r15 + 0x10]
0000000142ceb2a6  0f28e5               movaps   xmm4, xmm5
0000000142ceb2a9  430f15343a           unpckhps xmm6, xmmword ptr [r10 + r15]
0000000142ceb2ae  430f155c3a10         unpckhps xmm3, xmmword ptr [r10 + r15 + 0x10]
0000000142ceb2b4  470f107c1870         movups   xmm15, xmmword ptr [r8 + r11 + 0x70]
0000000142ceb2ba  450f104c1870         movups   xmm9, xmmword ptr [r8 + rbx + 0x70]
0000000142ceb2c0  470f10740330         movups   xmm14, xmmword ptr [r11 + r8 + 0x30]
0000000142ceb2c6  430f10bc18b0000000   movups   xmm7, xmmword ptr [r8 + r11 + 0xb0]
0000000142ceb2cf  4a0fbf0422           movsx    rax, word ptr [rdx + r12]
0000000142ceb2d4  0f14e0               unpcklps xmm4, xmm0
0000000142ceb2d7  0f15e8               unpckhps xmm5, xmm0
0000000142ceb2da  0f28c4               movaps   xmm0, xmm4
0000000142ceb2dd  0f59c4               mulps    xmm0, xmm4
0000000142ceb2e0  440f28e5             movaps   xmm12, xmm5
0000000142ceb2e4  48c1e006             shl      rax, 6
0000000142ceb2e8  0f14f3               unpcklps xmm6, xmm3
0000000142ceb2eb  440f59e5             mulps    xmm12, xmm5
0000000142ceb2ef  0f28ce               movaps   xmm1, xmm6
0000000142ceb2f2  0f59ce               mulps    xmm1, xmm6
0000000142ceb2f5  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142ceb2fb  440f58e0             addps    xmm12, xmm0
0000000142ceb2ff  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142ceb304  440f297c2450         movaps   xmmword ptr [rsp + 0x50], xmm15
0000000142ceb30a  440f29742470         movaps   xmmword ptr [rsp + 0x70], xmm14
0000000142ceb310  440f58e1             addps    xmm12, xmm1
0000000142ceb314  410f52d4             rsqrtps  xmm2, xmm12
0000000142ceb318  410f28c4             movaps   xmm0, xmm12
0000000142ceb31c  410f59c0             mulps    xmm0, xmm8
0000000142ceb320  0f28ca               movaps   xmm1, xmm2
0000000142ceb323  0f59ca               mulps    xmm1, xmm2
0000000142ceb326  0f59c8               mulps    xmm1, xmm0
0000000142ceb329  440f5ce9             subps    xmm13, xmm1
0000000142ceb32d  440f59ea             mulps    xmm13, xmm2
0000000142ceb331  440f58ea             addps    xmm13, xmm2
0000000142ceb335  410f28d7             movaps   xmm2, xmm15
0000000142ceb339  410f14d1             unpcklps xmm2, xmm9
0000000142ceb33d  450f28d5             movaps   xmm10, xmm13
0000000142ceb341  450f28c5             movaps   xmm8, xmm13
0000000142ceb345  440f59c4             mulps    xmm8, xmm4
0000000142ceb349  410f28e6             movaps   xmm4, xmm14
0000000142ceb34d  0f14e7               unpcklps xmm4, xmm7
0000000142ceb350  440f59ee             mulps    xmm13, xmm6
0000000142ceb354  0f28c4               movaps   xmm0, xmm4
0000000142ceb357  0f14c2               unpcklps xmm0, xmm2
0000000142ceb35a  440f59d5             mulps    xmm10, xmm5
0000000142ceb35e  420f106c0030         movups   xmm5, xmmword ptr [rax + r8 + 0x30]
0000000142ceb364  4a0fbf4422fe         movsx    rax, word ptr [rdx + r12 - 2]
0000000142ceb36a  48c1e006             shl      rax, 6
0000000142ceb36e  0f15e2               unpckhps xmm4, xmm2
0000000142ceb371  420f10740030         movups   xmm6, xmmword ptr [rax + r8 + 0x30]
0000000142ceb377  4a0fbf4422fc         movsx    rax, word ptr [rdx + r12 - 4]
0000000142ceb37d  0f28ce               movaps   xmm1, xmm6
0000000142ceb380  48c1e006             shl      rax, 6
0000000142ceb384  460f105c0030         movups   xmm11, xmmword ptr [rax + r8 + 0x30]
0000000142ceb38a  4a0fbf442202         movsx    rax, word ptr [rdx + r12 + 2]
0000000142ceb390  450f28cb             movaps   xmm9, xmm11
0000000142ceb394  440f14cd             unpcklps xmm9, xmm5
0000000142ceb398  410f28f9             movaps   xmm7, xmm9
0000000142ceb39c  48c1e006             shl      rax, 6
0000000142ceb3a0  440f15dd             unpckhps xmm11, xmm5
0000000142ceb3a4  420f144c0030         unpcklps xmm1, xmmword ptr [rax + r8 + 0x30]
0000000142ceb3aa  420f15740030         unpckhps xmm6, xmmword ptr [rax + r8 + 0x30]
0000000142ceb3b0  0f14f9               unpcklps xmm7, xmm1
0000000142ceb3b3  440f15c9             unpckhps xmm9, xmm1
0000000142ceb3b7  0f5cf8               subps    xmm7, xmm0
0000000142ceb3ba  410f28c7             movaps   xmm0, xmm15
0000000142ceb3be  440f5ccc             subps    xmm9, xmm4
0000000142ceb3c2  0f15442420           unpckhps xmm0, xmmword ptr [rsp + 0x20]
0000000142ceb3c7  410f28ce             movaps   xmm1, xmm14
0000000142ceb3cb  0f154c2430           unpckhps xmm1, xmmword ptr [rsp + 0x30]
0000000142ceb3d0  0f14c8               unpcklps xmm1, xmm0
0000000142ceb3d3  440f2835b51c9000     movaps   xmm14, xmmword ptr [rip + 0x901cb5]
0000000142ceb3db  0f28c7               movaps   xmm0, xmm7
0000000142ceb3de  410f59c0             mulps    xmm0, xmm8
0000000142ceb3e2  410f28d1             movaps   xmm2, xmm9
0000000142ceb3e6  410f59d2             mulps    xmm2, xmm10
0000000142ceb3ea  440f14de             unpcklps xmm11, xmm6
0000000142ceb3ee  440f5cd9             subps    xmm11, xmm1
0000000142ceb3f2  0f58d0               addps    xmm2, xmm0
0000000142ceb3f5  410f28cb             movaps   xmm1, xmm11
0000000142ceb3f9  410f59cd             mulps    xmm1, xmm13
0000000142ceb3fd  0f58d1               addps    xmm2, xmm1
0000000142ceb400  0f28c2               movaps   xmm0, xmm2
0000000142ceb403  410f59c0             mulps    xmm0, xmm8
0000000142ceb407  0f5cf8               subps    xmm7, xmm0
0000000142ceb40a  0f28c2               movaps   xmm0, xmm2
0000000142ceb40d  410f59c2             mulps    xmm0, xmm10
0000000142ceb411  410f59d5             mulps    xmm2, xmm13
0000000142ceb415  440f5cc8             subps    xmm9, xmm0
0000000142ceb419  0f28c7               movaps   xmm0, xmm7
0000000142ceb41c  0f59c7               mulps    xmm0, xmm7
0000000142ceb41f  440f5cda             subps    xmm11, xmm2
0000000142ceb423  410f28d9             movaps   xmm3, xmm9
0000000142ceb427  410f59d9             mulps    xmm3, xmm9
0000000142ceb42b  410f28cb             movaps   xmm1, xmm11
0000000142ceb42f  410f59cb             mulps    xmm1, xmm11
0000000142ceb433  0f58d8               addps    xmm3, xmm0
0000000142ceb436  0f58d9               addps    xmm3, xmm1
0000000142ceb439  0f52d3               rsqrtps  xmm2, xmm3
0000000142ceb43c  0f28c3               movaps   xmm0, xmm3
0000000142ceb43f  410f59c6             mulps    xmm0, xmm14
0000000142ceb443  0f28ca               movaps   xmm1, xmm2
0000000142ceb446  0f59ca               mulps    xmm1, xmm2
0000000142ceb449  0f59c8               mulps    xmm1, xmm0
0000000142ceb44c  0f28056d1c9000       movaps   xmm0, xmmword ptr [rip + 0x901c6d]
0000000142ceb453  440f5cf1             subps    xmm14, xmm1
0000000142ceb457  440f59f2             mulps    xmm14, xmm2
0000000142ceb45b  440f58f2             addps    xmm14, xmm2
0000000142ceb45f  0f28d0               movaps   xmm2, xmm0
0000000142ceb462  410fc2c401           cmpltps  xmm0, xmm12
0000000142ceb467  0fc2d301             cmpltps  xmm2, xmm3
0000000142ceb46b  0f54d0               andps    xmm2, xmm0
0000000142ceb46e  0f28ca               movaps   xmm1, xmm2
0000000142ceb471  0f28f2               movaps   xmm6, xmm2
0000000142ceb474  0f550da5f83700       andnps   xmm1, xmmword ptr [rip + 0x37f8a5]
0000000142ceb47b  410f28e6             movaps   xmm4, xmm14
0000000142ceb47f  450f28e6             movaps   xmm12, xmm14
0000000142ceb483  0f59e7               mulps    xmm4, xmm7
0000000142ceb486  450f59f3             mulps    xmm14, xmm11
0000000142ceb48a  0f28c2               movaps   xmm0, xmm2
0000000142ceb48d  0f550424             andnps   xmm0, xmmword ptr [rsp]
0000000142ceb491  0f28da               movaps   xmm3, xmm2
0000000142ceb494  450f59e1             mulps    xmm12, xmm9
0000000142ceb498  0f28ea               movaps   xmm5, xmm2
0000000142ceb49b  440f280c24           movaps   xmm9, xmmword ptr [rsp]
0000000142ceb4a0  0f54e2               andps    xmm4, xmm2
0000000142ceb4a3  440f54f2             andps    xmm14, xmm2
0000000142ceb4a7  0f56e0               orps     xmm4, xmm0
0000000142ceb4aa  440f56f0             orps     xmm14, xmm0
0000000142ceb4ae  410f54f0             andps    xmm6, xmm8
0000000142ceb4b2  0f56f1               orps     xmm6, xmm1
0000000142ceb4b5  440f29742410         movaps   xmmword ptr [rsp + 0x10], xmm14
0000000142ceb4bb  440f54e2             andps    xmm12, xmm2
0000000142ceb4bf  410f54dd             andps    xmm3, xmm13
0000000142ceb4c3  0f56d8               orps     xmm3, xmm0
0000000142ceb4c6  440f56e1             orps     xmm12, xmm1
0000000142ceb4ca  410f54ea             andps    xmm5, xmm10
0000000142ceb4ce  0f28fe               movaps   xmm7, xmm6
0000000142ceb4d1  0f56e8               orps     xmm5, xmm0
0000000142ceb4d4  0f28d6               movaps   xmm2, xmm6
0000000142ceb4d7  0f14fd               unpcklps xmm7, xmm5
0000000142ceb4da  0f28c3               movaps   xmm0, xmm3
0000000142ceb4dd  410f14c1             unpcklps xmm0, xmm9
0000000142ceb4e1  440f28ff             movaps   xmm15, xmm7
0000000142ceb4e5  0f15d5               unpckhps xmm2, xmm5
0000000142ceb4e8  0f28cb               movaps   xmm1, xmm3
0000000142ceb4eb  0fc6f8ee             shufps   xmm7, xmm0, 0xee
0000000142ceb4ef  440f28f2             movaps   xmm14, xmm2
0000000142ceb4f3  410f15c9             unpckhps xmm1, xmm9
0000000142ceb4f7  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000142ceb4fc  440fc6f844           shufps   xmm15, xmm0, 0x44
0000000142ceb501  440fc6f144           shufps   xmm14, xmm1, 0x44
0000000142ceb506  0fc6d1ee             shufps   xmm2, xmm1, 0xee
0000000142ceb50a  440f28d4             movaps   xmm10, xmm4
0000000142ceb50e  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000142ceb513  0f28cc               movaps   xmm1, xmm4
0000000142ceb516  0f28542410           movaps   xmm2, xmmword ptr [rsp + 0x10]
0000000142ceb51b  440f28ec             movaps   xmm13, xmm4
0000000142ceb51f  0f59cb               mulps    xmm1, xmm3
0000000142ceb522  0f28c2               movaps   xmm0, xmm2
0000000142ceb525  0f59c6               mulps    xmm0, xmm6
0000000142ceb528  440f28c2             movaps   xmm8, xmm2
0000000142ceb52c  440f28da             movaps   xmm11, xmm2
0000000142ceb530  470f117c0320         movups   xmmword ptr [r11 + r8 + 0x20], xmm15
0000000142ceb536  0f59d5               mulps    xmm2, xmm5
0000000142ceb539  0f5cc8               subps    xmm1, xmm0
0000000142ceb53c  0f59e5               mulps    xmm4, xmm5
0000000142ceb53f  450f14d4             unpcklps xmm10, xmm12
0000000142ceb543  410f28c4             movaps   xmm0, xmm12
0000000142ceb547  0f59c3               mulps    xmm0, xmm3
0000000142ceb54a  450f14c1             unpcklps xmm8, xmm9
0000000142ceb54e  450f15ec             unpckhps xmm13, xmm12
0000000142ceb552  440f59e6             mulps    xmm12, xmm6
0000000142ceb556  410f28f2             movaps   xmm6, xmm10
0000000142ceb55a  0f5cd0               subps    xmm2, xmm0
0000000142ceb55d  410fc6f044           shufps   xmm6, xmm8, 0x44
0000000142ceb562  430f113403           movups   xmmword ptr [r11 + r8], xmm6
0000000142ceb567  450f15d9             unpckhps xmm11, xmm9
0000000142ceb56b  440f5ce4             subps    xmm12, xmm4
0000000142ceb56f  450fc6d0ee           shufps   xmm10, xmm8, 0xee
0000000142ceb574  440f28ca             movaps   xmm9, xmm2
0000000142ceb578  0f15d1               unpckhps xmm2, xmm1
0000000142ceb57b  440f14c9             unpcklps xmm9, xmm1
0000000142ceb57f  0f29542410           movaps   xmmword ptr [rsp + 0x10], xmm2
0000000142ceb584  410f28e1             movaps   xmm4, xmm9
0000000142ceb588  410f28fc             movaps   xmm7, xmm12
0000000142ceb58c  440f152424           unpckhps xmm12, xmmword ptr [rsp]
0000000142ceb591  0f143c24             unpcklps xmm7, xmmword ptr [rsp]
0000000142ceb595  0fc6e744             shufps   xmm4, xmm7, 0x44
0000000142ceb599  430f11640310         movups   xmmword ptr [r11 + r8 + 0x10], xmm4
0000000142ceb59f  430f10140b           movups   xmm2, xmmword ptr [r11 + r9]
0000000142ceb5a4  430f105c0b10         movups   xmm3, xmmword ptr [r11 + r9 + 0x10]
0000000142ceb5aa  0f28ca               movaps   xmm1, xmm2
0000000142ceb5ad  430f106c0b20         movups   xmm5, xmmword ptr [r11 + r9 + 0x20]
0000000142ceb5b3  0f28c2               movaps   xmm0, xmm2
0000000142ceb5b6  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ceb5ba  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ceb5be  0f59c6               mulps    xmm0, xmm6
0000000142ceb5c1  0f59cc               mulps    xmm1, xmm4
0000000142ceb5c4  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ceb5c8  410f59d7             mulps    xmm2, xmm15
0000000142ceb5cc  0f58c8               addps    xmm1, xmm0
0000000142ceb5cf  440fc6cfee           shufps   xmm9, xmm7, 0xee
0000000142ceb5d4  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000142ceb5d9  0f28c3               movaps   xmm0, xmm3
0000000142ceb5dc  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceb5e0  0f59c6               mulps    xmm0, xmm6
0000000142ceb5e3  0f58ca               addps    xmm1, xmm2
0000000142ceb5e6  0f28d3               movaps   xmm2, xmm3
0000000142ceb5e9  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceb5ed  0f59d4               mulps    xmm2, xmm4
0000000142ceb5f0  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceb5f4  430f110c03           movups   xmmword ptr [r11 + r8], xmm1
0000000142ceb5f9  0f28cd               movaps   xmm1, xmm5
0000000142ceb5fc  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142ceb600  0f58d0               addps    xmm2, xmm0
0000000142ceb603  0f59cc               mulps    xmm1, xmm4
0000000142ceb606  0f28c5               movaps   xmm0, xmm5
0000000142ceb609  410f59df             mulps    xmm3, xmm15
0000000142ceb60d  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ceb611  0f59c6               mulps    xmm0, xmm6
0000000142ceb614  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ceb618  0f58d3               addps    xmm2, xmm3
0000000142ceb61b  410f59ef             mulps    xmm5, xmm15
0000000142ceb61f  0f58c8               addps    xmm1, xmm0
0000000142ceb622  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142ceb627  430f11540310         movups   xmmword ptr [r11 + r8 + 0x10], xmm2
0000000142ceb62d  0f58cd               addps    xmm1, xmm5
0000000142ceb630  430f114c0320         movups   xmmword ptr [r11 + r8 + 0x20], xmm1
0000000142ceb636  430f11440330         movups   xmmword ptr [r11 + r8 + 0x30], xmm0
0000000142ceb63c  470f11540340         movups   xmmword ptr [r11 + r8 + 0x40], xmm10
0000000142ceb642  470f114c0350         movups   xmmword ptr [r11 + r8 + 0x50], xmm9
0000000142ceb648  430f117c0360         movups   xmmword ptr [r11 + r8 + 0x60], xmm7
0000000142ceb64e  430f10540b40         movups   xmm2, xmmword ptr [r11 + r9 + 0x40]
0000000142ceb654  410f28f5             movaps   xmm6, xmm13
0000000142ceb658  430f105c0b50         movups   xmm3, xmmword ptr [r11 + r9 + 0x50]
0000000142ceb65e  0f28ca               movaps   xmm1, xmm2
0000000142ceb661  430f10640b60         movups   xmm4, xmmword ptr [r11 + r9 + 0x60]
0000000142ceb667  0f28c2               movaps   xmm0, xmm2
0000000142ceb66a  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ceb66e  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ceb672  440f28442410         movaps   xmm8, xmmword ptr [rsp + 0x10]
0000000142ceb678  410f59c9             mulps    xmm1, xmm9
0000000142ceb67c  410f59c2             mulps    xmm0, xmm10
0000000142ceb680  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ceb684  0f59d7               mulps    xmm2, xmm7
0000000142ceb687  0f58c8               addps    xmm1, xmm0
0000000142ceb68a  410fc6f344           shufps   xmm6, xmm11, 0x44
0000000142ceb68f  0f28c3               movaps   xmm0, xmm3
0000000142ceb692  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceb696  410f59c2             mulps    xmm0, xmm10
0000000142ceb69a  0f58ca               addps    xmm1, xmm2
0000000142ceb69d  0f28d3               movaps   xmm2, xmm3
0000000142ceb6a0  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceb6a4  410f59d1             mulps    xmm2, xmm9
0000000142ceb6a8  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceb6ac  430f114c0340         movups   xmmword ptr [r11 + r8 + 0x40], xmm1
0000000142ceb6b2  0f28cc               movaps   xmm1, xmm4
0000000142ceb6b5  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142ceb6b9  0f58d0               addps    xmm2, xmm0
0000000142ceb6bc  410f59c9             mulps    xmm1, xmm9
0000000142ceb6c0  0f28c4               movaps   xmm0, xmm4
0000000142ceb6c3  0f59df               mulps    xmm3, xmm7
0000000142ceb6c6  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ceb6ca  410f59c2             mulps    xmm0, xmm10
0000000142ceb6ce  0f58d3               addps    xmm2, xmm3
0000000142ceb6d1  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ceb6d5  0f59e7               mulps    xmm4, xmm7
0000000142ceb6d8  0f58c8               addps    xmm1, xmm0
0000000142ceb6db  0f28442450           movaps   xmm0, xmmword ptr [rsp + 0x50]
0000000142ceb6e0  430f11540350         movups   xmmword ptr [r11 + r8 + 0x50], xmm2
0000000142ceb6e6  0f58cc               addps    xmm1, xmm4
0000000142ceb6e9  410f28e0             movaps   xmm4, xmm8
0000000142ceb6ed  410fc6e444           shufps   xmm4, xmm12, 0x44
0000000142ceb6f2  430f114c0360         movups   xmmword ptr [r11 + r8 + 0x60], xmm1
0000000142ceb6f8  430f11440370         movups   xmmword ptr [r11 + r8 + 0x70], xmm0
0000000142ceb6fe  430f11b41880000000   movups   xmmword ptr [r8 + r11 + 0x80], xmm6
0000000142ceb707  430f11a40390000000   movups   xmmword ptr [r11 + r8 + 0x90], xmm4
0000000142ceb710  470f11b403a0000000   movups   xmmword ptr [r11 + r8 + 0xa0], xmm14
0000000142ceb719  430f10941980000000   movups   xmm2, xmmword ptr [r9 + r11 + 0x80]
0000000142ceb722  430f109c0b90000000   movups   xmm3, xmmword ptr [r11 + r9 + 0x90]
0000000142ceb72b  0f28ca               movaps   xmm1, xmm2
0000000142ceb72e  430f10ac0ba0000000   movups   xmm5, xmmword ptr [r11 + r9 + 0xa0]
0000000142ceb737  0f28c2               movaps   xmm0, xmm2
0000000142ceb73a  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ceb73e  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ceb742  0f59cc               mulps    xmm1, xmm4
0000000142ceb745  0f59c6               mulps    xmm0, xmm6
0000000142ceb748  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ceb74c  410f59d6             mulps    xmm2, xmm14
0000000142ceb750  0f58c8               addps    xmm1, xmm0
0000000142ceb753  0f28c3               movaps   xmm0, xmm3
0000000142ceb756  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceb75a  0f59c6               mulps    xmm0, xmm6
0000000142ceb75d  0f58ca               addps    xmm1, xmm2
0000000142ceb760  0f28d3               movaps   xmm2, xmm3
0000000142ceb763  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceb767  0f59d4               mulps    xmm2, xmm4
0000000142ceb76a  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceb76e  430f118c1880000000   movups   xmmword ptr [r8 + r11 + 0x80], xmm1
0000000142ceb777  0f28cd               movaps   xmm1, xmm5
0000000142ceb77a  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142ceb77e  0f58d0               addps    xmm2, xmm0
0000000142ceb781  0f59cc               mulps    xmm1, xmm4
0000000142ceb784  0f28c5               movaps   xmm0, xmm5
0000000142ceb787  410f59de             mulps    xmm3, xmm14
0000000142ceb78b  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ceb78f  0f59c6               mulps    xmm0, xmm6
0000000142ceb792  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ceb796  0f58d3               addps    xmm2, xmm3
0000000142ceb799  410f59ee             mulps    xmm5, xmm14
0000000142ceb79d  0f58c8               addps    xmm1, xmm0
0000000142ceb7a0  430f11940390000000   movups   xmmword ptr [r11 + r8 + 0x90], xmm2
0000000142ceb7a9  0f58cd               addps    xmm1, xmm5
0000000142ceb7ac  0f286c2440           movaps   xmm5, xmmword ptr [rsp + 0x40]
0000000142ceb7b1  4883c604             add      rsi, 4
0000000142ceb7b5  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142ceb7ba  4983c408             add      r12, 8
0000000142ceb7be  430f118c03a0000000   movups   xmmword ptr [r11 + r8 + 0xa0], xmm1
0000000142ceb7c7  4881c300010000       add      rbx, 0x100
0000000142ceb7ce  430f118403b0000000   movups   xmmword ptr [r11 + r8 + 0xb0], xmm0
0000000142ceb7d7  4883c740             add      rdi, 0x40
0000000142ceb7db  430f11ac03e0000000   movups   xmmword ptr [r11 + r8 + 0xe0], xmm5
0000000142ceb7e4  450fc6ebee           shufps   xmm13, xmm11, 0xee
0000000142ceb7e9  470f11ac18c0000000   movups   xmmword ptr [r8 + r11 + 0xc0], xmm13
0000000142ceb7f2  450fc6c4ee           shufps   xmm8, xmm12, 0xee
0000000142ceb7f7  470f118403d0000000   movups   xmmword ptr [r11 + r8 + 0xd0], xmm8
0000000142ceb800  430f109419c0000000   movups   xmm2, xmmword ptr [r9 + r11 + 0xc0]
0000000142ceb809  430f109c0bd0000000   movups   xmm3, xmmword ptr [r11 + r9 + 0xd0]
0000000142ceb812  0f28ca               movaps   xmm1, xmm2
0000000142ceb815  430f10a40be0000000   movups   xmm4, xmmword ptr [r11 + r9 + 0xe0]
0000000142ceb81e  0f28c2               movaps   xmm0, xmm2
0000000142ceb821  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ceb825  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ceb829  410f59c5             mulps    xmm0, xmm13
0000000142ceb82d  410f59c8             mulps    xmm1, xmm8
0000000142ceb831  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ceb835  0f59d5               mulps    xmm2, xmm5
0000000142ceb838  0f58c8               addps    xmm1, xmm0
0000000142ceb83b  0f28c3               movaps   xmm0, xmm3
0000000142ceb83e  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ceb842  410f59c5             mulps    xmm0, xmm13
0000000142ceb846  0f58ca               addps    xmm1, xmm2
0000000142ceb849  0f28d3               movaps   xmm2, xmm3
0000000142ceb84c  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ceb850  410f59d0             mulps    xmm2, xmm8
0000000142ceb854  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ceb858  430f118c18c0000000   movups   xmmword ptr [r8 + r11 + 0xc0], xmm1
0000000142ceb861  0f28cc               movaps   xmm1, xmm4
0000000142ceb864  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142ceb868  0f58d0               addps    xmm2, xmm0
0000000142ceb86b  410f59c8             mulps    xmm1, xmm8
0000000142ceb86f  0f28c4               movaps   xmm0, xmm4
0000000142ceb872  0f59dd               mulps    xmm3, xmm5
0000000142ceb875  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ceb879  410f59c5             mulps    xmm0, xmm13
0000000142ceb87d  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ceb881  0f58d3               addps    xmm2, xmm3
0000000142ceb884  0f59e5               mulps    xmm4, xmm5
0000000142ceb887  0f58c8               addps    xmm1, xmm0
0000000142ceb88a  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ceb88f  430f119403d0000000   movups   xmmword ptr [r11 + r8 + 0xd0], xmm2
0000000142ceb898  0f58cc               addps    xmm1, xmm4
0000000142ceb89b  430f118c03e0000000   movups   xmmword ptr [r11 + r8 + 0xe0], xmm1
0000000142ceb8a4  430f118403f0000000   movups   xmmword ptr [r11 + r8 + 0xf0], xmm0
0000000142ceb8ad  4981c300010000       add      r11, 0x100
0000000142ceb8b4  470f117c3ae0         movups   xmmword ptr [r10 + r15 - 0x20], xmm15
0000000142ceb8ba  430f117c3af0         movups   xmmword ptr [r10 + r15 - 0x10], xmm7
0000000142ceb8c0  470f11343a           movups   xmmword ptr [r10 + r15], xmm14
0000000142ceb8c5  430f116c3a10         movups   xmmword ptr [r10 + r15 + 0x10], xmm5
0000000142ceb8cb  4983c740             add      r15, 0x40
0000000142ceb8cf  483bf5               cmp      rsi, rbp
0000000142ceb8d2  7d7b                 jge      0x142ceb94f
0000000142ceb8d4  0f280525912900       movaps   xmm0, xmmword ptr [rip + 0x299125]
0000000142ceb8db  440f2805ad179000     movaps   xmm8, xmmword ptr [rip + 0x9017ad]
0000000142ceb8e3  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ceb8e7  e984f9ffff           jmp      0x142ceb270
0000000142ceb8ec  663bb1e4000000       cmp      si, word ptr [rcx + 0xe4]
0000000142ceb8f3  7d5a                 jge      0x142ceb94f
0000000142ceb8f5  4c8bc6               mov      r8, rsi
0000000142ceb8f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ceb900  488b9140010000       mov      rdx, qword ptr [rcx + 0x140]
0000000142ceb907  4d8d4040             lea      r8, [r8 + 0x40]
0000000142ceb90b  488b8158010000       mov      rax, qword ptr [rcx + 0x158]
0000000142ceb912  ffc6                 inc      esi
0000000142ceb914  410f104410c0         movups   xmm0, xmmword ptr [r8 + rdx - 0x40]
0000000142ceb91a  420f114400c0         movups   xmmword ptr [rax + r8 - 0x40], xmm0
0000000142ceb920  410f104c10d0         movups   xmm1, xmmword ptr [r8 + rdx - 0x30]
0000000142ceb926  420f114c00d0         movups   xmmword ptr [rax + r8 - 0x30], xmm1
0000000142ceb92c  410f104410e0         movups   xmm0, xmmword ptr [r8 + rdx - 0x20]
0000000142ceb932  420f114400e0         movups   xmmword ptr [rax + r8 - 0x20], xmm0
0000000142ceb938  410f104c10f0         movups   xmm1, xmmword ptr [r8 + rdx - 0x10]
0000000142ceb93e  420f114c00f0         movups   xmmword ptr [rax + r8 - 0x10], xmm1
0000000142ceb944  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ceb94b  3bf0                 cmp      esi, eax
0000000142ceb94d  7cb1                 jl       0x142ceb900
0000000142ceb94f  440f28bc2490000000   movaps   xmm15, xmmword ptr [rsp + 0x90]
0000000142ceb958  440f28b424a0000000   movaps   xmm14, xmmword ptr [rsp + 0xa0]
0000000142ceb961  440f28ac24b0000000   movaps   xmm13, xmmword ptr [rsp + 0xb0]
0000000142ceb96a  440f28a424c0000000   movaps   xmm12, xmmword ptr [rsp + 0xc0]
0000000142ceb973  440f289c24d0000000   movaps   xmm11, xmmword ptr [rsp + 0xd0]
0000000142ceb97c  440f289424e0000000   movaps   xmm10, xmmword ptr [rsp + 0xe0]
0000000142ceb985  440f288c24f0000000   movaps   xmm9, xmmword ptr [rsp + 0xf0]
0000000142ceb98e  0f28bc2410010000     movaps   xmm7, xmmword ptr [rsp + 0x110]
0000000142ceb996  0f28b42420010000     movaps   xmm6, xmmword ptr [rsp + 0x120]
0000000142ceb99e  488bbc2448010000     mov      rdi, qword ptr [rsp + 0x148]
0000000142ceb9a6  440f28842400010000   movaps   xmm8, xmmword ptr [rsp + 0x100]
0000000142ceb9af  4881c450010000       add      rsp, 0x150
0000000142ceb9b6  415f                 pop      r15
0000000142ceb9b8  415c                 pop      r12
0000000142ceb9ba  5e                   pop      rsi
0000000142ceb9bb  5d                   pop      rbp
0000000142ceb9bc  5b                   pop      rbx
0000000142ceb9bd  c3                   ret      
