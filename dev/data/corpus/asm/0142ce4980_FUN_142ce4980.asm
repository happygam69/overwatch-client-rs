; 0x142ce4980..0x142ce4ad5 linear .pdata disassembly
0000000142ce4980  4883ec48             sub      rsp, 0x48
0000000142ce4984  0f2f0df5cd2900       comiss   xmm1, dword ptr [rip + 0x29cdf5]
0000000142ce498b  4c8bc9               mov      r9, rcx
0000000142ce498e  0f823c010000         jb       0x142ce4ad0
0000000142ce4994  480fbf91ea000000     movsx    rdx, word ptr [rcx + 0xea]
0000000142ce499c  0f28e1               movaps   xmm4, xmm1
0000000142ce499f  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ce49a6  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ce49aa  3bd0                 cmp      edx, eax
0000000142ce49ac  0f8d1e010000         jge      0x142ce4ad0
0000000142ce49b2  440f29442410         movaps   xmmword ptr [rsp + 0x10], xmm8
0000000142ce49b8  4c8d149500000000     lea      r10, [rdx*4]
0000000142ce49c0  440f2805c8869000     movaps   xmm8, xmmword ptr [rip + 0x9086c8]
0000000142ce49c8  4c8d0412             lea      r8, [rdx + rdx]
0000000142ce49cc  440f290c24           movaps   xmmword ptr [rsp], xmm9
0000000142ce49d1  488bca               mov      rcx, rdx
0000000142ce49d4  f3440f100d3bbe4200   movss    xmm9, dword ptr [rip + 0x42be3b]
0000000142ce49dd  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142ce49e2  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142ce49e7  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142ce49ec  48c1e104             shl      rcx, 4
0000000142ce49f0  498b4148             mov      rax, qword ptr [r9 + 0x48]
0000000142ce49f4  4d0fbf1c00           movsx    r11, word ptr [r8 + rax]
0000000142ce49f9  664183fbff           cmp      r11w, -1
0000000142ce49fe  0f8494000000         je       0x142ce4a98
0000000142ce4a04  498b4138             mov      rax, qword ptr [r9 + 0x38]
0000000142ce4a08  498b9910010000       mov      rbx, qword ptr [r9 + 0x110]
0000000142ce4a0f  f3420f101c10         movss    xmm3, dword ptr [rax + r10]
0000000142ce4a15  498bc3               mov      rax, r11
0000000142ce4a18  0f103419             movups   xmm6, xmmword ptr [rcx + rbx]
0000000142ce4a1c  4803c0               add      rax, rax
0000000142ce4a1f  0f28ee               movaps   xmm5, xmm6
0000000142ce4a22  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ce4a26  0f103cc3             movups   xmm7, xmmword ptr [rbx + rax*8]
0000000142ce4a2a  0f5cef               subps    xmm5, xmm7
0000000142ce4a2d  0f28d5               movaps   xmm2, xmm5
0000000142ce4a30  0f59d5               mulps    xmm2, xmm5
0000000142ce4a33  0f28ca               movaps   xmm1, xmm2
0000000142ce4a36  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce4a3a  f30f58d1             addss    xmm2, xmm1
0000000142ce4a3e  0f28c1               movaps   xmm0, xmm1
0000000142ce4a41  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce4a45  f30f58d0             addss    xmm2, xmm0
0000000142ce4a49  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce4a4d  410f2fd1             comiss   xmm2, xmm9
0000000142ce4a51  7645                 jbe      0x142ce4a98
0000000142ce4a53  0f28c3               movaps   xmm0, xmm3
0000000142ce4a56  0f59c3               mulps    xmm0, xmm3
0000000142ce4a59  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce4a5d  0f50c0               movmskps eax, xmm0
0000000142ce4a60  83f80f               cmp      eax, 0xf
0000000142ce4a63  7533                 jne      0x142ce4a98
0000000142ce4a65  0f52ca               rsqrtps  xmm1, xmm2
0000000142ce4a68  410f59d0             mulps    xmm2, xmm8
0000000142ce4a6c  0f28c1               movaps   xmm0, xmm1
0000000142ce4a6f  0f59c1               mulps    xmm0, xmm1
0000000142ce4a72  0f59c2               mulps    xmm0, xmm2
0000000142ce4a75  410f28d0             movaps   xmm2, xmm8
0000000142ce4a79  0f5cd0               subps    xmm2, xmm0
0000000142ce4a7c  0f59d1               mulps    xmm2, xmm1
0000000142ce4a7f  0f58d1               addps    xmm2, xmm1
0000000142ce4a82  0f59d5               mulps    xmm2, xmm5
0000000142ce4a85  0f59d3               mulps    xmm2, xmm3
0000000142ce4a88  0f58d7               addps    xmm2, xmm7
0000000142ce4a8b  0f5cd6               subps    xmm2, xmm6
0000000142ce4a8e  0f59d4               mulps    xmm2, xmm4
0000000142ce4a91  0f58d6               addps    xmm2, xmm6
0000000142ce4a94  0f111419             movups   xmmword ptr [rcx + rbx], xmm2
0000000142ce4a98  410fbf81e4000000     movsx    eax, word ptr [r9 + 0xe4]
0000000142ce4aa0  ffc2                 inc      edx
0000000142ce4aa2  4983c002             add      r8, 2
0000000142ce4aa6  4983c204             add      r10, 4
0000000142ce4aaa  4883c110             add      rcx, 0x10
0000000142ce4aae  3bd0                 cmp      edx, eax
0000000142ce4ab0  0f8c3affffff         jl       0x142ce49f0
0000000142ce4ab6  440f280c24           movaps   xmm9, xmmword ptr [rsp]
0000000142ce4abb  440f28442410         movaps   xmm8, xmmword ptr [rsp + 0x10]
0000000142ce4ac1  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000142ce4ac6  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142ce4acb  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142ce4ad0  4883c448             add      rsp, 0x48
0000000142ce4ad4  c3                   ret      
