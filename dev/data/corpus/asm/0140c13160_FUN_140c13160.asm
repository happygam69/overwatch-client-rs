; 0x140c13160..0x140c134b8 linear .pdata disassembly
0000000140c13160  488bc4               mov      rax, rsp
0000000140c13163  48895808             mov      qword ptr [rax + 8], rbx
0000000140c13167  48897010             mov      qword ptr [rax + 0x10], rsi
0000000140c1316b  57                   push     rdi
0000000140c1316c  4881ecb0000000       sub      rsp, 0xb0
0000000140c13173  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000140c13176  410fb6f1             movzx    esi, r9b
0000000140c1317a  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000140c1317e  498bf8               mov      rdi, r8
0000000140c13181  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000140c13185  488bd9               mov      rbx, rcx
0000000140c13188  f30f103d589c6702     movss    xmm7, dword ptr [rip + 0x2679c58]
0000000140c13190  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000140c13195  450f57c0             xorps    xmm8, xmm8
0000000140c13199  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000140c1319e  440f280dfa144902     movaps   xmm9, xmmword ptr [rip + 0x24914fa]
0000000140c131a6  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140c131ab  f30f104c2420         movss    xmm1, dword ptr [rsp + 0x20]
0000000140c131b1  f30f10442428         movss    xmm0, dword ptr [rsp + 0x28]
0000000140c131b7  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000140c131bc  f3440f10151b9c6702   movss    xmm10, dword ptr [rip + 0x2679c1b]
0000000140c131c5  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000140c131ca  f3440f101dfd783602   movss    xmm11, dword ptr [rip + 0x23678fd]
0000000140c131d3  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000140c131d8  440f2825e0144902     movaps   xmm12, xmmword ptr [rip + 0x24914e0]
0000000140c131e0  f30f59c9             mulss    xmm1, xmm1
0000000140c131e4  c744242400000000     mov      dword ptr [rsp + 0x24], 0
0000000140c131ec  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000140c131f2  f30f59c0             mulss    xmm0, xmm0
0000000140c131f6  f30f58c8             addss    xmm1, xmm0
0000000140c131fa  410f2fcb             comiss   xmm1, xmm11
0000000140c131fe  7245                 jb       0x140c13245
0000000140c13200  0f28d9               movaps   xmm3, xmm1
0000000140c13203  410f28d1             movaps   xmm2, xmm9
0000000140c13207  0fc6db00             shufps   xmm3, xmm3, 0
0000000140c1320b  0f52cb               rsqrtps  xmm1, xmm3
0000000140c1320e  0f28c1               movaps   xmm0, xmm1
0000000140c13211  0f59c1               mulps    xmm0, xmm1
0000000140c13214  410f59cc             mulps    xmm1, xmm12
0000000140c13218  0f59c3               mulps    xmm0, xmm3
0000000140c1321b  0f5cd0               subps    xmm2, xmm0
0000000140c1321e  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140c13223  0f59d1               mulps    xmm2, xmm1
0000000140c13226  0f59c2               mulps    xmm0, xmm2
0000000140c13229  0f59d3               mulps    xmm2, xmm3
0000000140c1322c  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140c13231  410f2fd0             comiss   xmm2, xmm8
0000000140c13235  720e                 jb       0x140c13245
0000000140c13237  f30f104c2428         movss    xmm1, dword ptr [rsp + 0x28]
0000000140c1323d  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000140c13243  eb07                 jmp      0x140c1324c
0000000140c13245  410f28c2             movaps   xmm0, xmm10
0000000140c13249  0f28cf               movaps   xmm1, xmm7
0000000140c1324c  e893afab01           call     0x1426ce1e4
0000000140c13251  0f1037               movups   xmm6, xmmword ptr [rdi]
0000000140c13254  440f28e8             movaps   xmm13, xmm0
0000000140c13258  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140c1325d  f30f10542420         movss    xmm2, dword ptr [rsp + 0x20]
0000000140c13263  f30f104c2428         movss    xmm1, dword ptr [rsp + 0x28]
0000000140c13269  f30f59d2             mulss    xmm2, xmm2
0000000140c1326d  c744242400000000     mov      dword ptr [rsp + 0x24], 0
0000000140c13275  f30f59c9             mulss    xmm1, xmm1
0000000140c13279  f30f58d1             addss    xmm2, xmm1
0000000140c1327d  410f2fd3             comiss   xmm2, xmm11
0000000140c13281  7244                 jb       0x140c132c7
0000000140c13283  0f28da               movaps   xmm3, xmm2
0000000140c13286  410f28d1             movaps   xmm2, xmm9
0000000140c1328a  0fc6db00             shufps   xmm3, xmm3, 0
0000000140c1328e  0f52cb               rsqrtps  xmm1, xmm3
0000000140c13291  0f28c1               movaps   xmm0, xmm1
0000000140c13294  0f59c1               mulps    xmm0, xmm1
0000000140c13297  410f59cc             mulps    xmm1, xmm12
0000000140c1329b  0f59c3               mulps    xmm0, xmm3
0000000140c1329e  0f5cd0               subps    xmm2, xmm0
0000000140c132a1  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140c132a6  0f59d1               mulps    xmm2, xmm1
0000000140c132a9  0f59c2               mulps    xmm0, xmm2
0000000140c132ac  0f59d3               mulps    xmm2, xmm3
0000000140c132af  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140c132b4  410f2fd0             comiss   xmm2, xmm8
0000000140c132b8  720d                 jb       0x140c132c7
0000000140c132ba  f30f107c2428         movss    xmm7, dword ptr [rsp + 0x28]
0000000140c132c0  f3440f10542420       movss    xmm10, dword ptr [rsp + 0x20]
0000000140c132c7  0f28cf               movaps   xmm1, xmm7
0000000140c132ca  410f28c2             movaps   xmm0, xmm10
0000000140c132ce  e811afab01           call     0x1426ce1e4
0000000140c132d3  0f59f6               mulps    xmm6, xmm6
0000000140c132d6  f3440f5ce8           subss    xmm13, xmm0
0000000140c132db  0f28ce               movaps   xmm1, xmm6
0000000140c132de  0f28c6               movaps   xmm0, xmm6
0000000140c132e1  0fc6ce55             shufps   xmm1, xmm6, 0x55
0000000140c132e5  0fc6c600             shufps   xmm0, xmm6, 0
0000000140c132e9  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000140c132ed  0f58c8               addps    xmm1, xmm0
0000000140c132f0  0f58ce               addps    xmm1, xmm6
0000000140c132f3  0f57f6               xorps    xmm6, xmm6
0000000140c132f6  410f2fcb             comiss   xmm1, xmm11
0000000140c132fa  762e                 jbe      0x140c1332a
0000000140c132fc  f30f10f1             movss    xmm6, xmm1
0000000140c13300  410f28d1             movaps   xmm2, xmm9
0000000140c13304  0f28de               movaps   xmm3, xmm6
0000000140c13307  0f28ce               movaps   xmm1, xmm6
0000000140c1330a  f30f52de             rsqrtss  xmm3, xmm6
0000000140c1330e  0f28c3               movaps   xmm0, xmm3
0000000140c13311  f30f59c3             mulss    xmm0, xmm3
0000000140c13315  f3410f59dc           mulss    xmm3, xmm12
0000000140c1331a  f30f59c8             mulss    xmm1, xmm0
0000000140c1331e  f30f5cd1             subss    xmm2, xmm1
0000000140c13322  f30f59d3             mulss    xmm2, xmm3
0000000140c13326  f30f59f2             mulss    xmm6, xmm2
0000000140c1332a  0f57c0               xorps    xmm0, xmm0
0000000140c1332d  f3410f10c5           movss    xmm0, xmm13
0000000140c13332  e8b90dab01           call     0x1426c40f0
0000000140c13337  0f28d8               movaps   xmm3, xmm0
0000000140c1333a  0f28e0               movaps   xmm4, xmm0
0000000140c1333d  0fc6db01             shufps   xmm3, xmm3, 1
0000000140c13341  f30f59de             mulss    xmm3, xmm6
0000000140c13345  f30f59e6             mulss    xmm4, xmm6
0000000140c13349  4084f6               test     sil, sil
0000000140c1334c  0f84ba000000         je       0x140c1340c
0000000140c13352  0fbe4308             movsx    eax, byte ptr [rbx + 8]
0000000140c13356  0f57d2               xorps    xmm2, xmm2
0000000140c13359  f30f1005af1d3702     movss    xmm0, dword ptr [rip + 0x2371daf]
0000000140c13361  0f57c9               xorps    xmm1, xmm1
0000000140c13364  f30f2ac8             cvtsi2ss xmm1, eax
0000000140c13368  0fbe4309             movsx    eax, byte ptr [rbx + 9]
0000000140c1336c  f30f2ad0             cvtsi2ss xmm2, eax
0000000140c13370  0f28e9               movaps   xmm5, xmm1
0000000140c13373  f30f59c9             mulss    xmm1, xmm1
0000000140c13377  0f28f2               movaps   xmm6, xmm2
0000000140c1337a  f30f59e8             mulss    xmm5, xmm0
0000000140c1337e  f30f59d2             mulss    xmm2, xmm2
0000000140c13382  f30f59f0             mulss    xmm6, xmm0
0000000140c13386  f30f58d1             addss    xmm2, xmm1
0000000140c1338a  f30f591552134902     mulss    xmm2, dword ptr [rip + 0x2491352]
0000000140c13392  410f2fd3             comiss   xmm2, xmm11
0000000140c13396  7666                 jbe      0x140c133fe
0000000140c13398  0f28c2               movaps   xmm0, xmm2
0000000140c1339b  0f28f8               movaps   xmm7, xmm0
0000000140c1339e  0f28d0               movaps   xmm2, xmm0
0000000140c133a1  f30f52d7             rsqrtss  xmm2, xmm7
0000000140c133a5  0f28cf               movaps   xmm1, xmm7
0000000140c133a8  0f28c2               movaps   xmm0, xmm2
0000000140c133ab  f30f59c2             mulss    xmm0, xmm2
0000000140c133af  f3410f59d4           mulss    xmm2, xmm12
0000000140c133b4  f30f59c8             mulss    xmm1, xmm0
0000000140c133b8  f3440f5cc9           subss    xmm9, xmm1
0000000140c133bd  f3440f59ca           mulss    xmm9, xmm2
0000000140c133c2  f3410f59f9           mulss    xmm7, xmm9
0000000140c133c7  0f2f3d16773602       comiss   xmm7, dword ptr [rip + 0x2367716]
0000000140c133ce  762e                 jbe      0x140c133fe
0000000140c133d0  0f280dd9124902       movaps   xmm1, xmmword ptr [rip + 0x24912d9]
0000000140c133d7  0f28c7               movaps   xmm0, xmm7
0000000140c133da  0f28d0               movaps   xmm2, xmm0
0000000140c133dd  f30f53c2             rcpss    xmm0, xmm2
0000000140c133e1  f30f59d0             mulss    xmm2, xmm0
0000000140c133e5  f30f5cca             subss    xmm1, xmm2
0000000140c133e9  f30f59c8             mulss    xmm1, xmm0
0000000140c133ed  0f28c1               movaps   xmm0, xmm1
0000000140c133f0  f30f59ce             mulss    xmm1, xmm6
0000000140c133f4  f30f59c5             mulss    xmm0, xmm5
0000000140c133f8  0f28f1               movaps   xmm6, xmm1
0000000140c133fb  0f28e8               movaps   xmm5, xmm0
0000000140c133fe  f30f58ec             addss    xmm5, xmm4
0000000140c13402  f30f58f3             addss    xmm6, xmm3
0000000140c13406  0f28e5               movaps   xmm4, xmm5
0000000140c13409  0f28de               movaps   xmm3, xmm6
0000000140c1340c  f30f100d1c1d3702     movss    xmm1, dword ptr [rip + 0x2371d1c]
0000000140c13414  f30f1005dcdb3602     movss    xmm0, dword ptr [rip + 0x236dbdc]
0000000140c1341c  f30f59e1             mulss    xmm4, xmm1
0000000140c13420  410f2fe0             comiss   xmm4, xmm8
0000000140c13424  7306                 jae      0x140c1342c
0000000140c13426  f30f5ce0             subss    xmm4, xmm0
0000000140c1342a  eb04                 jmp      0x140c13430
0000000140c1342c  f30f58e0             addss    xmm4, xmm0
0000000140c13430  f30f2ccc             cvttss2si ecx, xmm4
0000000140c13434  ba7f000000           mov      edx, 0x7f
0000000140c13439  83f981               cmp      ecx, -0x7f
0000000140c1343c  7d04                 jge      0x140c13442
0000000140c1343e  b081                 mov      al, 0x81
0000000140c13440  eb08                 jmp      0x140c1344a
0000000140c13442  3bca                 cmp      ecx, edx
0000000140c13444  0fb6c1               movzx    eax, cl
0000000140c13447  0f4fc2               cmovg    eax, edx
0000000140c1344a  f30f59d9             mulss    xmm3, xmm1
0000000140c1344e  884308               mov      byte ptr [rbx + 8], al
0000000140c13451  410f2fd8             comiss   xmm3, xmm8
0000000140c13455  7306                 jae      0x140c1345d
0000000140c13457  f30f5cd8             subss    xmm3, xmm0
0000000140c1345b  eb04                 jmp      0x140c13461
0000000140c1345d  f30f58d8             addss    xmm3, xmm0
0000000140c13461  f30f2ccb             cvttss2si ecx, xmm3
0000000140c13465  83f981               cmp      ecx, -0x7f
0000000140c13468  7d06                 jge      0x140c13470
0000000140c1346a  c6430981             mov      byte ptr [rbx + 9], 0x81
0000000140c1346e  eb0b                 jmp      0x140c1347b
0000000140c13470  3bca                 cmp      ecx, edx
0000000140c13472  0fb6c1               movzx    eax, cl
0000000140c13475  0f4fc2               cmovg    eax, edx
0000000140c13478  884309               mov      byte ptr [rbx + 9], al
0000000140c1347b  4c8d9c24b0000000     lea      r11, [rsp + 0xb0]
0000000140c13483  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140c13487  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000140c1348b  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000140c13490  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000140c13495  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000140c1349a  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000140c1349f  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000140c134a4  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000140c134a9  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000140c134ae  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000140c134b3  498be3               mov      rsp, r11
0000000140c134b6  5f                   pop      rdi
0000000140c134b7  c3                   ret      
