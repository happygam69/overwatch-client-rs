; 0x140cb4f40..0x140cb51a1 linear .pdata disassembly
0000000140cb4f40  488bc4               mov      rax, rsp
0000000140cb4f43  48895808             mov      qword ptr [rax + 8], rbx
0000000140cb4f47  48896810             mov      qword ptr [rax + 0x10], rbp
0000000140cb4f4b  48897018             mov      qword ptr [rax + 0x18], rsi
0000000140cb4f4f  57                   push     rdi
0000000140cb4f50  4881ec80000000       sub      rsp, 0x80
0000000140cb4f57  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000140cb4f5b  488bf2               mov      rsi, rdx
0000000140cb4f5e  488be9               mov      rbp, rcx
0000000140cb4f61  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000140cb4f65  488d50a8             lea      rdx, [rax - 0x58]
0000000140cb4f69  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000140cb4f6e  4881c1d0100000       add      rcx, 0x10d0
0000000140cb4f75  410fb6d8             movzx    ebx, r8b
0000000140cb4f79  e882a3feff           call     0x140c9f300
0000000140cb4f7e  0f109dc0000000       movups   xmm3, xmmword ptr [rbp + 0xc0]
0000000140cb4f85  0f57ff               xorps    xmm7, xmm7
0000000140cb4f88  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000140cb4f8d  0f28d3               movaps   xmm2, xmm3
0000000140cb4f90  0f59d4               mulps    xmm2, xmm4
0000000140cb4f93  0f57f6               xorps    xmm6, xmm6
0000000140cb4f96  440f28c2             movaps   xmm8, xmm2
0000000140cb4f9a  0f28c2               movaps   xmm0, xmm2
0000000140cb4f9d  440fc6c255           shufps   xmm8, xmm2, 0x55
0000000140cb4fa2  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb4fa6  440f58c0             addps    xmm8, xmm0
0000000140cb4faa  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb4fae  440f58c2             addps    xmm8, xmm2
0000000140cb4fb2  450f28c0             movaps   xmm8, xmm8
0000000140cb4fb6  450fc6c000           shufps   xmm8, xmm8, 0
0000000140cb4fbb  440f59c3             mulps    xmm8, xmm3
0000000140cb4fbf  410f5ce0             subps    xmm4, xmm8
0000000140cb4fc3  0f29642420           movaps   xmmword ptr [rsp + 0x20], xmm4
0000000140cb4fc8  0f59e4               mulps    xmm4, xmm4
0000000140cb4fcb  0f28cc               movaps   xmm1, xmm4
0000000140cb4fce  0f28c4               movaps   xmm0, xmm4
0000000140cb4fd1  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000140cb4fd5  0fc6c400             shufps   xmm0, xmm4, 0
0000000140cb4fd9  0f58c8               addps    xmm1, xmm0
0000000140cb4fdc  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000140cb4fe0  0f58cc               addps    xmm1, xmm4
0000000140cb4fe3  0f2f0de65a2c02       comiss   xmm1, dword ptr [rip + 0x22c5ae6]
0000000140cb4fea  7634                 jbe      0x140cb5020
0000000140cb4fec  0f2815edb74502       movaps   xmm2, xmmword ptr [rip + 0x245b7ed]
0000000140cb4ff3  f30f10f1             movss    xmm6, xmm1
0000000140cb4ff7  0f28de               movaps   xmm3, xmm6
0000000140cb4ffa  0f28ce               movaps   xmm1, xmm6
0000000140cb4ffd  f30f52de             rsqrtss  xmm3, xmm6
0000000140cb5001  0f28c3               movaps   xmm0, xmm3
0000000140cb5004  f30f59c3             mulss    xmm0, xmm3
0000000140cb5008  f30f591df0b74502     mulss    xmm3, dword ptr [rip + 0x245b7f0]
0000000140cb5010  f30f59c8             mulss    xmm1, xmm0
0000000140cb5014  f30f5cd1             subss    xmm2, xmm1
0000000140cb5018  f30f59d3             mulss    xmm2, xmm3
0000000140cb501c  f30f59f2             mulss    xmm6, xmm2
0000000140cb5020  0f28de               movaps   xmm3, xmm6
0000000140cb5023  4c8d442420           lea      r8, [rsp + 0x20]
0000000140cb5028  488bd6               mov      rdx, rsi
0000000140cb502b  488bcd               mov      rcx, rbp
0000000140cb502e  e8ad24ffff           call     0x140ca74e0
0000000140cb5033  0f105630             movups   xmm2, xmmword ptr [rsi + 0x30]
0000000140cb5037  0f28e8               movaps   xmm5, xmm0
0000000140cb503a  0f28259fb74502       movaps   xmm4, xmmword ptr [rip + 0x245b79f]
0000000140cb5041  0f59d2               mulps    xmm2, xmm2
0000000140cb5044  0f28da               movaps   xmm3, xmm2
0000000140cb5047  0f28ca               movaps   xmm1, xmm2
0000000140cb504a  0fc6da55             shufps   xmm3, xmm2, 0x55
0000000140cb504e  0fc6ca00             shufps   xmm1, xmm2, 0
0000000140cb5052  0f58d9               addps    xmm3, xmm1
0000000140cb5055  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb5059  0f58da               addps    xmm3, xmm2
0000000140cb505c  0f2f1d6d5a2c02       comiss   xmm3, dword ptr [rip + 0x22c5a6d]
0000000140cb5063  7630                 jbe      0x140cb5095
0000000140cb5065  f30f10fb             movss    xmm7, xmm3
0000000140cb5069  0f28d4               movaps   xmm2, xmm4
0000000140cb506c  0f28df               movaps   xmm3, xmm7
0000000140cb506f  0f28cf               movaps   xmm1, xmm7
0000000140cb5072  f30f52df             rsqrtss  xmm3, xmm7
0000000140cb5076  0f28c3               movaps   xmm0, xmm3
0000000140cb5079  f30f59c3             mulss    xmm0, xmm3
0000000140cb507d  f30f591d7bb74502     mulss    xmm3, dword ptr [rip + 0x245b77b]
0000000140cb5085  f30f59c8             mulss    xmm1, xmm0
0000000140cb5089  f30f5cd1             subss    xmm2, xmm1
0000000140cb508d  f30f59d3             mulss    xmm2, xmm3
0000000140cb5091  f30f59fa             mulss    xmm7, xmm2
0000000140cb5095  0f28c7               movaps   xmm0, xmm7
0000000140cb5098  0f28d0               movaps   xmm2, xmm0
0000000140cb509b  0f57c0               xorps    xmm0, xmm0
0000000140cb509e  f30f10c5             movss    xmm0, xmm5
0000000140cb50a2  f30f5fc2             maxss    xmm0, xmm2
0000000140cb50a6  0f28c8               movaps   xmm1, xmm0
0000000140cb50a9  0f28c6               movaps   xmm0, xmm6
0000000140cb50ac  0f28e8               movaps   xmm5, xmm0
0000000140cb50af  f30f5de9             minss    xmm5, xmm1
0000000140cb50b3  84db                 test     bl, bl
0000000140cb50b5  7408                 je       0x140cb50bf
0000000140cb50b7  440f2805817c5d02     movaps   xmm8, xmmword ptr [rip + 0x25d7c81]
0000000140cb50bf  f30f5cf5             subss    xmm6, xmm5
0000000140cb50c3  0f5435265a2c02       andps    xmm6, xmmword ptr [rip + 0x22c5a26]
0000000140cb50ca  0f2f3547fa2c02       comiss   xmm6, dword ptr [rip + 0x22cfa47]
0000000140cb50d1  0f868d000000         jbe      0x140cb5164
0000000140cb50d7  f30f10542424         movss    xmm2, dword ptr [rsp + 0x24]
0000000140cb50dd  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000140cb50e3  f30f104c2428         movss    xmm1, dword ptr [rsp + 0x28]
0000000140cb50e9  f30f59d2             mulss    xmm2, xmm2
0000000140cb50ed  f30f59c0             mulss    xmm0, xmm0
0000000140cb50f1  f30f59c9             mulss    xmm1, xmm1
0000000140cb50f5  f30f58d0             addss    xmm2, xmm0
0000000140cb50f9  f30f58d1             addss    xmm2, xmm1
0000000140cb50fd  0f2f15cc592c02       comiss   xmm2, dword ptr [rip + 0x22c59cc]
0000000140cb5104  725e                 jb       0x140cb5164
0000000140cb5106  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
0000000140cb510b  488d542440           lea      rdx, [rsp + 0x40]
0000000140cb5110  0f28cb               movaps   xmm1, xmm3
0000000140cb5113  0f59cb               mulps    xmm1, xmm3
0000000140cb5116  0f28d1               movaps   xmm2, xmm1
0000000140cb5119  0f28c1               movaps   xmm0, xmm1
0000000140cb511c  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb5120  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb5124  0f58d0               addps    xmm2, xmm0
0000000140cb5127  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb512b  0f58d1               addps    xmm2, xmm1
0000000140cb512e  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb5131  0f28c1               movaps   xmm0, xmm1
0000000140cb5134  0f59c1               mulps    xmm0, xmm1
0000000140cb5137  0f590dc2b64502       mulps    xmm1, xmmword ptr [rip + 0x245b6c2]
0000000140cb513e  0f59c2               mulps    xmm0, xmm2
0000000140cb5141  0f5ce0               subps    xmm4, xmm0
0000000140cb5144  0f28c5               movaps   xmm0, xmm5
0000000140cb5147  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb514b  0f59e1               mulps    xmm4, xmm1
0000000140cb514e  0f59e3               mulps    xmm4, xmm3
0000000140cb5151  0f59e0               mulps    xmm4, xmm0
0000000140cb5154  0f29642420           movaps   xmmword ptr [rsp + 0x20], xmm4
0000000140cb5159  410f58e0             addps    xmm4, xmm8
0000000140cb515d  0f29642440           movaps   xmmword ptr [rsp + 0x40], xmm4
0000000140cb5162  eb09                 jmp      0x140cb516d
0000000140cb5164  84db                 test     bl, bl
0000000140cb5166  7411                 je       0x140cb5179
0000000140cb5168  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb516d  488d8dd0100000       lea      rcx, [rbp + 0x10d0]
0000000140cb5174  e8c7d5feff           call     0x140ca2740
0000000140cb5179  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000140cb517e  4c8d9c2480000000     lea      r11, [rsp + 0x80]
0000000140cb5186  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140cb518a  498b6b18             mov      rbp, qword ptr [r11 + 0x18]
0000000140cb518e  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000140cb5192  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000140cb5197  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000140cb519c  498be3               mov      rsp, r11
0000000140cb519f  5f                   pop      rdi
0000000140cb51a0  c3                   ret      
