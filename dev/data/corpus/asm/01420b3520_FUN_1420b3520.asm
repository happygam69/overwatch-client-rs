; 0x1420b3520..0x1420b359c linear .pdata disassembly
00000001420b3520  4053                 push     rbx
00000001420b3522  4883ec30             sub      rsp, 0x30
00000001420b3526  488b4118             mov      rax, qword ptr [rcx + 0x18]
00000001420b352a  f6803801000001       test     byte ptr [rax + 0x138], 1
00000001420b3531  745b                 je       0x1420b358e
00000001420b3533  488b81e0000000       mov      rax, qword ptr [rcx + 0xe0]
00000001420b353a  488b9898020000       mov      rbx, qword ptr [rax + 0x298]
00000001420b3541  4885db               test     rbx, rbx
00000001420b3544  7448                 je       0x1420b358e
00000001420b3546  488b8b98020000       mov      rcx, qword ptr [rbx + 0x298]
00000001420b354d  4885c9               test     rcx, rcx
00000001420b3550  742f                 je       0x1420b3581
00000001420b3552  48b80000008001000000 movabs   rax, 0x180000000
00000001420b355c  48858330020000       test     qword ptr [rbx + 0x230], rax
00000001420b3563  751c                 jne      0x1420b3581
00000001420b3565  488d542420           lea      rdx, [rsp + 0x20]
00000001420b356a  e841d0dffe           call     0x140eb05b0
00000001420b356f  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
00000001420b3574  0f5983e0000000       mulps    xmm0, xmmword ptr [rbx + 0xe0]
00000001420b357b  4883c430             add      rsp, 0x30
00000001420b357f  5b                   pop      rbx
00000001420b3580  c3                   ret      
00000001420b3581  0f1083e0000000       movups   xmm0, xmmword ptr [rbx + 0xe0]
00000001420b3588  4883c430             add      rsp, 0x30
00000001420b358c  5b                   pop      rbx
00000001420b358d  c3                   ret      
00000001420b358e  f30f10054e75ec00     movss    xmm0, dword ptr [rip + 0xec754e]
00000001420b3596  4883c430             add      rsp, 0x30
00000001420b359a  5b                   pop      rbx
00000001420b359b  c3                   ret      
