; 0x140ca7850..0x140ca7a6c linear .pdata disassembly
0000000140ca7850  488bc4               mov      rax, rsp
0000000140ca7853  48895808             mov      qword ptr [rax + 8], rbx
0000000140ca7857  57                   push     rdi
0000000140ca7858  4881eca0000000       sub      rsp, 0xa0
0000000140ca785f  f681101b000001       test     byte ptr [rcx + 0x1b10], 1
0000000140ca7866  488bfa               mov      rdi, rdx
0000000140ca7869  488bd9               mov      rbx, rcx
0000000140ca786c  0f84e7010000         je       0x140ca7a59
0000000140ca7872  f30f1081a4050000     movss    xmm0, dword ptr [rcx + 0x5a4]
0000000140ca787a  0f2f8130060000       comiss   xmm0, dword ptr [rcx + 0x630]
0000000140ca7881  0f87d2010000         ja       0x140ca7a59
0000000140ca7887  f30f1005c12c2e02     movss    xmm0, dword ptr [rip + 0x22e2cc1]
0000000140ca788f  0f2f8134060000       comiss   xmm0, dword ptr [rcx + 0x634]
0000000140ca7896  0f87bd010000         ja       0x140ca7a59
0000000140ca789c  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000140ca78a0  488d542420           lea      rdx, [rsp + 0x20]
0000000140ca78a5  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000140ca78a9  4881c1d0100000       add      rcx, 0x10d0
0000000140ca78b0  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000140ca78b5  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000140ca78ba  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000140ca78bf  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000140ca78c4  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000140ca78c9  e8a26dffff           call     0x140c9e670
0000000140ca78ce  0f281d9b854602       movaps   xmm3, xmmword ptr [rip + 0x246859b]
0000000140ca78d5  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140ca78d8  0f114750             movups   xmmword ptr [rdi + 0x50], xmm0
0000000140ca78dc  440f28e0             movaps   xmm12, xmm0
0000000140ca78e0  0f1093901a0000       movups   xmm2, xmmword ptr [rbx + 0x1a90]
0000000140ca78e7  0f115710             movups   xmmword ptr [rdi + 0x10], xmm2
0000000140ca78eb  0f28fa               movaps   xmm7, xmm2
0000000140ca78ee  440f108ba01a0000     movups   xmm9, xmmword ptr [rbx + 0x1aa0]
0000000140ca78f6  440f28da             movaps   xmm11, xmm2
0000000140ca78fa  440fc6dac9           shufps   xmm11, xmm2, 0xc9
0000000140ca78ff  450f28c1             movaps   xmm8, xmm9
0000000140ca7903  0fc6fad2             shufps   xmm7, xmm2, 0xd2
0000000140ca7907  440f114f20           movups   xmmword ptr [rdi + 0x20], xmm9
0000000140ca790c  0f10abb01a0000       movups   xmm5, xmmword ptr [rbx + 0x1ab0]
0000000140ca7913  0f114740             movups   xmmword ptr [rdi + 0x40], xmm0
0000000140ca7917  440f28d5             movaps   xmm10, xmm5
0000000140ca791b  440fc6d5c9           shufps   xmm10, xmm5, 0xc9
0000000140ca7920  410f28c2             movaps   xmm0, xmm10
0000000140ca7924  0f116f30             movups   xmmword ptr [rdi + 0x30], xmm5
0000000140ca7928  450fc6c1c9           shufps   xmm8, xmm9, 0xc9
0000000140ca792d  0fc6edd2             shufps   xmm5, xmm5, 0xd2
0000000140ca7931  0f28e5               movaps   xmm4, xmm5
0000000140ca7934  450fc6c9d2           shufps   xmm9, xmm9, 0xd2
0000000140ca7939  410f59c1             mulps    xmm0, xmm9
0000000140ca793d  410f59eb             mulps    xmm5, xmm11
0000000140ca7941  440f59d7             mulps    xmm10, xmm7
0000000140ca7945  410f59e0             mulps    xmm4, xmm8
0000000140ca7949  450f59d9             mulps    xmm11, xmm9
0000000140ca794d  410f59f8             mulps    xmm7, xmm8
0000000140ca7951  440f5cd5             subps    xmm10, xmm5
0000000140ca7955  0f5ce0               subps    xmm4, xmm0
0000000140ca7958  440f5cdf             subps    xmm11, xmm7
0000000140ca795c  0f28cc               movaps   xmm1, xmm4
0000000140ca795f  0f59ca               mulps    xmm1, xmm2
0000000140ca7962  0f28d1               movaps   xmm2, xmm1
0000000140ca7965  0f28c1               movaps   xmm0, xmm1
0000000140ca7968  0fc6c100             shufps   xmm0, xmm1, 0
0000000140ca796c  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140ca7970  0f58d0               addps    xmm2, xmm0
0000000140ca7973  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140ca7977  0f58d1               addps    xmm2, xmm1
0000000140ca797a  0f53ca               rcpps    xmm1, xmm2
0000000140ca797d  0f28c1               movaps   xmm0, xmm1
0000000140ca7980  0f59c2               mulps    xmm0, xmm2
0000000140ca7983  0f5cd8               subps    xmm3, xmm0
0000000140ca7986  410f28c4             movaps   xmm0, xmm12
0000000140ca798a  410fc6c400           shufps   xmm0, xmm12, 0
0000000140ca798f  0f59d9               mulps    xmm3, xmm1
0000000140ca7992  410f28cc             movaps   xmm1, xmm12
0000000140ca7996  410fc6cc55           shufps   xmm1, xmm12, 0x55
0000000140ca799b  450fc6e4aa           shufps   xmm12, xmm12, 0xaa
0000000140ca79a0  440f59d3             mulps    xmm10, xmm3
0000000140ca79a4  0f28f3               movaps   xmm6, xmm3
0000000140ca79a7  440f59db             mulps    xmm11, xmm3
0000000140ca79ab  0f59f4               mulps    xmm6, xmm4
0000000140ca79ae  0f28de               movaps   xmm3, xmm6
0000000140ca79b1  0f28d6               movaps   xmm2, xmm6
0000000140ca79b4  410fc6da00           shufps   xmm3, xmm10, 0
0000000140ca79b9  410fc6db08           shufps   xmm3, xmm11, 8
0000000140ca79be  410fc6d255           shufps   xmm2, xmm10, 0x55
0000000140ca79c3  410fc6d358           shufps   xmm2, xmm11, 0x58
0000000140ca79c8  0f59ca               mulps    xmm1, xmm2
0000000140ca79cb  0f59c3               mulps    xmm0, xmm3
0000000140ca79ce  410fc6f2aa           shufps   xmm6, xmm10, 0xaa
0000000140ca79d3  410fc6f3a8           shufps   xmm6, xmm11, 0xa8
0000000140ca79d8  440f59e6             mulps    xmm12, xmm6
0000000140ca79dc  0f58c8               addps    xmm1, xmm0
0000000140ca79df  410f58cc             addps    xmm1, xmm12
0000000140ca79e3  0f570d66535e02       xorps    xmm1, xmmword ptr [rip + 0x25e5366]
0000000140ca79ea  0f115f10             movups   xmmword ptr [rdi + 0x10], xmm3
0000000140ca79ee  0f115720             movups   xmmword ptr [rdi + 0x20], xmm2
0000000140ca79f2  440f28642430         movaps   xmm12, xmmword ptr [rsp + 0x30]
0000000140ca79f8  440f285c2440         movaps   xmm11, xmmword ptr [rsp + 0x40]
0000000140ca79fe  440f28542450         movaps   xmm10, xmmword ptr [rsp + 0x50]
0000000140ca7a04  440f284c2460         movaps   xmm9, xmmword ptr [rsp + 0x60]
0000000140ca7a0a  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000140ca7a10  0f28bc2480000000     movaps   xmm7, xmmword ptr [rsp + 0x80]
0000000140ca7a18  0f117730             movups   xmmword ptr [rdi + 0x30], xmm6
0000000140ca7a1c  0f28b42490000000     movaps   xmm6, xmmword ptr [rsp + 0x90]
0000000140ca7a24  0f114f40             movups   xmmword ptr [rdi + 0x40], xmm1
0000000140ca7a28  8b8330060000         mov      eax, dword ptr [rbx + 0x630]
0000000140ca7a2e  894764               mov      dword ptr [rdi + 0x64], eax
0000000140ca7a31  b001                 mov      al, 1
0000000140ca7a33  f30f108334060000     movss    xmm0, dword ptr [rbx + 0x634]
0000000140ca7a3b  f30f5905b5952d02     mulss    xmm0, dword ptr [rip + 0x22d95b5]
0000000140ca7a43  f30f114760           movss    dword ptr [rdi + 0x60], xmm0
0000000140ca7a48  488b9c24b0000000     mov      rbx, qword ptr [rsp + 0xb0]
0000000140ca7a50  4881c4a0000000       add      rsp, 0xa0
0000000140ca7a57  5f                   pop      rdi
0000000140ca7a58  c3                   ret      
0000000140ca7a59  488b9c24b0000000     mov      rbx, qword ptr [rsp + 0xb0]
0000000140ca7a61  32c0                 xor      al, al
0000000140ca7a63  4881c4a0000000       add      rsp, 0xa0
0000000140ca7a6a  5f                   pop      rdi
0000000140ca7a6b  c3                   ret      
