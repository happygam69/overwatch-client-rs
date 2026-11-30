; 0x142cccd10..0x142cccdcd linear .pdata disassembly
0000000142cccd10  4053                 push     rbx
0000000142cccd12  4883ec70             sub      rsp, 0x70
0000000142cccd16  f30f104110           movss    xmm0, dword ptr [rcx + 0x10]
0000000142cccd1b  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cccd20  f30f591558075c00     mulss    xmm2, dword ptr [rip + 0x5c0758]
0000000142cccd28  0f28d8               movaps   xmm3, xmm0
0000000142cccd2b  488bda               mov      rbx, rdx
0000000142cccd2e  f30f59d8             mulss    xmm3, xmm0
0000000142cccd32  f30f59d8             mulss    xmm3, xmm0
0000000142cccd36  f30f59da             mulss    xmm3, xmm2
0000000142cccd3a  f30f115a50           movss    dword ptr [rdx + 0x50], xmm3
0000000142cccd3f  0f28e3               movaps   xmm4, xmm3
0000000142cccd42  0f1029               movups   xmm5, xmmword ptr [rcx]
0000000142cccd45  f30f59254f233a00     mulss    xmm4, dword ptr [rip + 0x3a234f]
0000000142cccd4d  0f116a40             movups   xmmword ptr [rdx + 0x40], xmm5
0000000142cccd51  f30f104910           movss    xmm1, dword ptr [rcx + 0x10]
0000000142cccd56  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cccd5b  f30f59c9             mulss    xmm1, xmm1
0000000142cccd5f  f30f59e1             mulss    xmm4, xmm1
0000000142cccd63  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cccd67  0f28d4               movaps   xmm2, xmm4
0000000142cccd6a  0f28cc               movaps   xmm1, xmm4
0000000142cccd6d  0f5915ccde7c00       mulps    xmm2, xmmword ptr [rip + 0x7cdecc]
0000000142cccd74  0f28c4               movaps   xmm0, xmm4
0000000142cccd77  0f5925b2de7c00       mulps    xmm4, xmmword ptr [rip + 0x7cdeb2]
0000000142cccd7e  0f590dcbde7c00       mulps    xmm1, xmmword ptr [rip + 0x7cdecb]
0000000142cccd85  0f5905d4de7c00       mulps    xmm0, xmmword ptr [rip + 0x7cded4]
0000000142cccd8c  0f1122               movups   xmmword ptr [rdx], xmm4
0000000142cccd8f  0f115210             movups   xmmword ptr [rdx + 0x10], xmm2
0000000142cccd93  0f114a20             movups   xmmword ptr [rdx + 0x20], xmm1
0000000142cccd97  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cccd9b  410f5c29             subps    xmm5, xmmword ptr [r9]
0000000142cccd9f  0f296c2420           movaps   xmmword ptr [rsp + 0x20], xmm5
0000000142cccda4  e8f7230000           call     0x142ccf1a0
0000000142cccda9  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cccdac  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cccdb0  0f105020             movups   xmm2, xmmword ptr [rax + 0x20]
0000000142cccdb4  0f105830             movups   xmm3, xmmword ptr [rax + 0x30]
0000000142cccdb8  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cccdbb  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142cccdbf  0f115320             movups   xmmword ptr [rbx + 0x20], xmm2
0000000142cccdc3  0f115b30             movups   xmmword ptr [rbx + 0x30], xmm3
0000000142cccdc7  4883c470             add      rsp, 0x70
0000000142cccdcb  5b                   pop      rbx
0000000142cccdcc  c3                   ret      
