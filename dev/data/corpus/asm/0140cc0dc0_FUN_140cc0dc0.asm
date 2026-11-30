; 0x140cc0dc0..0x140cc105a linear .pdata disassembly
0000000140cc0dc0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cc0dc5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cc0dca  57                   push     rdi
0000000140cc0dcb  4881ec80000000       sub      rsp, 0x80
0000000140cc0dd2  80ba9800000000       cmp      byte ptr [rdx + 0x98], 0
0000000140cc0dd9  488bd9               mov      rbx, rcx
0000000140cc0ddc  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000140cc0de1  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000140cc0de6  440f29442450         movaps   xmmword ptr [rsp + 0x50], xmm8
0000000140cc0dec  440f28c2             movaps   xmm8, xmm2
0000000140cc0df0  7417                 je       0x140cc0e09
0000000140cc0df2  f781d01000000c008000 test     dword ptr [rcx + 0x10d0], 0x80000c
0000000140cc0dfc  750b                 jne      0x140cc0e09
0000000140cc0dfe  0f104260             movups   xmm0, xmmword ptr [rdx + 0x60]
0000000140cc0e02  0f118140110000       movups   xmmword ptr [rcx + 0x1140], xmm0
0000000140cc0e09  0f10b940110000       movups   xmm7, xmmword ptr [rcx + 0x1140]
0000000140cc0e10  8b4178               mov      eax, dword ptr [rcx + 0x78]
0000000140cc0e13  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000140cc0e18  398120150000         cmp      dword ptr [rcx + 0x1520], eax
0000000140cc0e1e  7550                 jne      0x140cc0e70
0000000140cc0e20  8b417c               mov      eax, dword ptr [rcx + 0x7c]
0000000140cc0e23  398124150000         cmp      dword ptr [rcx + 0x1524], eax
0000000140cc0e29  7545                 jne      0x140cc0e70
0000000140cc0e2b  0f1081c0000000       movups   xmm0, xmmword ptr [rcx + 0xc0]
0000000140cc0e32  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc0e37  0f108990000000       movups   xmm1, xmmword ptr [rcx + 0x90]
0000000140cc0e3e  0f10b180000000       movups   xmm6, xmmword ptr [rcx + 0x80]
0000000140cc0e45  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cc0e4a  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000140cc0e4f  e8ac4efeff           call     0x140ca5d00
0000000140cc0e54  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc0e59  488bcb               mov      rcx, rbx
0000000140cc0e5c  e89f4efeff           call     0x140ca5d00
0000000140cc0e61  0f58742420           addps    xmm6, xmmword ptr [rsp + 0x20]
0000000140cc0e66  0f5cf7               subps    xmm6, xmm7
0000000140cc0e69  0f59742430           mulps    xmm6, xmmword ptr [rsp + 0x30]
0000000140cc0e6e  eb2a                 jmp      0x140cc0e9a
0000000140cc0e70  4c8d442440           lea      r8, [rsp + 0x40]
0000000140cc0e75  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc0e7a  e88168feff           call     0x140ca7700
0000000140cc0e7f  488b8bd81a0000       mov      rcx, qword ptr [rbx + 0x1ad8]
0000000140cc0e86  e835c0ff01           call     0x142cbcec0
0000000140cc0e8b  0f28f0               movaps   xmm6, xmm0
0000000140cc0e8e  0f5c742430           subps    xmm6, xmmword ptr [rsp + 0x30]
0000000140cc0e93  0f59b3c0000000       mulps    xmm6, xmmword ptr [rbx + 0xc0]
0000000140cc0e9a  0f28c6               movaps   xmm0, xmm6
0000000140cc0e9d  0f28fe               movaps   xmm7, xmm6
0000000140cc0ea0  0fc6fe55             shufps   xmm7, xmm6, 0x55
0000000140cc0ea4  488bcb               mov      rcx, rbx
0000000140cc0ea7  0fc6c6aa             shufps   xmm0, xmm6, 0xaa
0000000140cc0eab  0fc6f600             shufps   xmm6, xmm6, 0
0000000140cc0eaf  0f58fe               addps    xmm7, xmm6
0000000140cc0eb2  0f58f8               addps    xmm7, xmm0
0000000140cc0eb5  e83667feff           call     0x140ca75f0
0000000140cc0eba  660f6f352e9c2b02     movdqa   xmm6, xmmword ptr [rip + 0x22b9c2e]
0000000140cc0ec2  f30f5cf8             subss    xmm7, xmm0
0000000140cc0ec6  33c0                 xor      eax, eax
0000000140cc0ec8  488dbb0c110000       lea      rdi, [rbx + 0x110c]
0000000140cc0ecf  0f28c7               movaps   xmm0, xmm7
0000000140cc0ed2  0f54c6               andps    xmm0, xmm6
0000000140cc0ed5  0f2f0540f94402       comiss   xmm0, dword ptr [rip + 0x244f940]
0000000140cc0edc  0f86f6000000         jbe      0x140cc0fd8
0000000140cc0ee2  f30f108bc0050000     movss    xmm1, dword ptr [rbx + 0x5c0]
0000000140cc0eea  0f28c7               movaps   xmm0, xmm7
0000000140cc0eed  f30f1027             movss    xmm4, dword ptr [rdi]
0000000140cc0ef1  0f28d9               movaps   xmm3, xmm1
0000000140cc0ef4  f30f1093c4050000     movss    xmm2, dword ptr [rbx + 0x5c4]
0000000140cc0efc  f30f591d147d2c02     mulss    xmm3, dword ptr [rip + 0x22c7d14]
0000000140cc0f04  f30f58d2             addss    xmm2, xmm2
0000000140cc0f08  f3410f59c0           mulss    xmm0, xmm8
0000000140cc0f0d  f30f59c9             mulss    xmm1, xmm1
0000000140cc0f11  f30f590513f94402     mulss    xmm0, dword ptr [rip + 0x244f913]
0000000140cc0f19  f3410f59d8           mulss    xmm3, xmm8
0000000140cc0f1e  f30f59c1             mulss    xmm0, xmm1
0000000140cc0f22  f30f58d3             addss    xmm2, xmm3
0000000140cc0f26  f30f5ce0             subss    xmm4, xmm0
0000000140cc0f2a  f30f59d3             mulss    xmm2, xmm3
0000000140cc0f2e  f30f5815ae9b2b02     addss    xmm2, dword ptr [rip + 0x22b9bae]
0000000140cc0f36  f30f5ee2             divss    xmm4, xmm2
0000000140cc0f3a  0f57d2               xorps    xmm2, xmm2
0000000140cc0f3d  0f28ec               movaps   xmm5, xmm4
0000000140cc0f40  f30f1127             movss    dword ptr [rdi], xmm4
0000000140cc0f44  f3410f59e8           mulss    xmm5, xmm8
0000000140cc0f49  f30f58ef             addss    xmm5, xmm7
0000000140cc0f4d  0f28cd               movaps   xmm1, xmm5
0000000140cc0f50  0f28c5               movaps   xmm0, xmm5
0000000140cc0f53  f30f5c8bfc100000     subss    xmm1, dword ptr [rbx + 0x10fc]
0000000140cc0f5b  0f54c6               andps    xmm0, xmm6
0000000140cc0f5e  f30f11abfc100000     movss    dword ptr [rbx + 0x10fc], xmm5
0000000140cc0f66  0f2f05aff84402       comiss   xmm0, dword ptr [rip + 0x244f8af]
0000000140cc0f6d  0f54ce               andps    xmm1, xmm6
0000000140cc0f70  772c                 ja       0x140cc0f9e
0000000140cc0f72  440f2f0506082c02     comiss   xmm8, dword ptr [rip + 0x22c0806]
0000000140cc0f7a  8983fc100000         mov      dword ptr [rbx + 0x10fc], eax
0000000140cc0f80  0f57ed               xorps    xmm5, xmm5
0000000140cc0f83  7617                 jbe      0x140cc0f9c
0000000140cc0f85  f30f1005ab412c02     movss    xmm0, dword ptr [rip + 0x22c41ab]
0000000140cc0f8d  f3410f5ec0           divss    xmm0, xmm8
0000000140cc0f92  f30f59c7             mulss    xmm0, xmm7
0000000140cc0f96  f30f1107             movss    dword ptr [rdi], xmm0
0000000140cc0f9a  eb02                 jmp      0x140cc0f9e
0000000140cc0f9c  8907                 mov      dword ptr [rdi], eax
0000000140cc0f9e  f30f10a300110000     movss    xmm4, dword ptr [rbx + 0x1100]
0000000140cc0fa6  0f2ee2               ucomiss  xmm4, xmm2
0000000140cc0fa9  743c                 je       0x140cc0fe7
0000000140cc0fab  0f28c4               movaps   xmm0, xmm4
0000000140cc0fae  0f54c6               andps    xmm0, xmm6
0000000140cc0fb1  0f2fc8               comiss   xmm1, xmm0
0000000140cc0fb4  7608                 jbe      0x140cc0fbe
0000000140cc0fb6  898300110000         mov      dword ptr [rbx + 0x1100], eax
0000000140cc0fbc  eb26                 jmp      0x140cc0fe4
0000000140cc0fbe  0f2fe2               comiss   xmm4, xmm2
0000000140cc0fc1  7707                 ja       0x140cc0fca
0000000140cc0fc3  0f570dd6072c02       xorps    xmm1, xmmword ptr [rip + 0x22c07d6]
0000000140cc0fca  f30f5ce1             subss    xmm4, xmm1
0000000140cc0fce  f30f11a300110000     movss    dword ptr [rbx + 0x1100], xmm4
0000000140cc0fd6  eb0f                 jmp      0x140cc0fe7
0000000140cc0fd8  488983fc100000       mov      qword ptr [rbx + 0x10fc], rax
0000000140cc0fdf  0f57ed               xorps    xmm5, xmm5
0000000140cc0fe2  8907                 mov      dword ptr [rdi], eax
0000000140cc0fe4  0f57e4               xorps    xmm4, xmm4
0000000140cc0fe7  0f28cd               movaps   xmm1, xmm5
0000000140cc0fea  488d9388060000       lea      rdx, [rbx + 0x688]
0000000140cc0ff1  f30f101a             movss    xmm3, dword ptr [rdx]
0000000140cc0ff5  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140cc0ffc  0f28c1               movaps   xmm0, xmm1
0000000140cc0fff  0f28cc               movaps   xmm1, xmm4
0000000140cc1002  f30f5d4204           minss    xmm0, dword ptr [rdx + 4]
0000000140cc1007  f30f5fc3             maxss    xmm0, xmm3
0000000140cc100b  f30f1183fc100000     movss    dword ptr [rbx + 0x10fc], xmm0
0000000140cc1013  0f28c1               movaps   xmm0, xmm1
0000000140cc1016  f30f5d838c060000     minss    xmm0, dword ptr [rbx + 0x68c]
0000000140cc101e  f30f5fc3             maxss    xmm0, xmm3
0000000140cc1022  f30f118300110000     movss    dword ptr [rbx + 0x1100], xmm0
0000000140cc102a  e8a1f2fdff           call     0x140ca02d0
0000000140cc102f  488bcf               mov      rcx, rdi
0000000140cc1032  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000140cc1037  4c8d9c2480000000     lea      r11, [rsp + 0x80]
0000000140cc103f  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140cc1043  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000140cc1047  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000140cc104c  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000140cc1051  498be3               mov      rsp, r11
0000000140cc1054  5f                   pop      rdi
0000000140cc1055  e9f6cffeff           jmp      0x140cae050
