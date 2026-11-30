; 0x142050160..0x1420504d4 linear .pdata disassembly
0000000142050160  488bc4               mov      rax, rsp
0000000142050163  53                   push     rbx
0000000142050164  4881ec50010000       sub      rsp, 0x150
000000014205016b  f6411c01             test     byte ptr [rcx + 0x1c], 1
000000014205016f  488bda               mov      rbx, rdx
0000000142050172  48897008             mov      qword ptr [rax + 8], rsi
0000000142050176  48897810             mov      qword ptr [rax + 0x10], rdi
000000014205017a  488bf9               mov      rdi, rcx
000000014205017d  0f842a030000         je       0x1420504ad
0000000142050183  4883ba9802000000     cmp      qword ptr [rdx + 0x298], 0
000000014205018b  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142050190  440f10a2e0000000     movups   xmm12, xmmword ptr [rdx + 0xe0]
0000000142050198  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
00000001420501a0  440f10aad0000000     movups   xmm13, xmmword ptr [rdx + 0xd0]
00000001420501a8  440f29b068ffffff     movaps   xmmword ptr [rax - 0x98], xmm14
00000001420501b0  440f10b2f0000000     movups   xmm14, xmmword ptr [rdx + 0xf0]
00000001420501b8  0f84ae020000         je       0x14205046c
00000001420501be  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
00000001420501c2  488d542430           lea      rdx, [rsp + 0x30]
00000001420501c7  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
00000001420501cb  488bcb               mov      rcx, rbx
00000001420501ce  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
00000001420501d3  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
00000001420501d8  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
00000001420501dd  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
00000001420501e2  e8a9a9faff           call     0x141ffab90
00000001420501e7  f3440f105c2430       movss    xmm11, dword ptr [rsp + 0x30]
00000001420501ee  410f28cd             movaps   xmm1, xmm13
00000001420501f2  f3440f10442434       movss    xmm8, dword ptr [rsp + 0x34]
00000001420501f9  410f28db             movaps   xmm3, xmm11
00000001420501fd  f3440f104c2438       movss    xmm9, dword ptr [rsp + 0x38]
0000000142050204  410f28fb             movaps   xmm7, xmm11
0000000142050208  f3440f1054243c       movss    xmm10, dword ptr [rsp + 0x3c]
000000014205020f  410f28d5             movaps   xmm2, xmm13
0000000142050213  410fc6cdc9           shufps   xmm1, xmm13, 0xc9
0000000142050218  410f28f5             movaps   xmm6, xmm13
000000014205021c  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
0000000142050220  410f28ed             movaps   xmm5, xmm13
0000000142050224  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142050228  f3410f10f8           movss    xmm7, xmm8
000000014205022d  410fc6d5d2           shufps   xmm2, xmm13, 0xd2
0000000142050232  f3410f10d8           movss    xmm3, xmm8
0000000142050237  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
000000014205023b  410f28e4             movaps   xmm4, xmm12
000000014205023f  0f59642440           mulps    xmm4, xmmword ptr [rsp + 0x40]
0000000142050244  f3410f10f9           movss    xmm7, xmm9
0000000142050249  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
000000014205024e  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142050252  f3450f10d8           movss    xmm11, xmm8
0000000142050257  f3410f10d9           movss    xmm3, xmm9
000000014205025c  0fc6ff27             shufps   xmm7, xmm7, 0x27
0000000142050260  410fc6f5ff           shufps   xmm6, xmm13, 0xff
0000000142050265  f3410f10fa           movss    xmm7, xmm10
000000014205026a  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
000000014205026f  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142050273  f3450f10d9           movss    xmm11, xmm9
0000000142050278  0fc6ff00             shufps   xmm7, xmm7, 0
000000014205027c  f3410f10da           movss    xmm3, xmm10
0000000142050281  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142050285  0f59eb               mulps    xmm5, xmm3
0000000142050288  0f28c3               movaps   xmm0, xmm3
000000014205028b  0fc6c3d2             shufps   xmm0, xmm3, 0xd2
000000014205028f  0f59c8               mulps    xmm1, xmm0
0000000142050292  0f28c3               movaps   xmm0, xmm3
0000000142050295  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142050299  0f59d0               mulps    xmm2, xmm0
000000014205029c  0f28c7               movaps   xmm0, xmm7
000000014205029f  410f59c5             mulps    xmm0, xmm13
00000001420502a3  440f282d45a79c01     movaps   xmm13, xmmword ptr [rip + 0x19ca745]
00000001420502ab  0f5cd1               subps    xmm2, xmm1
00000001420502ae  450fc6db27           shufps   xmm11, xmm11, 0x27
00000001420502b3  0f28cd               movaps   xmm1, xmm5
00000001420502b6  0f59fe               mulps    xmm7, xmm6
00000001420502b9  0fc6cd55             shufps   xmm1, xmm5, 0x55
00000001420502bd  f3450f10da           movss    xmm11, xmm10
00000001420502c2  450fc6db39           shufps   xmm11, xmm11, 0x39
00000001420502c7  0f59de               mulps    xmm3, xmm6
00000001420502ca  0f58d8               addps    xmm3, xmm0
00000001420502cd  0f28c5               movaps   xmm0, xmm5
00000001420502d0  0fc6c500             shufps   xmm0, xmm5, 0
00000001420502d4  0f58c8               addps    xmm1, xmm0
00000001420502d7  0fc6edaa             shufps   xmm5, xmm5, 0xaa
00000001420502db  410f28c6             movaps   xmm0, xmm14
00000001420502df  410fc6c6c9           shufps   xmm0, xmm14, 0xc9
00000001420502e4  0f58d3               addps    xmm2, xmm3
00000001420502e7  0f58cd               addps    xmm1, xmm5
00000001420502ea  440f55ea             andnps   xmm13, xmm2
00000001420502ee  410f28d3             movaps   xmm2, xmm11
00000001420502f2  410fc6d3d2           shufps   xmm2, xmm11, 0xd2
00000001420502f7  0f5cf9               subps    xmm7, xmm1
00000001420502fa  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
00000001420502ff  410f28ce             movaps   xmm1, xmm14
0000000142050303  0f59c2               mulps    xmm0, xmm2
0000000142050306  410fc6ced2           shufps   xmm1, xmm14, 0xd2
000000014205030b  410f59cb             mulps    xmm1, xmm11
000000014205030f  0f543ddaa69c01       andps    xmm7, xmmword ptr [rip + 0x19ca6da]
0000000142050316  440f56ef             orps     xmm13, xmm7
000000014205031a  0f5cc8               subps    xmm1, xmm0
000000014205031d  440f288c2410010000   movaps   xmm9, xmmword ptr [rsp + 0x110]
0000000142050326  410f28c2             movaps   xmm0, xmm10
000000014205032a  440f28942400010000   movaps   xmm10, xmmword ptr [rsp + 0x100]
0000000142050333  440f28842420010000   movaps   xmm8, xmmword ptr [rsp + 0x120]
000000014205033c  0f28bc2430010000     movaps   xmm7, xmmword ptr [rsp + 0x130]
0000000142050344  0f28b42440010000     movaps   xmm6, xmmword ptr [rsp + 0x140]
000000014205034c  0fc6c000             shufps   xmm0, xmm0, 0
0000000142050350  410f59c6             mulps    xmm0, xmm14
0000000142050354  0f58c8               addps    xmm1, xmm0
0000000142050357  410f28c5             movaps   xmm0, xmm13
000000014205035b  410fc6c5aa           shufps   xmm0, xmm13, 0xaa
0000000142050360  f30f59c0             mulss    xmm0, xmm0
0000000142050364  0f28e9               movaps   xmm5, xmm1
0000000142050367  0fc6e9d2             shufps   xmm5, xmm1, 0xd2
000000014205036b  410f59eb             mulps    xmm5, xmm11
000000014205036f  440f289c24f0000000   movaps   xmm11, xmmword ptr [rsp + 0xf0]
0000000142050378  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
000000014205037c  0f59ca               mulps    xmm1, xmm2
000000014205037f  410f28d5             movaps   xmm2, xmm13
0000000142050383  410fc6d5ff           shufps   xmm2, xmm13, 0xff
0000000142050388  f30f59d2             mulss    xmm2, xmm2
000000014205038c  0f5ce9               subps    xmm5, xmm1
000000014205038f  410f28cd             movaps   xmm1, xmm13
0000000142050393  410fc6cd55           shufps   xmm1, xmm13, 0x55
0000000142050398  f30f58d0             addss    xmm2, xmm0
000000014205039c  f30f59c9             mulss    xmm1, xmm1
00000001420503a0  410f28c5             movaps   xmm0, xmm13
00000001420503a4  0f592dd5c92301       mulps    xmm5, xmmword ptr [rip + 0x123c9d5]
00000001420503ab  f3410f59c5           mulss    xmm0, xmm13
00000001420503b0  410f58ee             addps    xmm5, xmm14
00000001420503b4  f30f58c8             addss    xmm1, xmm0
00000001420503b8  0f596c2440           mulps    xmm5, xmmword ptr [rsp + 0x40]
00000001420503bd  f30f58d1             addss    xmm2, xmm1
00000001420503c1  0f586c2450           addps    xmm5, xmmword ptr [rsp + 0x50]
00000001420503c6  0f2f1503a7f200       comiss   xmm2, dword ptr [rip + 0xf2a703]
00000001420503cd  7236                 jb       0x142050405
00000001420503cf  0f281d7ad53101       movaps   xmm3, xmmword ptr [rip + 0x131d57a]
00000001420503d6  410f28d5             movaps   xmm2, xmm13
00000001420503da  410f59d5             mulps    xmm2, xmm13
00000001420503de  f20f7cd2             haddps   xmm2, xmm2
00000001420503e2  f20f7cd2             haddps   xmm2, xmm2
00000001420503e6  0f52ca               rsqrtps  xmm1, xmm2
00000001420503e9  0f28c1               movaps   xmm0, xmm1
00000001420503ec  0f59c1               mulps    xmm0, xmm1
00000001420503ef  0f590d7ad53101       mulps    xmm1, xmmword ptr [rip + 0x131d57a]
00000001420503f6  0f59c2               mulps    xmm0, xmm2
00000001420503f9  0f5cd8               subps    xmm3, xmm0
00000001420503fc  0f59d9               mulps    xmm3, xmm1
00000001420503ff  410f59dd             mulps    xmm3, xmm13
0000000142050403  eb3c                 jmp      0x142050441
0000000142050405  f30f101d53c92301     movss    xmm3, dword ptr [rip + 0x123c953]
000000014205040d  f30f10054fc92301     movss    xmm0, dword ptr [rip + 0x123c94f]
0000000142050415  f30f100d4bc92301     movss    xmm1, dword ptr [rip + 0x123c94b]
000000014205041d  f30f101547c92301     movss    xmm2, dword ptr [rip + 0x123c947]
0000000142050425  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142050429  f30f10d8             movss    xmm3, xmm0
000000014205042d  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142050431  f30f10d9             movss    xmm3, xmm1
0000000142050435  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142050439  f30f10da             movss    xmm3, xmm2
000000014205043d  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142050441  48b80000008001000000 movabs   rax, 0x180000000
000000014205044b  48858330020000       test     qword ptr [rbx + 0x230], rax
0000000142050452  7404                 je       0x142050458
0000000142050454  410f28e4             movaps   xmm4, xmm12
0000000142050458  0f295c2460           movaps   xmmword ptr [rsp + 0x60], xmm3
000000014205045d  0f29642470           movaps   xmmword ptr [rsp + 0x70], xmm4
0000000142050462  0f29ac2480000000     movaps   xmmword ptr [rsp + 0x80], xmm5
000000014205046a  eb15                 jmp      0x142050481
000000014205046c  440f296c2460         movaps   xmmword ptr [rsp + 0x60], xmm13
0000000142050472  440f29642470         movaps   xmmword ptr [rsp + 0x70], xmm12
0000000142050478  440f29b42480000000   movaps   xmmword ptr [rsp + 0x80], xmm14
0000000142050481  4c8d442460           lea      r8, [rsp + 0x60]
0000000142050486  488bd3               mov      rdx, rbx
0000000142050489  488d4fe8             lea      rcx, [rdi - 0x18]
000000014205048d  e85e320000           call     0x1420536f0
0000000142050492  440f28b424c0000000   movaps   xmm14, xmmword ptr [rsp + 0xc0]
000000014205049b  440f28ac24d0000000   movaps   xmm13, xmmword ptr [rsp + 0xd0]
00000001420504a4  440f28a424e0000000   movaps   xmm12, xmmword ptr [rsp + 0xe0]
00000001420504ad  f6471c01             test     byte ptr [rdi + 0x1c], 1
00000001420504b1  488bbc2468010000     mov      rdi, qword ptr [rsp + 0x168]
00000001420504b9  488bb42460010000     mov      rsi, qword ptr [rsp + 0x160]
00000001420504c1  7408                 je       0x1420504cb
00000001420504c3  488bcb               mov      rcx, rbx
00000001420504c6  e855f9faff           call     0x141fffe20
00000001420504cb  4881c450010000       add      rsp, 0x150
00000001420504d2  5b                   pop      rbx
00000001420504d3  c3                   ret      
