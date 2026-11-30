; 0x142047080..0x14204739e linear .pdata disassembly
0000000142047080  4c8bdc               mov      r11, rsp
0000000142047083  53                   push     rbx
0000000142047084  4881ec30010000       sub      rsp, 0x130
000000014204708b  4883791000           cmp      qword ptr [rcx + 0x10], 0
0000000142047090  488bc2               mov      rax, rdx
0000000142047093  488bd9               mov      rbx, rcx
0000000142047096  0f84f9020000         je       0x142047395
000000014204709c  4883ba9802000000     cmp      qword ptr [rdx + 0x298], 0
00000001420470a4  450f296388           movaps   xmmword ptr [r11 - 0x78], xmm12
00000001420470a9  440f10a2d0000000     movups   xmm12, xmmword ptr [rdx + 0xd0]
00000001420470b1  450f29ab78ffffff     movaps   xmmword ptr [r11 - 0x88], xmm13
00000001420470b9  440f10aaf0000000     movups   xmm13, xmmword ptr [rdx + 0xf0]
00000001420470c1  0f847f020000         je       0x142047346
00000001420470c7  410f2973e8           movaps   xmmword ptr [r11 - 0x18], xmm6
00000001420470cc  488d542430           lea      rdx, [rsp + 0x30]
00000001420470d1  410f297bd8           movaps   xmmword ptr [r11 - 0x28], xmm7
00000001420470d6  488bc8               mov      rcx, rax
00000001420470d9  450f2943c8           movaps   xmmword ptr [r11 - 0x38], xmm8
00000001420470de  450f294bb8           movaps   xmmword ptr [r11 - 0x48], xmm9
00000001420470e3  450f2953a8           movaps   xmmword ptr [r11 - 0x58], xmm10
00000001420470e8  450f295b98           movaps   xmmword ptr [r11 - 0x68], xmm11
00000001420470ed  e89e3afbff           call     0x141ffab90
00000001420470f2  f3440f1054243c       movss    xmm10, dword ptr [rsp + 0x3c]
00000001420470f9  410f28cc             movaps   xmm1, xmm12
00000001420470fd  f3440f105c2430       movss    xmm11, dword ptr [rsp + 0x30]
0000000142047104  410f28d4             movaps   xmm2, xmm12
0000000142047108  f3440f10442434       movss    xmm8, dword ptr [rsp + 0x34]
000000014204710f  410f28db             movaps   xmm3, xmm11
0000000142047113  f3440f104c2438       movss    xmm9, dword ptr [rsp + 0x38]
000000014204711a  410f28fb             movaps   xmm7, xmm11
000000014204711e  410fc6ccc9           shufps   xmm1, xmm12, 0xc9
0000000142047123  410f28f4             movaps   xmm6, xmm12
0000000142047127  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
000000014204712b  410f28ec             movaps   xmm5, xmm12
000000014204712f  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
0000000142047133  f3410f10d8           movss    xmm3, xmm8
0000000142047138  f3410f10f8           movss    xmm7, xmm8
000000014204713d  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142047141  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
0000000142047145  f3410f10d9           movss    xmm3, xmm9
000000014204714a  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
000000014204714f  f3410f10f9           movss    xmm7, xmm9
0000000142047154  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142047158  f3450f10d8           movss    xmm11, xmm8
000000014204715d  410fc6d4d2           shufps   xmm2, xmm12, 0xd2
0000000142047162  f3410f10da           movss    xmm3, xmm10
0000000142047167  0fc6db39             shufps   xmm3, xmm3, 0x39
000000014204716b  0f59eb               mulps    xmm5, xmm3
000000014204716e  0f28c3               movaps   xmm0, xmm3
0000000142047171  0fc6c3d2             shufps   xmm0, xmm3, 0xd2
0000000142047175  0f59c8               mulps    xmm1, xmm0
0000000142047178  0f28c3               movaps   xmm0, xmm3
000000014204717b  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
000000014204717f  0f59d0               mulps    xmm2, xmm0
0000000142047182  0fc6ff27             shufps   xmm7, xmm7, 0x27
0000000142047186  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
000000014204718b  f3410f10fa           movss    xmm7, xmm10
0000000142047190  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142047194  f3450f10d9           movss    xmm11, xmm9
0000000142047199  0f5cd1               subps    xmm2, xmm1
000000014204719c  450fc6db27           shufps   xmm11, xmm11, 0x27
00000001420471a1  0f28c7               movaps   xmm0, xmm7
00000001420471a4  410fc6f4ff           shufps   xmm6, xmm12, 0xff
00000001420471a9  410f59c4             mulps    xmm0, xmm12
00000001420471ad  f3450f10da           movss    xmm11, xmm10
00000001420471b2  450fc6db39           shufps   xmm11, xmm11, 0x39
00000001420471b7  0f28ce               movaps   xmm1, xmm6
00000001420471ba  0f59cb               mulps    xmm1, xmm3
00000001420471bd  0f281d2c389d01       movaps   xmm3, xmmword ptr [rip + 0x19d382c]
00000001420471c4  0f59fe               mulps    xmm7, xmm6
00000001420471c7  0f58c8               addps    xmm1, xmm0
00000001420471ca  0f28c5               movaps   xmm0, xmm5
00000001420471cd  0fc6c500             shufps   xmm0, xmm5, 0
00000001420471d1  0f58d1               addps    xmm2, xmm1
00000001420471d4  0f28cd               movaps   xmm1, xmm5
00000001420471d7  0fc6cd55             shufps   xmm1, xmm5, 0x55
00000001420471db  0f58c8               addps    xmm1, xmm0
00000001420471de  0fc6edaa             shufps   xmm5, xmm5, 0xaa
00000001420471e2  410f28c5             movaps   xmm0, xmm13
00000001420471e6  410fc6c5c9           shufps   xmm0, xmm13, 0xc9
00000001420471eb  0f55da               andnps   xmm3, xmm2
00000001420471ee  410f28d3             movaps   xmm2, xmm11
00000001420471f2  410fc6d3d2           shufps   xmm2, xmm11, 0xd2
00000001420471f7  0f58cd               addps    xmm1, xmm5
00000001420471fa  0f59c2               mulps    xmm0, xmm2
00000001420471fd  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142047202  0f5cf9               subps    xmm7, xmm1
0000000142047205  410f28cd             movaps   xmm1, xmm13
0000000142047209  410fc6cdd2           shufps   xmm1, xmm13, 0xd2
000000014204720e  410f59cb             mulps    xmm1, xmm11
0000000142047212  0f543dd7379d01       andps    xmm7, xmmword ptr [rip + 0x19d37d7]
0000000142047219  0f56df               orps     xmm3, xmm7
000000014204721c  0f5cc8               subps    xmm1, xmm0
000000014204721f  410f28c2             movaps   xmm0, xmm10
0000000142047223  440f289424e0000000   movaps   xmm10, xmmword ptr [rsp + 0xe0]
000000014204722c  440f288c24f0000000   movaps   xmm9, xmmword ptr [rsp + 0xf0]
0000000142047235  440f28842400010000   movaps   xmm8, xmmword ptr [rsp + 0x100]
000000014204723e  0f28bc2410010000     movaps   xmm7, xmmword ptr [rsp + 0x110]
0000000142047246  0f28b42420010000     movaps   xmm6, xmmword ptr [rsp + 0x120]
000000014204724e  0fc6c000             shufps   xmm0, xmm0, 0
0000000142047252  410f59c5             mulps    xmm0, xmm13
0000000142047256  0f58c8               addps    xmm1, xmm0
0000000142047259  0f28c3               movaps   xmm0, xmm3
000000014204725c  0fc6c3aa             shufps   xmm0, xmm3, 0xaa
0000000142047260  f30f59c0             mulss    xmm0, xmm0
0000000142047264  0f28e1               movaps   xmm4, xmm1
0000000142047267  0fc6e1d2             shufps   xmm4, xmm1, 0xd2
000000014204726b  410f59e3             mulps    xmm4, xmm11
000000014204726f  440f289c24d0000000   movaps   xmm11, xmmword ptr [rsp + 0xd0]
0000000142047278  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
000000014204727c  0f59ca               mulps    xmm1, xmm2
000000014204727f  0f28d3               movaps   xmm2, xmm3
0000000142047282  0fc6d3ff             shufps   xmm2, xmm3, 0xff
0000000142047286  f30f59d2             mulss    xmm2, xmm2
000000014204728a  0f5ce1               subps    xmm4, xmm1
000000014204728d  0f28cb               movaps   xmm1, xmm3
0000000142047290  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142047294  f30f58d0             addss    xmm2, xmm0
0000000142047298  f30f59c9             mulss    xmm1, xmm1
000000014204729c  0f28c3               movaps   xmm0, xmm3
000000014204729f  0f5925da5a2401       mulps    xmm4, xmmword ptr [rip + 0x1245ada]
00000001420472a6  f30f59c3             mulss    xmm0, xmm3
00000001420472aa  410f58e5             addps    xmm4, xmm13
00000001420472ae  f30f58c8             addss    xmm1, xmm0
00000001420472b2  0f59642440           mulps    xmm4, xmmword ptr [rsp + 0x40]
00000001420472b7  f30f58d1             addss    xmm2, xmm1
00000001420472bb  0f58642450           addps    xmm4, xmmword ptr [rsp + 0x50]
00000001420472c0  0f2f150938f300       comiss   xmm2, dword ptr [rip + 0xf33809]
00000001420472c7  7237                 jb       0x142047300
00000001420472c9  440f2825ff443201     movaps   xmm12, xmmword ptr [rip + 0x13244ff]
00000001420472d1  0f28d3               movaps   xmm2, xmm3
00000001420472d4  0f59d3               mulps    xmm2, xmm3
00000001420472d7  f20f7cd2             haddps   xmm2, xmm2
00000001420472db  f20f7cd2             haddps   xmm2, xmm2
00000001420472df  0f52ca               rsqrtps  xmm1, xmm2
00000001420472e2  0f28c1               movaps   xmm0, xmm1
00000001420472e5  0f59c1               mulps    xmm0, xmm1
00000001420472e8  0f590d01453201       mulps    xmm1, xmmword ptr [rip + 0x1324501]
00000001420472ef  0f59c2               mulps    xmm0, xmm2
00000001420472f2  440f5ce0             subps    xmm12, xmm0
00000001420472f6  440f59e1             mulps    xmm12, xmm1
00000001420472fa  440f59e3             mulps    xmm12, xmm3
00000001420472fe  eb4a                 jmp      0x14204734a
0000000142047300  f3440f1025575a2401   movss    xmm12, dword ptr [rip + 0x1245a57]
0000000142047309  f30f1005535a2401     movss    xmm0, dword ptr [rip + 0x1245a53]
0000000142047311  f30f100d4f5a2401     movss    xmm1, dword ptr [rip + 0x1245a4f]
0000000142047319  f30f10154b5a2401     movss    xmm2, dword ptr [rip + 0x1245a4b]
0000000142047321  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
0000000142047326  f3440f10e0           movss    xmm12, xmm0
000000014204732b  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
0000000142047330  f3440f10e1           movss    xmm12, xmm1
0000000142047335  450fc6e427           shufps   xmm12, xmm12, 0x27
000000014204733a  f3440f10e2           movss    xmm12, xmm2
000000014204733f  450fc6e439           shufps   xmm12, xmm12, 0x39
0000000142047344  eb04                 jmp      0x14204734a
0000000142047346  410f28e5             movaps   xmm4, xmm13
000000014204734a  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
000000014204734e  488d942490000000     lea      rdx, [rsp + 0x90]
0000000142047356  0f29a424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm4
000000014204735e  440f29a42490000000   movaps   xmmword ptr [rsp + 0x90], xmm12
0000000142047367  e8549d0800           call     0x1420d10c0
000000014204736c  4c8b8388000000       mov      r8, qword ptr [rbx + 0x88]
0000000142047373  488b9380000000       mov      rdx, qword ptr [rbx + 0x80]
000000014204737a  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
000000014204737e  e89d9c0800           call     0x1420d1020
0000000142047383  440f28ac24b0000000   movaps   xmm13, xmmword ptr [rsp + 0xb0]
000000014204738c  440f28a424c0000000   movaps   xmm12, xmmword ptr [rsp + 0xc0]
0000000142047395  4881c430010000       add      rsp, 0x130
000000014204739c  5b                   pop      rbx
000000014204739d  c3                   ret      
