; 0x142ccf1a0..0x142ccf321 linear .pdata disassembly
0000000142ccf1a0  4c8bdc               mov      r11, rsp
0000000142ccf1a3  4883ec78             sub      rsp, 0x78
0000000142ccf1a7  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000142ccf1aa  488bc1               mov      rax, rcx
0000000142ccf1ad  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142ccf1b2  0f28e2               movaps   xmm4, xmm2
0000000142ccf1b5  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142ccf1ba  0f28f2               movaps   xmm6, xmm2
0000000142ccf1bd  0f107a10             movups   xmm7, xmmword ptr [rdx + 0x10]
0000000142ccf1c1  450f2943c8           movaps   xmmword ptr [r11 - 0x38], xmm8
0000000142ccf1c6  0f28ef               movaps   xmm5, xmm7
0000000142ccf1c9  450f294bb8           movaps   xmmword ptr [r11 - 0x48], xmm9
0000000142ccf1ce  450f2953a8           movaps   xmmword ptr [r11 - 0x58], xmm10
0000000142ccf1d3  440f28d3             movaps   xmm10, xmm3
0000000142ccf1d7  450f295b98           movaps   xmmword ptr [r11 - 0x68], xmm11
0000000142ccf1dc  450f1018             movups   xmm11, xmmword ptr [r8]
0000000142ccf1e0  410f28cb             movaps   xmm1, xmm11
0000000142ccf1e4  0fc6efaa             shufps   xmm5, xmm7, 0xaa
0000000142ccf1e8  f3410f59ca           mulss    xmm1, xmm10
0000000142ccf1ed  450f28c3             movaps   xmm8, xmm11
0000000142ccf1f1  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142ccf1f9  450fc6c355           shufps   xmm8, xmm11, 0x55
0000000142ccf1fe  410f28db             movaps   xmm3, xmm11
0000000142ccf202  410fc6dbaa           shufps   xmm3, xmm11, 0xaa
0000000142ccf207  410f28c0             movaps   xmm0, xmm8
0000000142ccf20b  f30f59c1             mulss    xmm0, xmm1
0000000142ccf20f  f3450f59db           mulss    xmm11, xmm11
0000000142ccf214  0fc6f2aa             shufps   xmm6, xmm2, 0xaa
0000000142ccf218  0fc6e255             shufps   xmm4, xmm2, 0x55
0000000142ccf21c  f30f5ce0             subss    xmm4, xmm0
0000000142ccf220  0fc6ff55             shufps   xmm7, xmm7, 0x55
0000000142ccf224  0f28c3               movaps   xmm0, xmm3
0000000142ccf227  f30f59c1             mulss    xmm0, xmm1
0000000142ccf22b  0f280c24             movaps   xmm1, xmmword ptr [rsp]
0000000142ccf22f  f30f5cf0             subss    xmm6, xmm0
0000000142ccf233  410f28c0             movaps   xmm0, xmm8
0000000142ccf237  f3410f59c2           mulss    xmm0, xmm10
0000000142ccf23c  f3450f59c0           mulss    xmm8, xmm8
0000000142ccf241  f30f59c3             mulss    xmm0, xmm3
0000000142ccf245  f30f59db             mulss    xmm3, xmm3
0000000142ccf249  f30f5ce8             subss    xmm5, xmm0
0000000142ccf24d  0f28c3               movaps   xmm0, xmm3
0000000142ccf250  f3410f58c0           addss    xmm0, xmm8
0000000142ccf255  f3410f59c2           mulss    xmm0, xmm10
0000000142ccf25a  f30f58d0             addss    xmm2, xmm0
0000000142ccf25e  410f28c3             movaps   xmm0, xmm11
0000000142ccf262  f30f58c3             addss    xmm0, xmm3
0000000142ccf266  f3450f58d8           addss    xmm11, xmm8
0000000142ccf26b  f30f10ca             movss    xmm1, xmm2
0000000142ccf26f  f3410f59c2           mulss    xmm0, xmm10
0000000142ccf274  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccf278  f30f10cc             movss    xmm1, xmm4
0000000142ccf27c  f3450f59da           mulss    xmm11, xmm10
0000000142ccf281  f30f58f8             addss    xmm7, xmm0
0000000142ccf285  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccf289  f30f10ce             movss    xmm1, xmm6
0000000142ccf28d  f3440f585a28         addss    xmm11, dword ptr [rdx + 0x28]
0000000142ccf293  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccf297  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142ccf29b  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142ccf2a3  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ccf2a7  f30f10c4             movss    xmm0, xmm4
0000000142ccf2ab  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142ccf2ae  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccf2b2  f30f10c7             movss    xmm0, xmm7
0000000142ccf2b6  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000142ccf2bb  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccf2bf  f30f10c5             movss    xmm0, xmm5
0000000142ccf2c3  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccf2c7  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ccf2cb  0f114110             movups   xmmword ptr [rcx + 0x10], xmm0
0000000142ccf2cf  c744240c00000000     mov      dword ptr [rsp + 0xc], 0
0000000142ccf2d7  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ccf2db  f30f10c6             movss    xmm0, xmm6
0000000142ccf2df  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142ccf2e4  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccf2e8  f30f10c5             movss    xmm0, xmm5
0000000142ccf2ec  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccf2f0  f3410f10c3           movss    xmm0, xmm11
0000000142ccf2f5  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccf2f9  0f114120             movups   xmmword ptr [rcx + 0x20], xmm0
0000000142ccf2fd  0f2805fc562b00       movaps   xmm0, xmmword ptr [rip + 0x2b56fc]
0000000142ccf304  0f114130             movups   xmmword ptr [rcx + 0x30], xmm0
0000000142ccf308  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142ccf30d  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142ccf312  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142ccf317  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142ccf31c  4883c478             add      rsp, 0x78
0000000142ccf320  c3                   ret      
