; 0x140cb3cf0..0x140cb414d linear .pdata disassembly
0000000140cb3cf0  488bc4               mov      rax, rsp
0000000140cb3cf3  48895808             mov      qword ptr [rax + 8], rbx
0000000140cb3cf7  48897010             mov      qword ptr [rax + 0x10], rsi
0000000140cb3cfb  57                   push     rdi
0000000140cb3cfc  4881ec90000000       sub      rsp, 0x90
0000000140cb3d03  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000140cb3d07  488db9d0100000       lea      rdi, [rcx + 0x10d0]
0000000140cb3d0e  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000140cb3d12  0f28e3               movaps   xmm4, xmm3
0000000140cb3d15  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000140cb3d1a  488bf2               mov      rsi, rdx
0000000140cb3d1d  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000140cb3d22  488bd9               mov      rbx, rcx
0000000140cb3d25  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000140cb3d2a  450f57c9             xorps    xmm9, xmm9
0000000140cb3d2e  440f2e8910060000     ucomiss  xmm9, dword ptr [rcx + 0x610]
0000000140cb3d36  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000140cb3d3b  440f28d2             movaps   xmm10, xmm2
0000000140cb3d3f  0f85f0010000         jne      0x140cb3f35
0000000140cb3d45  f7070c008000         test     dword ptr [rdi], 0x80000c
0000000140cb3d4b  0f84e4010000         je       0x140cb3f35
0000000140cb3d51  0f10b950110000       movups   xmm7, xmmword ptr [rcx + 0x1150]
0000000140cb3d58  450f57c0             xorps    xmm8, xmm8
0000000140cb3d5c  f3440f101d6b6d2c02   movss    xmm11, dword ptr [rip + 0x22c6d6b]
0000000140cb3d65  0f28cf               movaps   xmm1, xmm7
0000000140cb3d68  0f59cf               mulps    xmm1, xmm7
0000000140cb3d6b  0f28d1               movaps   xmm2, xmm1
0000000140cb3d6e  0f28c1               movaps   xmm0, xmm1
0000000140cb3d71  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb3d75  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb3d79  0f58d0               addps    xmm2, xmm0
0000000140cb3d7c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb3d80  0f58d1               addps    xmm2, xmm1
0000000140cb3d83  410f2fd3             comiss   xmm2, xmm11
0000000140cb3d87  7638                 jbe      0x140cb3dc1
0000000140cb3d89  f3440f10c2           movss    xmm8, xmm2
0000000140cb3d8e  0f28154bca4502       movaps   xmm2, xmmword ptr [rip + 0x245ca4b]
0000000140cb3d95  410f28d8             movaps   xmm3, xmm8
0000000140cb3d99  410f28c8             movaps   xmm1, xmm8
0000000140cb3d9d  f30f52db             rsqrtss  xmm3, xmm3
0000000140cb3da1  0f28c3               movaps   xmm0, xmm3
0000000140cb3da4  f30f59c3             mulss    xmm0, xmm3
0000000140cb3da8  f30f591d50ca4502     mulss    xmm3, dword ptr [rip + 0x245ca50]
0000000140cb3db0  f30f59c8             mulss    xmm1, xmm0
0000000140cb3db4  f30f5cd1             subss    xmm2, xmm1
0000000140cb3db8  f30f59d3             mulss    xmm2, xmm3
0000000140cb3dbc  f3440f59c2           mulss    xmm8, xmm2
0000000140cb3dc1  803d38cdcf0200       cmp      byte ptr [rip + 0x2cfcd38], 0
0000000140cb3dc8  410f28f0             movaps   xmm6, xmm8
0000000140cb3dcc  f30f5cf4             subss    xmm6, xmm4
0000000140cb3dd0  0f84c9000000         je       0x140cb3e9f
0000000140cb3dd6  f3440f5991d0050000   mulss    xmm10, dword ptr [rcx + 0x5d0]
0000000140cb3ddf  0f28c6               movaps   xmm0, xmm6
0000000140cb3de2  0f57c9               xorps    xmm1, xmm1
0000000140cb3de5  0f28f1               movaps   xmm6, xmm1
0000000140cb3de8  f30f5ff0             maxss    xmm6, xmm0
0000000140cb3dec  f30f59b424c0000000   mulss    xmm6, dword ptr [rsp + 0xc0]
0000000140cb3df5  f30f59b170040000     mulss    xmm6, dword ptr [rcx + 0x470]
0000000140cb3dfd  f3410f58f2           addss    xmm6, xmm10
0000000140cb3e02  e8a934ffff           call     0x140ca72b0
0000000140cb3e07  0f573d428f5d02       xorps    xmm7, xmmword ptr [rip + 0x25d8f42]
0000000140cb3e0e  0f57c9               xorps    xmm1, xmm1
0000000140cb3e11  f30f59c6             mulss    xmm0, xmm6
0000000140cb3e15  0f28d7               movaps   xmm2, xmm7
0000000140cb3e18  f30f59d7             mulss    xmm2, xmm7
0000000140cb3e1c  f30f10c8             movss    xmm1, xmm0
0000000140cb3e20  410f28c0             movaps   xmm0, xmm8
0000000140cb3e24  0f28e0               movaps   xmm4, xmm0
0000000140cb3e27  0f28c7               movaps   xmm0, xmm7
0000000140cb3e2a  f30f5de1             minss    xmm4, xmm1
0000000140cb3e2e  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000140cb3e32  f30f59c0             mulss    xmm0, xmm0
0000000140cb3e36  0f28cf               movaps   xmm1, xmm7
0000000140cb3e39  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
0000000140cb3e3d  f30f59c9             mulss    xmm1, xmm1
0000000140cb3e41  f30f58d0             addss    xmm2, xmm0
0000000140cb3e45  f30f58d1             addss    xmm2, xmm1
0000000140cb3e49  410f2fd3             comiss   xmm2, xmm11
0000000140cb3e4d  7241                 jb       0x140cb3e90
0000000140cb3e4f  0f28cf               movaps   xmm1, xmm7
0000000140cb3e52  0f59cf               mulps    xmm1, xmm7
0000000140cb3e55  0f28d9               movaps   xmm3, xmm1
0000000140cb3e58  0f28c1               movaps   xmm0, xmm1
0000000140cb3e5b  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb3e5f  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000140cb3e63  0f58d8               addps    xmm3, xmm0
0000000140cb3e66  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb3e6a  0f58d9               addps    xmm3, xmm1
0000000140cb3e6d  0f280d6cc94502       movaps   xmm1, xmmword ptr [rip + 0x245c96c]
0000000140cb3e74  0f52d3               rsqrtps  xmm2, xmm3
0000000140cb3e77  0f28c2               movaps   xmm0, xmm2
0000000140cb3e7a  0f59c2               mulps    xmm0, xmm2
0000000140cb3e7d  0f59157cc94502       mulps    xmm2, xmmword ptr [rip + 0x245c97c]
0000000140cb3e84  0f59c3               mulps    xmm0, xmm3
0000000140cb3e87  0f5cc8               subps    xmm1, xmm0
0000000140cb3e8a  0f59ca               mulps    xmm1, xmm2
0000000140cb3e8d  0f59f9               mulps    xmm7, xmm1
0000000140cb3e90  0f28c4               movaps   xmm0, xmm4
0000000140cb3e93  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb3e97  0f59c7               mulps    xmm0, xmm7
0000000140cb3e9a  e969020000           jmp      0x140cb4108
0000000140cb3e9f  803d82cccf0200       cmp      byte ptr [rip + 0x2cfcc82], 0
0000000140cb3ea6  741d                 je       0x140cb3ec5
0000000140cb3ea8  f30f1081d0050000     movss    xmm0, dword ptr [rcx + 0x5d0]
0000000140cb3eb0  0f2f051d6c2c02       comiss   xmm0, dword ptr [rip + 0x22c6c1d]
0000000140cb3eb7  760c                 jbe      0x140cb3ec5
0000000140cb3eb9  f30f59b170040000     mulss    xmm6, dword ptr [rcx + 0x470]
0000000140cb3ec1  f30f5ef0             divss    xmm6, xmm0
0000000140cb3ec5  e8e6dd0000           call     0x140cc1cb0
0000000140cb3eca  0f28ce               movaps   xmm1, xmm6
0000000140cb3ecd  0f57d2               xorps    xmm2, xmm2
0000000140cb3ed0  0f28f2               movaps   xmm6, xmm2
0000000140cb3ed3  488bcb               mov      rcx, rbx
0000000140cb3ed6  f30f5ff1             maxss    xmm6, xmm1
0000000140cb3eda  f30f59b424c0000000   mulss    xmm6, dword ptr [rsp + 0xc0]
0000000140cb3ee3  f3410f58f2           addss    xmm6, xmm10
0000000140cb3ee8  f30f59f0             mulss    xmm6, xmm0
0000000140cb3eec  e8bf33ffff           call     0x140ca72b0
0000000140cb3ef1  0f573d588e5d02       xorps    xmm7, xmmword ptr [rip + 0x25d8e58]
0000000140cb3ef8  f30f59f0             mulss    xmm6, xmm0
0000000140cb3efc  0f28d7               movaps   xmm2, xmm7
0000000140cb3eff  0fc6d755             shufps   xmm2, xmm7, 0x55
0000000140cb3f03  410f28c0             movaps   xmm0, xmm8
0000000140cb3f07  0f28e0               movaps   xmm4, xmm0
0000000140cb3f0a  f30f59d2             mulss    xmm2, xmm2
0000000140cb3f0e  0f28c7               movaps   xmm0, xmm7
0000000140cb3f11  f30f5de6             minss    xmm4, xmm6
0000000140cb3f15  f30f59c7             mulss    xmm0, xmm7
0000000140cb3f19  0f28cf               movaps   xmm1, xmm7
0000000140cb3f1c  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
0000000140cb3f20  f30f59c9             mulss    xmm1, xmm1
0000000140cb3f24  f30f58d0             addss    xmm2, xmm0
0000000140cb3f28  f30f58d1             addss    xmm2, xmm1
0000000140cb3f2c  410f2fd3             comiss   xmm2, xmm11
0000000140cb3f30  e918ffffff           jmp      0x140cb3e4d
0000000140cb3f35  0f104a30             movups   xmm1, xmmword ptr [rdx + 0x30]
0000000140cb3f39  0f57ff               xorps    xmm7, xmm7
0000000140cb3f3c  f3440f101d8b6b2c02   movss    xmm11, dword ptr [rip + 0x22c6b8b]
0000000140cb3f45  0f59c9               mulps    xmm1, xmm1
0000000140cb3f48  0f28d1               movaps   xmm2, xmm1
0000000140cb3f4b  0f28c1               movaps   xmm0, xmm1
0000000140cb3f4e  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb3f52  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb3f56  0f58d0               addps    xmm2, xmm0
0000000140cb3f59  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb3f5d  0f58d1               addps    xmm2, xmm1
0000000140cb3f60  410f2fd3             comiss   xmm2, xmm11
0000000140cb3f64  7634                 jbe      0x140cb3f9a
0000000140cb3f66  f30f10fa             movss    xmm7, xmm2
0000000140cb3f6a  0f28156fc84502       movaps   xmm2, xmmword ptr [rip + 0x245c86f]
0000000140cb3f71  0f28df               movaps   xmm3, xmm7
0000000140cb3f74  0f28cf               movaps   xmm1, xmm7
0000000140cb3f77  f30f52df             rsqrtss  xmm3, xmm7
0000000140cb3f7b  0f28c3               movaps   xmm0, xmm3
0000000140cb3f7e  f30f59c3             mulss    xmm0, xmm3
0000000140cb3f82  f30f591d76c84502     mulss    xmm3, dword ptr [rip + 0x245c876]
0000000140cb3f8a  f30f59c8             mulss    xmm1, xmm0
0000000140cb3f8e  f30f5cd1             subss    xmm2, xmm1
0000000140cb3f92  f30f59d3             mulss    xmm2, xmm3
0000000140cb3f96  f30f59fa             mulss    xmm7, xmm2
0000000140cb3f9a  803d5fcbcf0200       cmp      byte ptr [rip + 0x2cfcb5f], 0
0000000140cb3fa1  0f28c7               movaps   xmm0, xmm7
0000000140cb3fa4  f30f5cc4             subss    xmm0, xmm4
0000000140cb3fa8  7437                 je       0x140cb3fe1
0000000140cb3faa  f3440f5991d0050000   mulss    xmm10, dword ptr [rcx + 0x5d0]
0000000140cb3fb3  0f57c9               xorps    xmm1, xmm1
0000000140cb3fb6  0f28f1               movaps   xmm6, xmm1
0000000140cb3fb9  f30f5ff0             maxss    xmm6, xmm0
0000000140cb3fbd  f30f59b424c0000000   mulss    xmm6, dword ptr [rsp + 0xc0]
0000000140cb3fc6  f30f59b170040000     mulss    xmm6, dword ptr [rcx + 0x470]
0000000140cb3fce  f3410f58f2           addss    xmm6, xmm10
0000000140cb3fd3  e8d832ffff           call     0x140ca72b0
0000000140cb3fd8  f30f59c6             mulss    xmm0, xmm6
0000000140cb3fdc  e995000000           jmp      0x140cb4076
0000000140cb3fe1  803d40cbcf0200       cmp      byte ptr [rip + 0x2cfcb40], 0
0000000140cb3fe8  741d                 je       0x140cb4007
0000000140cb3fea  f30f1089d0050000     movss    xmm1, dword ptr [rcx + 0x5d0]
0000000140cb3ff2  0f2f0ddb6a2c02       comiss   xmm1, dword ptr [rip + 0x22c6adb]
0000000140cb3ff9  760c                 jbe      0x140cb4007
0000000140cb3ffb  f30f598170040000     mulss    xmm0, dword ptr [rcx + 0x470]
0000000140cb4003  f30f5ec1             divss    xmm0, xmm1
0000000140cb4007  f70700008000         test     dword ptr [rdi], 0x800000
0000000140cb400d  0f57c9               xorps    xmm1, xmm1
0000000140cb4010  f30f10b1d0050000     movss    xmm6, dword ptr [rcx + 0x5d0]
0000000140cb4018  440f28c1             movaps   xmm8, xmm1
0000000140cb401c  f3440f5fc0           maxss    xmm8, xmm0
0000000140cb4021  f30f108170040000     movss    xmm0, dword ptr [rcx + 0x470]
0000000140cb4029  f3440f598424c0000000 mulss    xmm8, dword ptr [rsp + 0xc0]
0000000140cb4033  f3450f58c2           addss    xmm8, xmm10
0000000140cb4038  7419                 je       0x140cb4053
0000000140cb403a  f30f1089dc040000     movss    xmm1, dword ptr [rcx + 0x4dc]
0000000140cb4042  410f2fc9             comiss   xmm1, xmm9
0000000140cb4046  760b                 jbe      0x140cb4053
0000000140cb4048  f30f10b13c060000     movss    xmm6, dword ptr [rcx + 0x63c]
0000000140cb4050  0f28c1               movaps   xmm0, xmm1
0000000140cb4053  0f2ff0               comiss   xmm6, xmm0
0000000140cb4056  7710                 ja       0x140cb4068
0000000140cb4058  f30f5cf0             subss    xmm6, xmm0
0000000140cb405c  f30f5935bc0a2d02     mulss    xmm6, dword ptr [rip + 0x22d0abc]
0000000140cb4064  f30f58f0             addss    xmm6, xmm0
0000000140cb4068  e84332ffff           call     0x140ca72b0
0000000140cb406d  f3410f59f0           mulss    xmm6, xmm8
0000000140cb4072  f30f59c6             mulss    xmm0, xmm6
0000000140cb4076  0f106630             movups   xmm4, xmmword ptr [rsi + 0x30]
0000000140cb407a  0f57c9               xorps    xmm1, xmm1
0000000140cb407d  0f5725cc8c5d02       xorps    xmm4, xmmword ptr [rip + 0x25d8ccc]
0000000140cb4084  f30f10c8             movss    xmm1, xmm0
0000000140cb4088  0f28c7               movaps   xmm0, xmm7
0000000140cb408b  0f28d4               movaps   xmm2, xmm4
0000000140cb408e  0f28e8               movaps   xmm5, xmm0
0000000140cb4091  0fc6d455             shufps   xmm2, xmm4, 0x55
0000000140cb4095  f30f5de9             minss    xmm5, xmm1
0000000140cb4099  f30f59d2             mulss    xmm2, xmm2
0000000140cb409d  0f28c4               movaps   xmm0, xmm4
0000000140cb40a0  0f28cc               movaps   xmm1, xmm4
0000000140cb40a3  f30f59c4             mulss    xmm0, xmm4
0000000140cb40a7  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000140cb40ab  f30f59c9             mulss    xmm1, xmm1
0000000140cb40af  f30f58d0             addss    xmm2, xmm0
0000000140cb40b3  f30f58d1             addss    xmm2, xmm1
0000000140cb40b7  410f2fd3             comiss   xmm2, xmm11
0000000140cb40bb  7241                 jb       0x140cb40fe
0000000140cb40bd  0f28cc               movaps   xmm1, xmm4
0000000140cb40c0  0f59cc               mulps    xmm1, xmm4
0000000140cb40c3  0f28d9               movaps   xmm3, xmm1
0000000140cb40c6  0f28c1               movaps   xmm0, xmm1
0000000140cb40c9  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb40cd  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000140cb40d1  0f58d8               addps    xmm3, xmm0
0000000140cb40d4  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb40d8  0f58d9               addps    xmm3, xmm1
0000000140cb40db  0f280dfec64502       movaps   xmm1, xmmword ptr [rip + 0x245c6fe]
0000000140cb40e2  0f52d3               rsqrtps  xmm2, xmm3
0000000140cb40e5  0f28c2               movaps   xmm0, xmm2
0000000140cb40e8  0f59c2               mulps    xmm0, xmm2
0000000140cb40eb  0f59150ec74502       mulps    xmm2, xmmword ptr [rip + 0x245c70e]
0000000140cb40f2  0f59c3               mulps    xmm0, xmm3
0000000140cb40f5  0f5cc8               subps    xmm1, xmm0
0000000140cb40f8  0f59ca               mulps    xmm1, xmm2
0000000140cb40fb  0f59e1               mulps    xmm4, xmm1
0000000140cb40fe  0f28c5               movaps   xmm0, xmm5
0000000140cb4101  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb4105  0f59c4               mulps    xmm0, xmm4
0000000140cb4108  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb410d  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cb4112  488bcf               mov      rcx, rdi
0000000140cb4115  e8c652feff           call     0x140c993e0
0000000140cb411a  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb411f  4c8d9c2490000000     lea      r11, [rsp + 0x90]
0000000140cb4127  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140cb412b  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000140cb412f  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000140cb4134  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000140cb4139  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000140cb413e  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000140cb4143  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000140cb4148  498be3               mov      rsp, r11
0000000140cb414b  5f                   pop      rdi
0000000140cb414c  c3                   ret      
